import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../api/conversoes.dart';
import '../comum/widgets.dart';
import 'dados_gestao.dart';

/// Unidades e salas de uma empresa: criar, renomear sala e desativar sala.
/// Os inventários da empresa passam a mostrar as salas ativas daqui.
class TelaEstrutura extends ConsumerWidget {
  const TelaEstrutura({
    super.key,
    required this.empresaId,
    required this.nomeEmpresa,
  });

  final String empresaId;
  final String nomeEmpresa;

  void _atualizar(WidgetRef ref) {
    ref.invalidate(unidadesProvider(empresaId));
    ref.invalidate(salasDaEmpresaProvider(empresaId));
  }

  Future<void> _novaUnidade(BuildContext context, WidgetRef ref) async {
    final dados = await pedirCampos(
      context,
      titulo: 'Nova unidade',
      confirmar: 'Criar',
      campos: const [
        CampoTexto(
          'codigo',
          'Código',
          ajuda: 'Curto e sem espaço. Ex.: MATRIZ',
          validar: validarCodigo,
        ),
        CampoTexto('nome', 'Nome', ajuda: 'Ex.: Matriz São Paulo'),
      ],
    );
    if (dados == null || !context.mounted) return;
    await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getCadastroApi()
          .criarUnidadeV1EmpresasEmpresaIdUnidadesPost(
            empresaId: empresaId,
            unidadeNova: UnidadeNova(
              (b) => b
                ..codigo = dados['codigo']
                ..nome = dados['nome'],
            ),
          ),
      sucesso: 'Unidade criada.',
    );
    _atualizar(ref);
  }

  Future<void> _novaSala(
    BuildContext context,
    WidgetRef ref,
    UnidadeSaida unidade,
  ) async {
    final dados = await pedirSala(
      context,
      titulo: 'Nova sala em ${unidade.nome}',
      comCodigo: true,
    );
    if (dados == null || !context.mounted) return;
    await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getCadastroApi()
          .criarSalaV1EmpresasEmpresaIdSalasPost(
            empresaId: empresaId,
            salaNova: SalaNova(
              (b) => b
                ..unidadeId = unidade.id
                ..codigo = dados.codigo
                ..nome = dados.nome
                ..uso = enumDoTexto<SalaNovaUsoEnum>(dados.uso),
            ),
          ),
      sucesso: 'Sala criada.',
    );
    _atualizar(ref);
  }

  Future<void> _acoesDaSala(
    BuildContext context,
    WidgetRef ref,
    SalaSaida sala,
  ) async {
    final acao = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(title: Text('${sala.codigo} · ${sala.nome}')),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Renomear'),
              onTap: () => Navigator.pop(context, 'renomear'),
            ),
            ListTile(
              leading: const Icon(Icons.event_repeat),
              title: Text(
                textoDoEnum(sala.uso) == 'diario'
                    ? 'Mudar para uso eventual'
                    : 'Mudar para uso diário',
              ),
              subtitle: Text('Hoje: ${rotulosUso[textoDoEnum(sala.uso)]}'),
              onTap: () => Navigator.pop(context, 'uso'),
            ),
            ListTile(
              leading: Icon(
                sala.ativo ? Icons.block : Icons.check_circle_outline,
              ),
              title: Text(sala.ativo ? 'Desativar' : 'Reativar'),
              subtitle: sala.ativo
                  ? const Text('A sala sai dos próximos trabalhos')
                  : null,
              onTap: () => Navigator.pop(context, 'ativo'),
            ),
          ],
        ),
      ),
    );
    if (acao == null || !context.mounted) return;
    SalaAlteracao? alteracao;
    if (acao == 'renomear') {
      final dados = await pedirCampos(
        context,
        titulo: 'Renomear ${sala.codigo}',
        campos: [CampoTexto('nome', 'Nome', inicial: sala.nome)],
      );
      if (dados == null) return;
      alteracao = SalaAlteracao((b) => b..nome = dados['nome']);
    } else if (acao == 'uso') {
      final novo = textoDoEnum(sala.uso) == 'diario' ? 'eventual' : 'diario';
      alteracao = SalaAlteracao(
        (b) => b..uso = enumDoTexto<SalaAlteracaoUsoEnum>(novo),
      );
    } else {
      alteracao = SalaAlteracao((b) => b..ativo = !sala.ativo);
    }
    if (!context.mounted) return;
    await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getCadastroApi()
          .alterarSalaV1SalasSalaIdPatch(
            salaId: sala.id,
            salaAlteracao: alteracao!,
          ),
      sucesso: 'Sala atualizada.',
    );
    _atualizar(ref);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unidades = ref.watch(unidadesProvider(empresaId));
    final salas = ref.watch(salasDaEmpresaProvider(empresaId));
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Unidades e salas'),
            if (nomeEmpresa.isNotEmpty)
              Text(nomeEmpresa, style: tema.textTheme.bodySmall),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add_business_outlined),
        label: const Text('Nova unidade'),
        onPressed: () => _novaUnidade(context, ref),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _atualizar(ref);
          await ref.read(unidadesProvider(empresaId).future);
        },
        child: ConteudoAssincrono(
          valor: unidades,
          aoRepetir: () => _atualizar(ref),
          construir: (listaUnidades) => ConteudoAssincrono(
            valor: salas,
            aoRepetir: () => _atualizar(ref),
            construir: (listaSalas) {
              if (listaUnidades.isEmpty) {
                return const ListaVazia(
                  'Nenhuma unidade ainda. Crie a primeira unidade (o prédio ou '
                  'a filial) e depois as salas dela.',
                );
              }
              return ListView(
                padding: const EdgeInsets.only(bottom: 88),
                children: [
                  for (final u in listaUnidades) ...[
                    ListTile(
                      tileColor: tema.colorScheme.surfaceContainerHighest,
                      leading: const Icon(Icons.apartment),
                      title: Text('${u.codigo} · ${u.nome}'),
                      trailing: TextButton.icon(
                        icon: const Icon(Icons.add),
                        label: const Text('Sala'),
                        onPressed: () => _novaSala(context, ref, u),
                      ),
                    ),
                    if (!listaSalas.any((s) => s.unidadeId == u.id))
                      const ListTile(
                        dense: true,
                        title: Text('Nenhuma sala nesta unidade.'),
                      ),
                    for (final s in listaSalas.where(
                      (s) => s.unidadeId == u.id,
                    ))
                      ListTile(
                        leading: Icon(
                          s.ativo
                              ? Icons.meeting_room_outlined
                              : Icons.no_meeting_room_outlined,
                        ),
                        title: Text('${s.codigo} · ${s.nome}'),
                        subtitle: Align(
                          alignment: Alignment.centerLeft,
                          child: s.ativo
                              ? Etiqueta(rotulosUso[textoDoEnum(s.uso)] ?? '')
                              : const Etiqueta('Desativada', alerta: true),
                        ),
                        trailing: const Icon(Icons.more_vert),
                        onTap: () => _acoesDaSala(context, ref, s),
                      ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
