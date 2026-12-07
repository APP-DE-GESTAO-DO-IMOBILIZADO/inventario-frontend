import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../api/conversoes.dart';
import '../app/rotas.dart';
import '../app/tema.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../gestao/dados_gestao.dart';
import '../gestao/tela_faltas.dart';
import 'dados.dart';

/// Entrada de uma empresa: vai direto para as salas do inventário atual dela.
class TelaSalasDaEmpresa extends ConsumerWidget {
  const TelaSalasDaEmpresa({
    super.key,
    required this.empresaId,
    required this.nomeEmpresa,
  });

  final String empresaId;
  final String nomeEmpresa;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inventario = ref.watch(inventarioAtualProvider(empresaId));
    final inv = inventario.value;
    if (inv != null) {
      return TelaSalas(
        inventarioId: inv.id,
        nomeInventario: nomeEmpresa,
        empresaId: empresaId,
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(nomeEmpresa)),
      body: ConteudoAssincrono(
        valor: inventario,
        aoRepetir: () => ref.invalidate(inventarioAtualProvider(empresaId)),
        construir: (_) => const ListaVazia(
          'Esta empresa ainda não tem salas. Peça ao gestor para cadastrar.',
        ),
      ),
    );
  }
}

/// Filtro da lista de salas.
enum _Filtro { todas, faltam, andamento, verificadas }

class TelaSalas extends ConsumerStatefulWidget {
  const TelaSalas({
    super.key,
    required this.inventarioId,
    required this.nomeInventario,
    this.empresaId,
  });

  final String inventarioId;
  final String nomeInventario;

  /// Com a empresa, admin e gestor ganham o botão "Nova sala".
  final String? empresaId;

  @override
  ConsumerState<TelaSalas> createState() => _TelaSalasState();
}

class _TelaSalasState extends ConsumerState<TelaSalas> {
  final _busca = TextEditingController();
  _Filtro _filtro = _Filtro.todas;

  String get inventarioId => widget.inventarioId;

  @override
  void dispose() {
    _busca.dispose();
    super.dispose();
  }

  /// Cria a sala pedindo só o nome. O código (S01, S02...) e a unidade são
  /// resolvidos aqui: sem unidade, cria a "Geral"; com várias, pergunta qual.
  Future<void> _novaSala() async {
    final empresa = widget.empresaId!;
    final api = ref.read(clienteApiProvider).getCadastroApi();
    List<UnidadeSaida> unidades = [];
    List<SalaSaida> existentes = [];
    final leu = await tentar(context, () async {
      unidades = (await api.listarUnidadesV1EmpresasEmpresaIdUnidadesGet(
        empresaId: empresa,
      )).data!.toList();
      existentes = (await api.listarSalasV1EmpresasEmpresaIdSalasGet(
        empresaId: empresa,
      )).data!.toList();
    });
    if (!leu || !mounted) return;

    String? unidadeId = unidades.length == 1 ? unidades.single.id : null;
    if (unidades.length > 1) {
      unidadeId = await showDialog<String>(
        context: context,
        builder: (context) => SimpleDialog(
          title: const Text('Em qual unidade?'),
          children: [
            for (final u in unidades)
              SimpleDialogOption(
                onPressed: () => Navigator.pop(context, u.id),
                child: Text('${u.codigo} · ${u.nome}'),
              ),
          ],
        ),
      );
      if (unidadeId == null || !mounted) return;
    }

    final dados = await pedirSala(context, titulo: 'Nova sala');
    if (dados == null || !mounted) return;

    final usados = {for (final s in existentes) s.codigo.toUpperCase()};
    var numero = existentes.length + 1;
    while (usados.contains('S${numero.toString().padLeft(2, '0')}')) {
      numero++;
    }
    final codigo = 'S${numero.toString().padLeft(2, '0')}';

    await tentar(context, () async {
      unidadeId ??= (await api.criarUnidadeV1EmpresasEmpresaIdUnidadesPost(
        empresaId: empresa,
        unidadeNova: UnidadeNova(
          (b) => b
            ..codigo = 'GERAL'
            ..nome = 'Geral',
        ),
      )).data!.id;
      await api.criarSalaV1EmpresasEmpresaIdSalasPost(
        empresaId: empresa,
        salaNova: SalaNova(
          (b) => b
            ..unidadeId = unidadeId
            ..codigo = codigo
            ..nome = dados.nome
            ..uso = enumDoTexto<SalaNovaUsoEnum>(dados.uso),
        ),
      );
    }, sucesso: 'Sala criada.');
    ref.invalidate(salasDoInventarioProvider(inventarioId));
  }

  Future<void> _abrir(String caminho, {bool faltas = false}) async {
    await context.push(caminho);
    ref.invalidate(salasDoInventarioProvider(inventarioId));
    if (faltas) ref.invalidate(faltasDoInventarioProvider(inventarioId));
  }

  String _comNome(String tela) => Uri(
    path: '/inventarios/$inventarioId/$tela',
    queryParameters: {'nome': widget.nomeInventario},
  ).toString();

  bool _passa(SalaPainel s) {
    final busca = _busca.text.trim().toLowerCase();
    if (busca.isNotEmpty &&
        !'${s.codigo} ${s.nome}'.toLowerCase().contains(busca)) {
      return false;
    }
    return switch (_filtro) {
      _Filtro.todas => true,
      _Filtro.faltam => s.situacao != SalaPainelSituacaoEnum.fechada,
      _Filtro.andamento => s.situacao == SalaPainelSituacaoEnum.emAndamento,
      _Filtro.verificadas => s.situacao == SalaPainelSituacaoEnum.fechada,
    };
  }

  @override
  Widget build(BuildContext context) {
    final salas = ref.watch(salasDoInventarioProvider(inventarioId));
    final perfil = ref.watch(sessaoProvider).usuario?.perfil;
    final gestao = fazGestao(perfil);
    final faltas = gestao
        ? ref
              .watch(faltasDoInventarioProvider(inventarioId))
              .value
              ?.fold<int>(0, (soma, f) => soma + f.pendencias.length)
        : null;
    final criaSala = widget.empresaId != null && gestao;
    return Scaffold(
      floatingActionButton: criaSala
          ? FloatingActionButton.extended(
              icon: const Icon(Icons.add),
              label: const Text('Nova sala'),
              onPressed: _novaSala,
            )
          : null,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Salas'),
            Text(
              widget.nomeInventario,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () {
          if (gestao) ref.invalidate(faltasDoInventarioProvider(inventarioId));
          return ref.refresh(salasDoInventarioProvider(inventarioId).future);
        },
        child: ConteudoAssincrono(
          valor: salas,
          aoRepetir: () =>
              ref.invalidate(salasDoInventarioProvider(inventarioId)),
          construir: (lista) {
            if (lista.isEmpty) {
              return ListaVazia(
                criaSala
                    ? 'Nenhuma sala ainda. Toque em "Nova sala" para criar a '
                          'primeira.'
                    : 'Nenhuma sala cadastrada.',
              );
            }
            int conta(bool Function(SalaPainel) f) => lista.where(f).length;
            final fechadas = conta(
              (s) => s.situacao == SalaPainelSituacaoEnum.fechada,
            );
            final andamento = conta(
              (s) => s.situacao == SalaPainelSituacaoEnum.emAndamento,
            );
            final visiveis = lista.where(_passa).toList();
            return ListView(
              padding: EdgeInsets.fromLTRB(16, 0, 16, criaSala ? 96 : 24),
              children: [
                if (perfil == Perfil.fiscal) ...[
                  const Faixa.somenteConsulta(),
                  const SizedBox(height: 10),
                ],
                if (gestao) ...[
                  _Atalhos(
                    faltas: faltas,
                    aoRelatorio: () => _abrir(
                      Uri(
                        path: '/inventarios/$inventarioId/relatorio',
                        queryParameters: {'nome': widget.nomeInventario},
                      ).toString(),
                    ),
                    aoPendencias: () => _abrir(
                      '/inventarios/$inventarioId/faltas',
                      faltas: true,
                    ),
                    outros: [
                      (
                        Icons.upload_file_outlined,
                        'Planilha do cliente',
                        () => _abrir(_comNome('planilha')),
                      ),
                      (
                        Icons.compare_arrows,
                        'Conciliação',
                        () => _abrir(_comNome('conciliacao')),
                      ),
                      (
                        Icons.flag_outlined,
                        'Concluir inventário',
                        () => _abrir(_comNome('concluir')),
                      ),
                    ],
                    aoUnidades: widget.empresaId == null
                        ? null
                        : () => _abrir(
                            Uri(
                              path: '/empresas/${widget.empresaId}/estrutura',
                              queryParameters: {'nome': widget.nomeInventario},
                            ).toString(),
                          ),
                  ),
                  const SizedBox(height: 10),
                ],
                TextField(
                  controller: _busca,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Buscar sala pelo nome ou código',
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
                      for (final (f, rotulo) in [
                        (_Filtro.todas, 'Todas ${lista.length}'),
                        (_Filtro.faltam, 'Faltam ${lista.length - fechadas}'),
                        (_Filtro.andamento, 'Em andamento $andamento'),
                        (_Filtro.verificadas, 'Verificadas $fechadas'),
                      ])
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            label: Text(rotulo),
                            selected: _filtro == f,
                            onSelected: (_) => setState(() => _filtro = f),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                _Andamento(fechadas: fechadas, total: lista.length),
                const SizedBox(height: 4),
                if (visiveis.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'Nenhuma sala com este filtro.',
                      textAlign: TextAlign.center,
                    ),
                  )
                else
                  Card(
                    child: Column(
                      children: [
                        for (final (i, sala) in visiveis.indexed) ...[
                          if (i > 0) const Divider(height: 1, indent: 56),
                          ListTile(
                            leading: SeloSituacaoSala(sala.situacao),
                            title: Text(
                              '${sala.codigo} · ${sala.nome}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              '${textoSituacaoSala(sala.situacao)} · '
                              '${textoBens(sala.leituras)}',
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => _abrir(
                              caminhoSala((
                                inventarioId: inventarioId,
                                salaId: sala.id,
                              )),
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

/// Atalhos da gestão, com nome (antes eram ícones soltos no alto).
class _Atalhos extends StatelessWidget {
  const _Atalhos({
    required this.faltas,
    required this.aoRelatorio,
    required this.aoPendencias,
    required this.aoUnidades,
    this.outros = const [],
  });

  final int? faltas;
  final VoidCallback aoRelatorio;
  final VoidCallback aoPendencias;
  final VoidCallback? aoUnidades;

  /// Mais atalhos (ícone, nome, ação), depois dos principais.
  final List<(IconData, String, VoidCallback)> outros;

  @override
  Widget build(BuildContext context) {
    final temFaltas = (faltas ?? 0) > 0;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ActionChip(
            avatar: const Icon(Icons.assessment_outlined, size: 18),
            label: const Text('Relatório'),
            onPressed: aoRelatorio,
          ),
          const SizedBox(width: 6),
          ActionChip(
            avatar: Icon(
              Icons.inbox_outlined,
              size: 18,
              color: temFaltas ? corAtencao : null,
            ),
            label: Text(
              temFaltas ? 'Pendências $faltas' : 'Pendências',
              style: temFaltas
                  ? const TextStyle(
                      color: corAtencao,
                      fontWeight: FontWeight.w700,
                    )
                  : null,
            ),
            side: temFaltas ? const BorderSide(color: Color(0x55C62828)) : null,
            backgroundColor: temFaltas ? const Color(0xFFFDECEC) : null,
            onPressed: aoPendencias,
          ),
          if (aoUnidades != null) ...[
            const SizedBox(width: 6),
            ActionChip(
              avatar: const Icon(Icons.apartment, size: 18),
              label: const Text('Unidades e salas'),
              onPressed: aoUnidades,
            ),
          ],
          for (final (icone, rotulo, acao) in outros) ...[
            const SizedBox(width: 6),
            ActionChip(
              avatar: Icon(icone, size: 18),
              label: Text(rotulo),
              onPressed: acao,
            ),
          ],
        ],
      ),
    );
  }
}

/// Cartão com quantas salas já foram verificadas.
class _Andamento extends StatelessWidget {
  const _Andamento({required this.fechadas, required this.total});

  final int fechadas;
  final int total;

  @override
  Widget build(BuildContext context) {
    final pct = total == 0 ? 0 : (fechadas * 100 / total).round();
    final completo = fechadas == total;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    completo
                        ? 'Todas as $total salas verificadas'
                        : '$fechadas de $total salas verificadas',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                Text(
                  '$pct%',
                  style: const TextStyle(
                    color: corVerificada,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: total == 0 ? 0 : fechadas / total,
              minHeight: 8,
              color: corVerificada,
              backgroundColor: const Color(0xFFE3E8EE),
              borderRadius: BorderRadius.circular(4),
            ),
          ],
        ),
      ),
    );
  }
}

String textoSituacaoSala(SalaPainelSituacaoEnum s) => switch (s) {
  SalaPainelSituacaoEnum.naoIniciada => 'Não iniciada',
  SalaPainelSituacaoEnum.emAndamento => 'Em andamento',
  SalaPainelSituacaoEnum.fechada => 'Verificada',
  _ => s.name,
};

/// "Nenhum bem", "1 bem", "12 bens".
String textoBens(int n) => switch (n) {
  0 => 'Nenhum bem',
  1 => '1 bem',
  _ => '$n bens',
};

/// Bolinha da situação da sala: verde verificada, amarela em andamento,
/// contorno cinza não iniciada.
class SeloSituacaoSala extends StatelessWidget {
  const SeloSituacaoSala(this.situacao, {super.key});

  final SalaPainelSituacaoEnum situacao;

  @override
  Widget build(BuildContext context) {
    final (icone, cor) = switch (situacao) {
      SalaPainelSituacaoEnum.fechada => (Icons.check, corVerificada),
      SalaPainelSituacaoEnum.emAndamento => (Icons.schedule, corAndamento),
      _ => (null, const Color(0xFF8A94A0)),
    };
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: icone == null ? Colors.white : cor,
        border: icone == null ? Border.all(color: cor, width: 2) : null,
      ),
      child: icone == null ? null : Icon(icone, size: 17, color: Colors.white),
    );
  }
}
