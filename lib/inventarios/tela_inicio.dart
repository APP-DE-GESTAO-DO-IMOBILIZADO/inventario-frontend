import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../app/menu.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../gestao/dados_gestao.dart';
import 'dados.dart';
import 'tela_salas.dart';

/// Primeira tela depois do login: as empresas do usuário. Quem tem uma
/// empresa só vai direto para os inventários dela; o admin sempre vê a lista,
/// porque é aqui que ele cadastra empresa.
class TelaInicio extends ConsumerWidget {
  const TelaInicio({super.key});

  Future<void> _novaEmpresa(BuildContext context, WidgetRef ref) async {
    final dados = await pedirCampos(
      context,
      titulo: 'Nova empresa',
      confirmar: 'Continuar',
      campos: const [
        CampoTexto('nome', 'Nome'),
        CampoTexto(
          'descricao',
          'Descrição',
          opcional: true,
          ajuda: 'Ex.: cliente de auditoria, filial de Recife',
        ),
      ],
    );
    if (dados == null || !context.mounted) return;
    // LGPD: as fotos só vão à IA se o cliente autorizou o provedor.
    final comIa = await confirmar(
      context,
      titulo: 'Contagem por IA',
      texto:
          'O cliente autorizou o envio das fotos das salas para a IA '
          '(OpenRouter)? Sem a autorização, a contagem desta empresa é só '
          'manual.',
      acao: 'Autorizou',
      negar: 'Não autorizou',
    );
    if (!context.mounted) return;
    await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getCadastroApi()
          .criarEmpresaV1EmpresasPost(
            empresaNova: EmpresaNova((b) {
              b.nome = dados['nome'];
              if (dados['descricao']!.isNotEmpty) {
                b.descricao = dados['descricao'];
              }
              if (comIa) {
                b.provedoresPermitidos.replace([
                  EmpresaNovaProvedoresPermitidosEnum.openrouter,
                ]);
              }
            }),
          ),
      sucesso: 'Empresa criada.',
    );
    ref.invalidate(empresasProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final empresas = ref.watch(empresasProvider);
    final andamento = ref.watch(andamentoProvider).value ?? const {};
    final admin = ref.watch(sessaoProvider).usuario?.perfil == Perfil.admin;
    final unica = !admin && empresas.value?.length == 1
        ? empresas.value!.single
        : null;
    if (unica != null) {
      return TelaSalasDaEmpresa(
        empresaId: unica.id,
        nomeEmpresa: unica.nome,
        comMenu: true,
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Empresas')),
      drawer: const MenuApp(),
      floatingActionButton: admin
          ? FloatingActionButton.extended(
              icon: const Icon(Icons.add_business_outlined),
              label: const Text('Nova empresa'),
              onPressed: () => _novaEmpresa(context, ref),
            )
          : null,
      body: RefreshIndicator(
        onRefresh: () {
          ref.invalidate(andamentoProvider);
          return ref.refresh(empresasProvider.future);
        },
        child: ConteudoAssincrono(
          valor: empresas,
          aoRepetir: () => ref.invalidate(empresasProvider),
          construir: (lista) {
            if (lista.isEmpty) {
              return ListaVazia(
                admin
                    ? 'Nenhuma empresa cadastrada. Crie a primeira.'
                    : 'Nenhuma empresa vinculada ao seu usuário.',
              );
            }
            return ListView.separated(
              itemCount: lista.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final e = lista[i];
                return ListTile(
                  leading: const Icon(Icons.business),
                  title: Text(e.nome),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!e.ativo)
                        const Text('Desativada')
                      else if ((e.descricao ?? '').isNotEmpty)
                        Text(e.descricao!),
                      if (andamento[e.id] != null)
                        _BarraEmpresa(andamento[e.id]!),
                    ],
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    await context.push(
                      Uri(
                        path: '/empresas/${e.id}/salas',
                        queryParameters: {'nome': e.nome},
                      ).toString(),
                    );
                    // Na volta, a barra mostra o que foi fechado lá dentro.
                    ref.invalidate(andamentoProvider);
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}

/// Quantas salas da empresa já foram fechadas, com o aviso de completo.
class _BarraEmpresa extends StatelessWidget {
  const _BarraEmpresa(this.andamento);

  final AndamentoEmpresa andamento;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final a = andamento;
    if (a.inventarios == 0 || a.salas == 0) {
      return Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(
          a.inventarios == 0 ? 'Sem inventário' : 'Sem salas cadastradas',
          style: tema.textTheme.bodySmall,
        ),
      );
    }
    final completo = a.fechadas >= a.salas;
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LinearProgressIndicator(
            value: a.fechadas / a.salas,
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              if (completo) ...[
                Icon(
                  Icons.check_circle,
                  size: 14,
                  color: tema.colorScheme.primary,
                ),
                const SizedBox(width: 4),
              ],
              Text(
                completo
                    ? 'Completo · ${a.salas} de ${a.salas} salas'
                    : '${a.fechadas} de ${a.salas} salas',
                style: tema.textTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
