import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../app/menu.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';
import '../sala/bens_da_sala.dart';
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

/// Os bens de cada sala, para todo mundo. Admin e gestor tocam num bem para
/// corrigir (sala fechada precisa ser reaberta antes).
class TelaBens extends ConsumerStatefulWidget {
  const TelaBens({super.key});

  @override
  ConsumerState<TelaBens> createState() => _TelaBensState();
}

class _TelaBensState extends ConsumerState<TelaBens> {
  String? _empresaId;
  String _busca = '';

  @override
  Widget build(BuildContext context) {
    final empresas = ref.watch(empresasProvider);
    final lista = (empresas.value ?? const <EmpresaSaida>[])
        .where((e) => e.ativo)
        .toList();
    final empresaId = _empresaId ?? (lista.isNotEmpty ? lista.first.id : null);
    return Scaffold(
      appBar: AppBar(title: const Text('Bens')),
      drawer: const MenuApp(),
      body: ConteudoAssincrono(
        valor: empresas,
        aoRepetir: () => ref.invalidate(empresasProvider),
        construir: (_) {
          if (empresaId == null) {
            return const ListaVazia(
              'Nenhuma empresa vinculada ao seu usuário.',
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (lista.length > 1) ...[
                      DropdownButtonFormField<String>(
                        initialValue: empresaId,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Empresa',
                          border: OutlineInputBorder(),
                        ),
                        items: [
                          for (final e in lista)
                            DropdownMenuItem(value: e.id, child: Text(e.nome)),
                        ],
                        onChanged: (v) => setState(() => _empresaId = v),
                      ),
                      const SizedBox(height: 12),
                    ],
                    TextField(
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: 'Buscar por descrição, plaqueta ou sala',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      onChanged: (t) =>
                          setState(() => _busca = t.trim().toLowerCase()),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: _ListaDaEmpresa(empresaId: empresaId, busca: _busca),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ListaDaEmpresa extends ConsumerWidget {
  const _ListaDaEmpresa({required this.empresaId, required this.busca});

  final String empresaId;
  final String busca;

  bool _confere(BemDaSala b) {
    if (busca.isEmpty) return true;
    return [
      b.descricao ?? '',
      b.codigo ?? '',
      rotuloCategoria(b.categoria),
      b.salaCodigo,
      b.salaNome,
    ].any((t) => t.toLowerCase().contains(busca));
  }

  Future<void> _editar(
    BuildContext context,
    WidgetRef ref,
    String inventarioId,
    BemDaSala bem,
  ) async {
    if (bem.salaFechada) {
      avisar(
        context,
        'A sala ${bem.salaCodigo} está fechada. Reabra a sala para editar.',
      );
      return;
    }
    final ok = await editarBem(
      context,
      inventarioId: inventarioId,
      bem: (
        id: bem.id,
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
    final inventario = ref.watch(inventarioAtualProvider(empresaId));
    final edita = fazGestao(ref.watch(sessaoProvider).usuario?.perfil);
    final tema = Theme.of(context);
    return ConteudoAssincrono(
      valor: inventario,
      aoRepetir: () => ref.invalidate(inventarioAtualProvider(empresaId)),
      construir: (inv) {
        if (inv == null) {
          return const ListaVazia('Esta empresa ainda não tem salas.');
        }
        final bens = ref.watch(_bensProvider(inv.id));
        return RefreshIndicator(
          onRefresh: () => ref.refresh(_bensProvider(inv.id).future),
          child: ConteudoAssincrono(
            valor: bens,
            aoRepetir: () => ref.invalidate(_bensProvider(inv.id)),
            construir: (todos) {
              final filtrados = todos.where(_confere).toList();
              if (todos.isEmpty) {
                return const ListaVazia(
                  'Nenhum bem registrado ainda. Os bens aparecem aqui quando '
                  'são adicionados nas salas.',
                );
              }
              if (filtrados.isEmpty) {
                return const ListaVazia('Nenhum bem encontrado nessa busca.');
              }
              final salas = <String, List<BemDaSala>>{};
              for (final b in filtrados) {
                salas.putIfAbsent(b.salaId, () => []).add(b);
              }
              return ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                    child: Text(
                      '${filtrados.length} bem(ns) em ${salas.length} sala(s)'
                      '${edita ? ' · toque num bem para editar' : ''}',
                      style: tema.textTheme.bodySmall,
                    ),
                  ),
                  for (final grupo in salas.values) ...[
                    ListTile(
                      tileColor: tema.colorScheme.surfaceContainerHighest,
                      leading: Icon(
                        grupo.first.salaFechada
                            ? Icons.lock
                            : Icons.meeting_room_outlined,
                      ),
                      title: Text(
                        '${grupo.first.salaCodigo} · ${grupo.first.salaNome}',
                      ),
                      trailing: Text('${grupo.length}'),
                    ),
                    for (final b in grupo)
                      ListTile(
                        leading: Icon(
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
                        trailing: edita
                            ? const Icon(Icons.edit_outlined, size: 20)
                            : null,
                        onTap: edita
                            ? () => _editar(context, ref, inv.id, b)
                            : null,
                      ),
                  ],
                  const SizedBox(height: 16),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
