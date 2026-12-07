import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inventario_api/inventario_api.dart';
import 'package:share_plus/share_plus.dart';

import '../api/cliente_api.dart';
import '../api/erros.dart';
import '../app/menu.dart';
import '../app/tema.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';
import 'dados_gestao.dart';
import 'tela_pessoa.dart';

/// Cor do cargo no círculo com as iniciais. Desativado fica cinza.
Color corDoPerfil(UsuarioSaida u) {
  if (!u.ativo) return const Color(0xFF8A94A0);
  return switch (u.perfil) {
    Perfil.admin => const Color(0xFF6B3FA0),
    Perfil.gestor => corMarca,
    Perfil.inventariante => corVerificada,
    Perfil.fiscal => const Color(0xFFC25E00),
    _ => const Color(0xFF8A94A0),
  };
}

/// "Ana Souza" vira "AS".
String iniciais(String nome) {
  final partes = nome.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
  if (partes.isEmpty) return '?';
  final primeira = partes.first[0];
  final ultima = partes.length > 1 ? partes.last[0] : '';
  return (primeira + ultima).toUpperCase();
}

/// Círculo colorido com as iniciais da pessoa.
class AvatarPessoa extends StatelessWidget {
  const AvatarPessoa(this.usuario, {super.key, this.raio = 20});

  final UsuarioSaida usuario;
  final double raio;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: raio,
      backgroundColor: corDoPerfil(usuario),
      foregroundColor: Colors.white,
      child: Text(
        iniciais(usuario.nome),
        style: TextStyle(fontSize: raio * .75, fontWeight: FontWeight.w700),
      ),
    );
  }
}

/// "Senha provisória até 22/12" (ou vencida).
String textoSenhaProvisoria(UsuarioSaida u) {
  final vence = u.senhaProvisoriaVenceEm?.toLocal();
  if (vence == null) return 'Senha provisória';
  if (vence.isBefore(DateTime.now())) return 'Senha provisória vencida';
  String dois(int n) => n.toString().padLeft(2, '0');
  return 'Senha provisória até ${dois(vence.day)}/${dois(vence.month)}';
}

/// "Gestor · Colégio Horizonte" ou "Inventariante · 2 empresas".
String cargoEEmpresas(UsuarioSaida u) {
  final cargo = nomeDoPerfil(u.perfil);
  return switch (u.empresas.length) {
    0 => cargo,
    1 => '$cargo · ${u.empresas.first.nome}',
    final n => '$cargo · $n empresas',
  };
}

/// Etiquetas de senha provisória e desativado, quando houver.
class EtiquetasPessoa extends StatelessWidget {
  const EtiquetasPessoa(this.usuario, {super.key});

  final UsuarioSaida usuario;

  @override
  Widget build(BuildContext context) {
    final u = usuario;
    if (u.ativo && !u.trocarSenha) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Wrap(
        spacing: 6,
        runSpacing: 4,
        children: [
          if (!u.ativo) const Etiqueta('Desativado', alerta: true),
          if (u.trocarSenha) Etiqueta(textoSenhaProvisoria(u)),
        ],
      ),
    );
  }
}

/// Abre o formulário de pessoa (nova quando [usuario] é null) e recarrega a
/// lista ao voltar.
Future<void> abrirFormularioUsuario(
  BuildContext context,
  WidgetRef ref,
  UsuarioSaida? usuario,
) async {
  await Navigator.of(context).push(
    MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (_) => _FormUsuario(usuario: usuario),
    ),
  );
  ref.invalidate(usuariosProvider);
}

/// Aba Equipe: as pessoas que quem está logado pode ver (o admin vê todas; o
/// gestor, as das próprias empresas), com busca e filtro por cargo.
class TelaUsuarios extends ConsumerStatefulWidget {
  const TelaUsuarios({super.key});

  @override
  ConsumerState<TelaUsuarios> createState() => _TelaUsuariosState();
}

class _TelaUsuariosState extends ConsumerState<TelaUsuarios> {
  final _busca = TextEditingController();

  /// Cargo escolhido no filtro; null = todos.
  Perfil? _perfil;

  @override
  void dispose() {
    _busca.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final usuarios = ref.watch(usuariosProvider);
    final eu = ref.watch(sessaoProvider).usuario;
    return Scaffold(
      appBar: AppBar(title: const Text('Equipe')),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('Nova pessoa'),
        onPressed: () => abrirFormularioUsuario(context, ref, null),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(usuariosProvider.future),
        child: ConteudoAssincrono(
          valor: usuarios,
          aoRepetir: () => ref.invalidate(usuariosProvider),
          construir: (lista) {
            if (lista.isEmpty) {
              return const ListaVazia('Nenhuma pessoa cadastrada.');
            }
            final porPerfil = <Perfil, int>{};
            for (final u in lista) {
              porPerfil[u.perfil] = (porPerfil[u.perfil] ?? 0) + 1;
            }
            final perfis = [
              Perfil.admin,
              Perfil.gestor,
              Perfil.inventariante,
              Perfil.fiscal,
            ].where(porPerfil.containsKey);
            final busca = _busca.text.trim().toLowerCase();
            final perfil = porPerfil.containsKey(_perfil) ? _perfil : null;
            final visiveis = lista
                .where(
                  (u) =>
                      (perfil == null || u.perfil == perfil) &&
                      (busca.isEmpty ||
                          u.nome.toLowerCase().contains(busca) ||
                          u.email.toLowerCase().contains(busca)),
                )
                .toList();
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
              children: [
                TextField(
                  controller: _busca,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Buscar pessoa',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _busca.text.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Limpar',
                            icon: const Icon(Icons.close),
                            onPressed: () => setState(_busca.clear),
                          ),
                    filled: true,
                    fillColor: const Color(0xFFE8EDF2),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  ),
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final (valor, rotulo) in [
                        (null, 'Todos ${lista.length}'),
                        for (final p in perfis)
                          (p, '${nomeDoPerfil(p)} ${porPerfil[p]}'),
                      ])
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            label: Text(rotulo),
                            selected: perfil == valor,
                            onSelected: (_) => setState(() => _perfil = valor),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                if (visiveis.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'Ninguém com este filtro.',
                      textAlign: TextAlign.center,
                    ),
                  )
                else
                  Card(
                    child: Column(
                      children: [
                        for (final (i, u) in visiveis.indexed) ...[
                          if (i > 0) const Divider(height: 1, indent: 72),
                          ListTile(
                            leading: AvatarPessoa(u),
                            title: Text(
                              u.id == eu?.id ? '${u.nome} (você)' : u.nome,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(cargoEEmpresas(u)),
                                EtiquetasPessoa(u),
                              ],
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => TelaPessoa(usuarioId: u.id),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// A senha provisória só existe nesta resposta: o backend não a mostra de novo.
/// Aparece numa folha, em letras grandes e separadas, com Copiar e Enviar.
Future<void> mostrarSenhaProvisoria(
  BuildContext context,
  String email,
  String senha, {
  String? nome,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isDismissible: false,
    enableDrag: false,
    isScrollControlled: true,
    builder: (context) {
      final tema = Theme.of(context);
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Senha provisória criada', style: tema.textTheme.titleLarge),
              const SizedBox(height: 8),
              Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(text: 'Entregue para '),
                    TextSpan(
                      text: nome ?? email,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const TextSpan(
                      text:
                          '. Ela aparece só agora, vale 15 dias e precisa ser '
                          'trocada no primeiro acesso.',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F4F8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SelectableText(
                  senha,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 26,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 3,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.copy),
                      label: const Text('Copiar'),
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: senha));
                        if (context.mounted) avisar(context, 'Senha copiada.');
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.share_outlined),
                      label: const Text('Enviar'),
                      onPressed: () => SharePlus.instance.share(
                        ShareParams(
                          text:
                              'Seu acesso ao app de inventário:\n'
                              'E-mail: $email\n'
                              'Senha provisória: $senha\n'
                              'Ela vale 15 dias e precisa ser trocada no '
                              'primeiro acesso.',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Já entreguei'),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _FormUsuario extends ConsumerStatefulWidget {
  const _FormUsuario({this.usuario});

  /// Nulo = pessoa nova.
  final UsuarioSaida? usuario;

  @override
  ConsumerState<_FormUsuario> createState() => _FormUsuarioState();
}

class _FormUsuarioState extends ConsumerState<_FormUsuario> {
  final _form = GlobalKey<FormState>();
  late final _nome = TextEditingController(text: widget.usuario?.nome ?? '');
  late final _email = TextEditingController(text: widget.usuario?.email ?? '');
  late Perfil _perfil = widget.usuario?.perfil ?? Perfil.inventariante;
  late final Set<String> _empresas = {
    ...?widget.usuario?.empresas.map((e) => e.id),
  };
  bool _enviando = false;
  String? _erro;

  bool get _novo => widget.usuario == null;

  @override
  void dispose() {
    _nome.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _salvar() async {
    if (!_form.currentState!.validate()) return;
    if (_perfil != Perfil.admin && _empresas.isEmpty) {
      setState(() => _erro = 'Escolha ao menos uma empresa.');
      return;
    }
    setState(() {
      _enviando = true;
      _erro = null;
    });
    final api = ref.read(clienteApiProvider).getUsuriosApi();
    final empresas = _perfil == Perfil.admin ? <String>[] : _empresas.toList();
    try {
      if (_novo) {
        final r = await api.criarUsuarioV1UsuariosPost(
          usuarioNovo: UsuarioNovo(
            (b) => b
              ..email = _email.text.trim()
              ..nome = _nome.text.trim()
              ..perfil = _perfil
              ..empresas.replace(empresas),
          ),
        );
        if (!mounted) return;
        await mostrarSenhaProvisoria(
          context,
          r.data!.usuario.email,
          r.data!.senhaProvisoria,
          nome: r.data!.usuario.nome,
        );
      } else {
        await api.alterarUsuarioV1UsuariosUsuarioIdPatch(
          usuarioId: widget.usuario!.id,
          usuarioAlteracao: UsuarioAlteracao(
            (b) => b
              ..nome = _nome.text.trim()
              ..perfil = _perfil
              ..empresas.replace(empresas),
          ),
        );
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) setState(() => _erro = mensagemErro(e));
    } finally {
      if (mounted) setState(() => _enviando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final eu = ref.watch(sessaoProvider).usuario;
    final souAdmin = eu?.perfil == Perfil.admin;
    final souEu = widget.usuario?.id == eu?.id && !_novo;
    // O gestor só cria e altera inventariantes e fiscais. O cargo atual
    // aparece sempre, para se ver qual é (ninguém muda o próprio cargo).
    final perfis = [
      ...(souAdmin
          ? [Perfil.inventariante, Perfil.fiscal, Perfil.gestor, Perfil.admin]
          : [Perfil.inventariante, Perfil.fiscal]),
    ];
    if (!perfis.contains(_perfil)) perfis.add(_perfil);
    final empresas = ref.watch(empresasProvider);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Fechar',
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(_novo ? 'Nova pessoa' : 'Editar pessoa'),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            8,
            16,
            8 + MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: FilledButton(
            onPressed: _enviando ? null : _salvar,
            child: Text(
              _enviando
                  ? 'Salvando...'
                  : _novo
                  ? 'Criar e gerar senha'
                  : 'Salvar',
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nome,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(labelText: 'Nome'),
                validator: (v) =>
                    (v ?? '').trim().length < 2 ? 'Informe o nome' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _email,
                enabled: _novo,
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
                decoration: InputDecoration(
                  labelText: 'E-mail',
                  helperText: _novo ? null : 'O e-mail não pode ser alterado',
                ),
                validator: (v) =>
                    RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                        .hasMatch((v ?? '').trim())
                    ? null
                    : 'Informe um e-mail válido',
              ),
              const TituloSecao('Cargo'),
              for (final p in perfis)
                _CartaoCargo(
                  perfil: p,
                  marcado: _perfil == p,
                  aoTocar: souEu ? null : () => setState(() => _perfil = p),
                ),
              if (souEu)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    'Ninguém muda o próprio cargo.',
                    style: tema.textTheme.bodySmall,
                  ),
                ),
              if (_perfil != Perfil.admin) ...[
                const TituloSecao('Empresas'),
                empresas.when(
                  loading: () => const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (e, _) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(mensagemErro(e)),
                  ),
                  data: (lista) => lista.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: Text('Cadastre uma empresa primeiro.'),
                        )
                      : Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final e in lista)
                              FilterChip(
                                showCheckmark: true,
                                label: Text(e.nome),
                                selected: _empresas.contains(e.id),
                                onSelected: (marcado) => setState(() {
                                  if (marcado) {
                                    _empresas.add(e.id);
                                  } else {
                                    _empresas.remove(e.id);
                                  }
                                }),
                              ),
                          ],
                        ),
                ),
              ],
              if (_erro != null) ...[
                const SizedBox(height: 16),
                Text(_erro!, style: TextStyle(color: tema.colorScheme.error)),
              ],
              if (_novo) ...[
                const SizedBox(height: 16),
                Text(
                  'O app gera uma senha provisória e mostra uma única vez, '
                  'para você entregar à pessoa.',
                  style: tema.textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Cartão de cargo com bolinha de escolha e a explicação em uma linha.
class _CartaoCargo extends StatelessWidget {
  const _CartaoCargo({
    required this.perfil,
    required this.marcado,
    required this.aoTocar,
  });

  final Perfil perfil;
  final bool marcado;
  final VoidCallback? aoTocar;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: marcado ? corMarca : corBorda,
          width: marcado ? 2 : 1,
        ),
      ),
      child: ListTile(
        enabled: aoTocar != null || marcado,
        onTap: aoTocar,
        leading: Icon(
          marcado ? Icons.check_circle : Icons.radio_button_unchecked,
          color: marcado ? corMarca : const Color(0xFF8A94A0),
        ),
        title: Text(
          nomeDoPerfil(perfil),
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(descricaoDoPerfil(perfil)),
      ),
    );
  }
}
