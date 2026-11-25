import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';

enum FaseSessao { carregando, deslogado, logado }

class EstadoSessao {
  const EstadoSessao(this.fase, {this.usuario, this.trocarSenha = false});

  final FaseSessao fase;
  final UsuarioSaida? usuario;

  /// Senha provisória: o usuário só pode ir para a tela de troca.
  final bool trocarSenha;
}

final armazenamentoSeguroProvider = Provider<FlutterSecureStorage>(
  (ref) => const FlutterSecureStorage(),
);

final sessaoProvider = NotifierProvider<Sessao, EstadoSessao>(Sessao.new);

/// Quem está logado e os tokens. Os tokens ficam só no armazenamento seguro do
/// aparelho (Keystore no Android, Keychain no iPhone).
class Sessao extends Notifier<EstadoSessao> {
  static const _chaveAcesso = 'token_acesso';
  static const _chaveRenovacao = 'token_renovacao';
  static const _chaveExpira = 'acesso_expira_em';
  static const _chaveUsuario = 'usuario';

  String? _tokenAcesso;
  String? _tokenRenovacao;
  DateTime? _acessoExpiraEm;
  Future<bool>? _renovando;

  String? get tokenAcesso => _tokenAcesso;

  /// O token de acesso vence em menos de um minuto (ou já venceu).
  bool get acessoPertoDeVencer {
    final expira = _acessoExpiraEm;
    if (_tokenAcesso == null || expira == null) return false;
    return DateTime.now().isAfter(expira.subtract(const Duration(minutes: 1)));
  }

  FlutterSecureStorage get _cofre => ref.read(armazenamentoSeguroProvider);
  AutenticaoApi get _auth => ref.read(apiSemLoginProvider).getAutenticaoApi();

  @override
  EstadoSessao build() {
    _restaurar();
    return const EstadoSessao(FaseSessao.carregando);
  }

  /// Ao abrir o app: recupera a sessão guardada, sem precisar de rede.
  Future<void> _restaurar() async {
    try {
      final guardado = await _cofre.readAll();
      final usuarioJson = guardado[_chaveUsuario];
      if (guardado[_chaveRenovacao] == null || usuarioJson == null) {
        state = const EstadoSessao(FaseSessao.deslogado);
        return;
      }
      _tokenAcesso = guardado[_chaveAcesso];
      _tokenRenovacao = guardado[_chaveRenovacao];
      _acessoExpiraEm = DateTime.tryParse(guardado[_chaveExpira] ?? '');
      final usuario = standardSerializers.deserializeWith(
        UsuarioSaida.serializer,
        jsonDecode(usuarioJson),
      );
      state = EstadoSessao(
        FaseSessao.logado,
        usuario: usuario,
        trocarSenha: usuario?.trocarSenha ?? false,
      );
    } catch (_) {
      await _limpar();
      state = const EstadoSessao(FaseSessao.deslogado);
    }
  }

  Future<void> _guardar(Tokens t) async {
    _tokenAcesso = t.tokenAcesso;
    _tokenRenovacao = t.tokenRenovacao;
    _acessoExpiraEm = t.acessoExpiraEm;
    final usuarioJson = jsonEncode(
      standardSerializers.serializeWith(UsuarioSaida.serializer, t.usuario),
    );
    // O token de renovação muda a cada uso: o novo é gravado antes de tudo.
    await _cofre.write(key: _chaveRenovacao, value: t.tokenRenovacao);
    await _cofre.write(key: _chaveAcesso, value: t.tokenAcesso);
    await _cofre.write(
      key: _chaveExpira,
      value: t.acessoExpiraEm.toIso8601String(),
    );
    await _cofre.write(key: _chaveUsuario, value: usuarioJson);
    state = EstadoSessao(
      FaseSessao.logado,
      usuario: t.usuario,
      trocarSenha: t.trocarSenha,
    );
  }

  Future<void> _limpar() async {
    _tokenAcesso = null;
    _tokenRenovacao = null;
    _acessoExpiraEm = null;
    for (final chave in [
      _chaveAcesso,
      _chaveRenovacao,
      _chaveExpira,
      _chaveUsuario,
    ]) {
      await _cofre.delete(key: chave);
    }
  }

  /// Lança DioException se o login for recusado ou não houver rede.
  Future<void> entrar(String email, String senha) async {
    final resposta = await _auth.loginV1AuthLoginPost(
      loginEntrada: LoginEntrada(
        (b) => b
          ..email = email.trim()
          ..senha = senha
          ..aparelho = Platform.isIOS ? 'iPhone' : 'Android',
      ),
    );
    await _guardar(resposta.data!);
  }

  /// Troca a senha. Depois disso o servidor derruba todos os tokens: o app
  /// volta para o login.
  Future<void> trocarSenha(String atual, String nova) async {
    await ref
        .read(clienteApiProvider)
        .getAutenticaoApi()
        .trocarSenhaV1AuthTrocarSenhaPost(
          trocarSenhaEntrada: TrocarSenhaEntrada(
            (b) => b
              ..senhaAtual = atual
              ..senhaNova = nova,
          ),
        );
    await encerrarNoAparelho();
  }

  /// Renova os tokens. Só uma renovação acontece por vez: quem chamar durante
  /// uma renovação em curso espera o resultado dela (o servidor derruba todas
  /// as sessões se um token de renovação antigo for reapresentado).
  Future<bool> renovar() {
    return _renovando ??= _renovarDeFato().whenComplete(
      () => _renovando = null,
    );
  }

  Future<bool> _renovarDeFato() async {
    final atual = _tokenRenovacao;
    if (atual == null) return false;
    try {
      final resposta = await _auth.renovarV1AuthRenovarPost(
        renovarEntrada: RenovarEntrada((b) => b..tokenRenovacao = atual),
      );
      await _guardar(resposta.data!);
      return true;
    } on DioException catch (e) {
      // Sem resposta = sem rede: a sessão continua, para o trabalho offline.
      if (e.response != null) await encerrarNoAparelho();
      return false;
    }
  }

  Future<void> sair() async {
    final renovacao = _tokenRenovacao;
    final acesso = _tokenAcesso;
    if (renovacao != null) {
      try {
        await _auth.sairV1AuthSairPost(
          renovarEntrada: RenovarEntrada((b) => b..tokenRenovacao = renovacao),
          headers: {if (acesso != null) 'Authorization': 'Bearer $acesso'},
        );
      } on DioException {
        // Sem rede ou token já inválido: sai do aparelho do mesmo jeito.
      }
    }
    await encerrarNoAparelho();
  }

  Future<void> encerrarNoAparelho() async {
    await _limpar();
    state = const EstadoSessao(FaseSessao.deslogado);
  }
}
