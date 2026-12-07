import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../app/menu.dart';
import '../app/tema.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import 'dados_gestao.dart';
import 'tela_usuarios.dart';

/// Uma pessoa da equipe: quem é e o que dá para fazer com ela (editar, nova
/// senha provisória, ver o que fez, desativar ou reativar).
class TelaPessoa extends ConsumerWidget {
  const TelaPessoa({super.key, required this.usuarioId});

  final String usuarioId;

  Future<void> _novaSenha(
    BuildContext context,
    WidgetRef ref,
    UsuarioSaida u,
  ) async {
    final ok = await confirmar(
      context,
      titulo: 'Gerar nova senha?',
      texto:
          'A senha atual de ${u.nome} deixa de valer e os aparelhos dele '
          'saem da conta.',
      acao: 'Gerar',
    );
    if (!ok || !context.mounted) return;
    String? senha;
    await tentar(context, () async {
      final r = await ref
          .read(clienteApiProvider)
          .getUsuriosApi()
          .novaSenhaProvisoriaV1UsuariosUsuarioIdSenhaProvisoriaPost(
            usuarioId: u.id,
          );
      senha = r.data!.senhaProvisoria;
    });
    ref.invalidate(usuariosProvider);
    if (senha != null && context.mounted) {
      await mostrarSenhaProvisoria(context, u.email, senha!, nome: u.nome);
    }
  }

  Future<void> _mudarAtivo(
    BuildContext context,
    WidgetRef ref,
    UsuarioSaida u,
    bool ativo,
  ) async {
    if (!ativo) {
      final ok = await confirmar(
        context,
        titulo: 'Desativar ${u.nome}?',
        texto: 'Ele perde o acesso na hora. Só o administrador pode reativar.',
        acao: 'Desativar',
      );
      if (!ok || !context.mounted) return;
    }
    await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getUsuriosApi()
          .alterarUsuarioV1UsuariosUsuarioIdPatch(
            usuarioId: u.id,
            usuarioAlteracao: UsuarioAlteracao((b) => b..ativo = ativo),
          ),
      sucesso: ativo ? 'Pessoa reativada.' : 'Pessoa desativada.',
    );
    ref.invalidate(usuariosProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usuarios = ref.watch(usuariosProvider);
    final eu = ref.watch(sessaoProvider).usuario;
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Pessoa')),
      body: ConteudoAssincrono(
        valor: usuarios,
        aoRepetir: () => ref.invalidate(usuariosProvider),
        construir: (lista) {
          final u = lista.where((x) => x.id == usuarioId).firstOrNull;
          if (u == null) {
            return const ListaVazia('Esta pessoa não está mais na lista.');
          }
          final souAdmin = eu?.perfil == Perfil.admin;
          final souEu = u.id == eu?.id;
          final empresas = u.empresas.map((e) => e.nome).join(', ');
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Center(child: AvatarPessoa(u, raio: 36)),
              const SizedBox(height: 10),
              Text(
                souEu ? '${u.nome} (você)' : u.nome,
                textAlign: TextAlign.center,
                style: tema.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '${u.email} · ${nomeDoPerfil(u.perfil)}',
                textAlign: TextAlign.center,
                style: tema.textTheme.bodySmall,
              ),
              if (empresas.isNotEmpty)
                Text(
                  empresas,
                  textAlign: TextAlign.center,
                  style: tema.textTheme.bodySmall,
                ),
              Center(child: EtiquetasPessoa(u)),
              const SizedBox(height: 14),
              Card(
                child: Column(
                  children: [
                    _Acao(
                      icone: Icons.edit_outlined,
                      titulo: 'Editar nome, cargo e empresas',
                      aoTocar: () => abrirFormularioUsuario(context, ref, u),
                    ),
                    if (!souEu) ...[
                      const Divider(height: 1, indent: 56),
                      _Acao(
                        icone: Icons.key_outlined,
                        titulo: 'Gerar nova senha provisória',
                        subtitulo: 'Para quem esqueceu',
                        aoTocar: () => _novaSenha(context, ref, u),
                      ),
                    ],
                    const Divider(height: 1, indent: 56),
                    _Acao(
                      icone: Icons.history,
                      titulo: 'Ver o que fez',
                      subtitulo: 'Abre os registros já filtrados',
                      aoTocar: () => context.push(
                        Uri(
                          path: '/registros',
                          queryParameters: {
                            'usuario': u.id,
                            'usuarioNome': u.nome,
                          },
                        ).toString(),
                      ),
                    ),
                  ],
                ),
              ),
              if (!souEu && u.ativo)
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.logout, color: corAtencao),
                    title: const Text(
                      'Desativar',
                      style: TextStyle(
                        color: corAtencao,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: const Text('Perde o acesso na hora'),
                    onTap: () => _mudarAtivo(context, ref, u, false),
                  ),
                ),
              if (!u.ativo && souAdmin)
                Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.check_circle_outline,
                      color: corVerificada,
                    ),
                    title: const Text(
                      'Reativar',
                      style: TextStyle(
                        color: corVerificada,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onTap: () => _mudarAtivo(context, ref, u, true),
                  ),
                ),
              if (!u.ativo && !souAdmin)
                const Card(
                  child: ListTile(
                    leading: Icon(Icons.info_outline),
                    title: Text('Só o administrador reativa uma pessoa'),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _Acao extends StatelessWidget {
  const _Acao({
    required this.icone,
    required this.titulo,
    this.subtitulo,
    required this.aoTocar,
  });

  final IconData icone;
  final String titulo;
  final String? subtitulo;
  final VoidCallback aoTocar;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icone, color: corMarca),
      title: Text(titulo, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: subtitulo == null ? null : Text(subtitulo!),
      trailing: const Icon(Icons.chevron_right),
      onTap: aoTocar,
    );
  }
}
