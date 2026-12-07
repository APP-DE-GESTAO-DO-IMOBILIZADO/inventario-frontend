import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../api/erros.dart';
import '../app/menu.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';
import 'dados_gestao.dart';

/// Usuários que quem está logado pode ver: o admin vê todos; o gestor, os das
/// próprias empresas.
class TelaUsuarios extends ConsumerWidget {
  const TelaUsuarios({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usuarios = ref.watch(usuariosProvider);
    final eu = ref.watch(sessaoProvider).usuario;
    return Scaffold(
      appBar: AppBar(title: const Text('Usuários')),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.person_add_alt),
        label: const Text('Novo usuário'),
        onPressed: () => _abrirFormulario(context, ref, null),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(usuariosProvider.future),
        child: ConteudoAssincrono(
          valor: usuarios,
          aoRepetir: () => ref.invalidate(usuariosProvider),
          construir: (lista) {
            if (lista.isEmpty) {
              return const ListaVazia('Nenhum usuário cadastrado.');
            }
            return ListView.separated(
              padding: const EdgeInsets.only(bottom: 88),
              itemCount: lista.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final u = lista[i];
                final empresas = u.empresas.map((e) => e.nome).join(', ');
                return ListTile(
                  leading: Icon(
                    u.ativo ? Icons.person_outline : Icons.person_off_outlined,
                  ),
                  title: Text(u.id == eu?.id ? '${u.nome} (você)' : u.nome),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(u.email),
                      Text(
                        empresas.isEmpty
                            ? nomeDoPerfil(u.perfil)
                            : '${nomeDoPerfil(u.perfil)} · $empresas',
                      ),
                      if (!u.ativo || u.trocarSenha)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Wrap(
                            spacing: 6,
                            children: [
                              if (!u.ativo)
                                const Etiqueta('Desativado', alerta: true),
                              if (u.trocarSenha) Etiqueta(_textoProvisoria(u)),
                            ],
                          ),
                        ),
                    ],
                  ),
                  isThreeLine: true,
                  trailing: const Icon(Icons.more_vert),
                  onTap: () => _abrirAcoes(context, ref, u, eu),
                );
              },
            );
          },
        ),
      ),
    );
  }

  static String _textoProvisoria(UsuarioSaida u) {
    final vence = u.senhaProvisoriaVenceEm?.toLocal();
    if (vence == null) return 'Senha provisória';
    if (vence.isBefore(DateTime.now())) return 'Senha provisória vencida';
    String dois(int n) => n.toString().padLeft(2, '0');
    return 'Senha provisória até ${dois(vence.day)}/${dois(vence.month)}';
  }

  Future<void> _abrirFormulario(
    BuildContext context,
    WidgetRef ref,
    UsuarioSaida? usuario,
  ) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => _FormUsuario(usuario: usuario)),
    );
    ref.invalidate(usuariosProvider);
  }

  Future<void> _abrirAcoes(
    BuildContext context,
    WidgetRef ref,
    UsuarioSaida u,
    UsuarioSaida? eu,
  ) async {
    final souAdmin = eu?.perfil == Perfil.admin;
    final souEu = u.id == eu?.id;
    final acao = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(title: Text(u.nome), subtitle: Text(u.email)),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Editar nome, perfil e empresas'),
              onTap: () => Navigator.pop(context, 'editar'),
            ),
            if (!souEu)
              ListTile(
                leading: const Icon(Icons.key_outlined),
                title: const Text('Gerar nova senha provisória'),
                subtitle: const Text('Para quem esqueceu a senha'),
                onTap: () => Navigator.pop(context, 'senha'),
              ),
            if (!souEu && u.ativo)
              ListTile(
                leading: const Icon(Icons.block),
                title: const Text('Desativar'),
                onTap: () => Navigator.pop(context, 'desativar'),
              ),
            if (!u.ativo && souAdmin)
              ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: const Text('Reativar'),
                onTap: () => Navigator.pop(context, 'reativar'),
              ),
            if (!u.ativo && !souAdmin)
              const ListTile(
                leading: Icon(Icons.info_outline),
                title: Text('Só o administrador reativa um usuário'),
              ),
          ],
        ),
      ),
    );
    if (acao == null || !context.mounted) return;
    final api = ref.read(clienteApiProvider).getUsuriosApi();
    switch (acao) {
      case 'editar':
        await _abrirFormulario(context, ref, u);
      case 'senha':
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
          final r = await api
              .novaSenhaProvisoriaV1UsuariosUsuarioIdSenhaProvisoriaPost(
                usuarioId: u.id,
              );
          senha = r.data!.senhaProvisoria;
        });
        ref.invalidate(usuariosProvider);
        if (senha != null && context.mounted) {
          await mostrarSenhaProvisoria(context, u.email, senha!);
        }
      case 'desativar':
        final ok = await confirmar(
          context,
          titulo: 'Desativar ${u.nome}?',
          texto:
              'Ele perde o acesso na hora. Só o administrador pode reativar.',
          acao: 'Desativar',
        );
        if (!ok || !context.mounted) return;
        await _mudarAtivo(context, ref, u, false);
      case 'reativar':
        await _mudarAtivo(context, ref, u, true);
    }
  }

  Future<void> _mudarAtivo(
    BuildContext context,
    WidgetRef ref,
    UsuarioSaida u,
    bool ativo,
  ) async {
    await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getUsuriosApi()
          .alterarUsuarioV1UsuariosUsuarioIdPatch(
            usuarioId: u.id,
            usuarioAlteracao: UsuarioAlteracao((b) => b..ativo = ativo),
          ),
      sucesso: ativo ? 'Usuário reativado.' : 'Usuário desativado.',
    );
    ref.invalidate(usuariosProvider);
  }
}

/// A senha provisória só existe nesta resposta: o backend não a mostra de novo.
Future<void> mostrarSenhaProvisoria(
  BuildContext context,
  String email,
  String senha,
) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      title: const Text('Senha provisória'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Entregue a $email:'),
          const SizedBox(height: 12),
          SelectableText(
            senha,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontFamily: 'monospace'),
          ),
          const SizedBox(height: 12),
          const Text(
            'Ela aparece só agora. Vale por 15 dias e precisa ser trocada no '
            'primeiro acesso.',
          ),
        ],
      ),
      actions: [
        TextButton.icon(
          icon: const Icon(Icons.copy),
          label: const Text('Copiar'),
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: senha));
            if (context.mounted) avisar(context, 'Senha copiada.');
          },
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Já anotei'),
        ),
      ],
    ),
  );
}

class _FormUsuario extends ConsumerStatefulWidget {
  const _FormUsuario({this.usuario});

  /// Nulo = usuário novo.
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
    // O gestor só cria e altera inventariantes e fiscais.
    final perfis = souAdmin
        ? [Perfil.inventariante, Perfil.fiscal, Perfil.gestor, Perfil.admin]
        : [Perfil.inventariante, Perfil.fiscal];
    final empresas = ref.watch(empresasProvider);
    return Scaffold(
      appBar: AppBar(title: Text(_novo ? 'Novo usuário' : 'Editar usuário')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _nome,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Nome',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      (v ?? '').trim().length < 2 ? 'Informe o nome' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _email,
                  enabled: _novo,
                  keyboardType: TextInputType.emailAddress,
                  autocorrect: false,
                  decoration: InputDecoration(
                    labelText: 'E-mail',
                    helperText: _novo ? null : 'O e-mail não pode ser alterado',
                    border: const OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                          .hasMatch((v ?? '').trim())
                      ? null
                      : 'Informe um e-mail válido',
                ),
                const SizedBox(height: 24),
                Text('Perfil', style: tema.textTheme.titleSmall),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final p in perfis)
                      ChoiceChip(
                        label: Text(nomeDoPerfil(p)),
                        selected: _perfil == p,
                        // Ninguém muda o próprio perfil.
                        onSelected: souEu
                            ? null
                            : (_) => setState(() => _perfil = p),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  descricaoDoPerfil(_perfil),
                  style: tema.textTheme.bodySmall,
                ),
                if (_perfil != Perfil.admin) ...[
                  const SizedBox(height: 24),
                  Text('Empresas', style: tema.textTheme.titleSmall),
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
                        : Column(
                            children: [
                              for (final e in lista)
                                CheckboxListTile(
                                  contentPadding: EdgeInsets.zero,
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  title: Text(e.nome),
                                  value: _empresas.contains(e.id),
                                  onChanged: (marcado) => setState(() {
                                    if (marcado ?? false) {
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
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _enviando ? null : _salvar,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      _enviando
                          ? 'Salvando...'
                          : _novo
                          ? 'Criar usuário'
                          : 'Salvar',
                    ),
                  ),
                ),
                if (_novo) ...[
                  const SizedBox(height: 12),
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
      ),
    );
  }
}
