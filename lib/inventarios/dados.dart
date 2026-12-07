import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inventario_api/inventario_api.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../api/cliente_api.dart';
import '../api/conversoes.dart';
import '../auth/sessao.dart';
import '../gestao/dados_gestao.dart';

/// Sala dentro de um inventário.
typedef ChaveSala = ({String inventarioId, String salaId});

final empresasProvider = FutureProvider.autoDispose<List<EmpresaSaida>>((
  ref,
) async {
  final r = await ref
      .watch(clienteApiProvider)
      .getCadastroApi()
      .listarEmpresasV1EmpresasGet();
  return r.data!.toList();
});

/// Salas fechadas sobre o total, por empresa (barra da lista de empresas).
final andamentoProvider =
    FutureProvider.autoDispose<Map<String, AndamentoEmpresa>>((ref) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getCadastroApi()
          .andamentoV1AndamentoGet();
      return {for (final a in r.data!) a.empresaId: a};
    });

/// O inventário em que a empresa está trabalhando: o aberto mais recente. O app
/// não mostra a lista de inventários; quem abre a empresa cai direto nas salas.
/// Se a empresa ainda não tem nenhum, admin e gestor abrem o primeiro sem
/// perguntar; para os outros perfis vem null.
final inventarioAtualProvider = FutureProvider.autoDispose
    .family<InventarioSaida?, String>((ref, empresaId) async {
      final api = ref.watch(clienteApiProvider).getInventriosApi();
      final r = await api.listarInventariosV1EmpresasEmpresaIdInventariosGet(
        empresaId: empresaId,
      );
      final lista = r.data!.toList();
      if (lista.isNotEmpty) {
        return lista.firstWhere(
          (i) => i.situacao == 'aberto',
          orElse: () => lista.first,
        );
      }
      if (!fazGestao(ref.read(sessaoProvider).usuario?.perfil)) return null;
      final novo = await api.criarInventarioV1EmpresasEmpresaIdInventariosPost(
        empresaId: empresaId,
        inventarioNovo: InventarioNovo(
          (b) => b..nome = 'Inventário ${DateTime.now().year}',
        ),
      );
      return novo.data!;
    });

final inventariosProvider = FutureProvider.autoDispose
    .family<List<InventarioSaida>, String>((ref, empresaId) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getInventriosApi()
          .listarInventariosV1EmpresasEmpresaIdInventariosGet(
            empresaId: empresaId,
          );
      return r.data!.toList();
    });

final salasDoInventarioProvider = FutureProvider.autoDispose
    .family<List<SalaPainel>, String>((ref, inventarioId) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getCampoApi()
          .listarSalasV1InventariosInventarioIdSalasGet(
            inventarioId: inventarioId,
          );
      return r.data!.toList();
    });

final estadoSalaProvider = FutureProvider.autoDispose
    .family<EstadoSala, ChaveSala>((ref, chave) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getCampoApi()
          .obterEstadoV1InventariosInventarioIdSalasSalaIdGet(
            inventarioId: chave.inventarioId,
            salaId: chave.salaId,
          );
      return r.data!;
    });

final analisesDaSalaProvider = FutureProvider.autoDispose
    .family<List<AnaliseSaida>, ChaveSala>((ref, chave) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getIaApi()
          .listarAnalisesV1InventariosInventarioIdSalasSalaIdAnalisesGet(
            inventarioId: chave.inventarioId,
            salaId: chave.salaId,
          );
      return r.data!.toList();
    });

/// Uma categoria e a regra do que conta como UM bem.
class Categoria {
  const Categoria(this.nome, this.regra);

  final String nome;
  final String regra;
}

/// Categorias do backend. A lista nunca fica escrita no app: vem de
/// `GET /v1/categorias` e uma cópia fica no aparelho para o uso offline.
final categoriasProvider = FutureProvider<List<Categoria>>((ref) async {
  final pasta = await getApplicationSupportDirectory();
  final copia = File(p.join(pasta.path, 'categorias.json'));
  try {
    final r = await ref
        .watch(clienteApiProvider)
        .getCadastroApi()
        .listarCategoriasV1CategoriasGet();
    final lista = [
      for (final c in r.data!) Categoria(textoDoEnum(c.categoria), c.regra),
    ];
    await copia.writeAsString(
      jsonEncode([
        for (final c in lista) {'categoria': c.nome, 'regra': c.regra},
      ]),
    );
    return lista;
  } catch (_) {
    if (!await copia.exists()) rethrow;
    final guardado = jsonDecode(await copia.readAsString()) as List;
    return [
      for (final c in guardado)
        Categoria(c['categoria'] as String, c['regra'] as String),
    ];
  }
});
