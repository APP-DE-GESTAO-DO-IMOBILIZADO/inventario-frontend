import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../app/menu.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';
import '../sala/bens_da_sala.dart';
import '../sala/foto_do_bem.dart';
import 'dados_gestao.dart';

final _bensProvider = FutureProvider.autoDispose
    .family<List<BemDaSala>, String>((ref, inventarioId) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getCampoApi()
          .listarBensV1InventariosInventarioIdLeiturasGet(
            inventarioId: inventarioId,
          );
      return r.data!.toList();
    });

/// Bens de cada sala, para todo mundo: escolhe a empresa nas bolinhas do alto,
/// toca na sala e vê os bens dela. Admin e gestor tocam num bem para editar.
class TelaBens extends ConsumerStatefulWidget {
  const TelaBens({super.key});

  @override
  ConsumerState<TelaBens> createState() => _TelaBensState();
}

class _TelaBensState extends ConsumerState<TelaBens> {
  String? _empresaId;

  @override
  Widget build(BuildContext context) {
    final empresas = ref.watch(empresasProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Bens')),
      drawer: const MenuApp(),
      body: ConteudoAssincrono(
        valor: empresas,
        aoRepetir: () => ref.invalidate(empresasProvider),
        construir: (todas) {
          final lista = todas.where((e) => e.ativo).toList();
          if (lista.isEmpty) {
            return const ListaVazia(
              'Nenhuma empresa vinculada ao seu usuário.',
            );
          }
          final escolhida = lista.firstWhere(
            (e) => e.id == _empresaId,
            orElse: () => lista.first,
          );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: [
                    for (final e in lista)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(e.nome),
                          selected: e.id == escolhida.id,
                          onSelected: (_) => setState(() => _empresaId = e.id),
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(child: _SalasDaEmpresa(empresa: escolhida)),
            ],
          );
        },
      ),
    );
  }
}

/// Uma linha por sala da empresa, com quantos bens ela tem.
class _SalasDaEmpresa extends ConsumerWidget {
  const _SalasDaEmpresa({required this.empresa});

  final EmpresaSaida empresa;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inventario = ref.watch(inventarioAtualProvider(empresa.id));
    return ConteudoAssincrono(
      valor: inventario,
      aoRepetir: () => ref.invalidate(inventarioAtualProvider(empresa.id)),
      construir: (inv) {
        if (inv == null) {
          return const ListaVazia('Esta empresa ainda não tem salas.');
        }
        final salas = ref.watch(salasDoInventarioProvider(inv.id));
        final bens = ref.watch(_bensProvider(inv.id));
        return RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(salasDoInventarioProvider(inv.id));
            await ref.refresh(_bensProvider(inv.id).future).then((_) {});
          },
          child: ConteudoAssincrono(
            valor: salas,
            aoRepetir: () => ref.invalidate(salasDoInventarioProvider(inv.id)),
            construir: (listaSalas) {
              if (listaSalas.isEmpty) {
                return const ListaVazia('Esta empresa ainda não tem salas.');
              }
              final quantos = <String, int>{};
              for (final b in bens.value ?? const <BemDaSala>[]) {
                quantos[b.salaId] = (quantos[b.salaId] ?? 0) + 1;
              }
              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                children: [
                  for (final s in listaSalas)
                    Card(
                      child: ListTile(
                        leading: Icon(
                          s.situacao == SalaPainelSituacaoEnum.fechada
                              ? Icons.verified
                              : Icons.meeting_room_outlined,
                        ),
                        title: Text('${s.codigo} · ${s.nome}'),
                        subtitle: Text(
                          bens.hasValue
                              ? '${quantos[s.id] ?? 0} bem(ns)'
                              : 'Carregando...',
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => _TelaBensDaSala(
                              inventarioId: inv.id,
                              salaId: s.id,
                              titulo: '${s.codigo} · ${s.nome}',
                              empresa: empresa.nome,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}

/// Os bens de uma sala. Admin e gestor tocam num bem para editar.
class _TelaBensDaSala extends ConsumerWidget {
  const _TelaBensDaSala({
    required this.inventarioId,
    required this.salaId,
    required this.titulo,
    required this.empresa,
  });

  final String inventarioId;
  final String salaId;
  final String titulo;
  final String empresa;

  Future<void> _editar(
    BuildContext context,
    WidgetRef ref,
    BemDaSala bem,
  ) async {
    if (bem.salaFechada) {
      avisar(context, 'A sala está fechada. Reabra a sala para editar.');
      return;
    }
    final ok = await editarBem(
      context,
      inventarioId: inventarioId,
      bem: (
        id: bem.id,
        salaId: bem.salaId,
        fotoId: bem.fotoId,
        categoria: bem.categoria,
        codigo: bem.codigo,
        estado: bem.estado,
        descricao: bem.descricao,
      ),
    );
    if (ok) ref.invalidate(_bensProvider(inventarioId));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final edita = fazGestao(ref.watch(sessaoProvider).usuario?.perfil);
    final bens = ref.watch(_bensProvider(inventarioId));
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(titulo),
            Text(empresa, style: tema.textTheme.bodySmall),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(_bensProvider(inventarioId).future),
        child: ConteudoAssincrono(
          valor: bens,
          aoRepetir: () => ref.invalidate(_bensProvider(inventarioId)),
          construir: (todos) {
            final daSala = todos.where((b) => b.salaId == salaId).toList();
            if (daSala.isEmpty) {
              return const ListaVazia('Nenhum bem registrado nesta sala.');
            }
            return ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                  child: Text(
                    '${daSala.length} bem(ns)'
                    '${edita && !daSala.first.salaFechada ? ' · toque para editar' : ''}'
                    '${daSala.first.salaFechada ? ' · sala fechada' : ''}',
                    style: tema.textTheme.bodySmall,
                  ),
                ),
                for (final b in daSala)
                  ListTile(
                    leading: b.fotoId != null
                        ? MiniaturaFoto(b.fotoId!)
                        : Icon(
                            b.codigo == null
                                ? Icons.label_off_outlined
                                : Icons.qr_code_2,
                          ),
                    title: Text(
                      (b.descricao ?? '').isNotEmpty
                          ? b.descricao!
                          : rotuloCategoria(b.categoria),
                    ),
                    subtitle: Text(
                      [
                        rotuloCategoria(b.categoria),
                        b.codigo == null
                            ? 'Sem plaqueta'
                            : 'Plaqueta ${b.codigo}',
                        if (b.estado != null)
                          rotulosEstado[b.estado] ?? b.estado!,
                      ].join(' · '),
                    ),
                    trailing: edita && !b.salaFechada
                        ? const Icon(Icons.edit_outlined, size: 20)
                        : null,
                    onTap: edita ? () => _editar(context, ref, b) : null,
                  ),
                const SizedBox(height: 16),
              ],
            );
          },
        ),
      ),
    );
  }
}
