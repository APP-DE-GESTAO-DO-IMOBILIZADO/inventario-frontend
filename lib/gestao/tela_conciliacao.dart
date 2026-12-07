import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/baixar.dart';
import '../api/cliente_api.dart';
import '../app/tema.dart';
import '../comum/widgets.dart';

/// O inventário (para saber se a planilha do cliente já foi importada e se
/// ele já foi concluído).
final inventarioPorIdProvider = FutureProvider.autoDispose
    .family<InventarioSaida, String>((ref, inventarioId) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getInventriosApi()
          .obterV1InventariosInventarioIdGet(inventarioId: inventarioId);
      return r.data!;
    });

/// Conciliação 9.2: base do cliente contra o que foi achado nas salas.
final conciliacaoProvider = FutureProvider.autoDispose
    .family<ConciliacaoInventario, String>((ref, inventarioId) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getInventriosApi()
          .conciliacaoV1InventariosInventarioIdConciliacaoGet(
            inventarioId: inventarioId,
          );
      return r.data!;
    });

/// As três listas usuais, somando as situações do servidor.
({int achados, int naoAchados, int foraDaBase}) tresNumeros(
  ConciliacaoInventario c,
) {
  int n(String chave) => c.resumo[chave] ?? 0;
  return (
    achados: n('localizado_cadastrado') + n('sala_divergente'),
    naoAchados: n('nao_localizado'),
    foraDaBase: n('nao_cadastrado') + n('achado_sem_plaqueta'),
  );
}

const _tiposDeAlerta = <String, String>{
  'codigo_em_varias_salas': 'Plaqueta em mais de uma sala',
  'categoria_divergente': 'Categoria diferente da planilha',
  'baixado_encontrado': 'Bem baixado que foi achado',
  'terceiro_com_plaqueta': 'Bem de terceiro com plaqueta',
  'inservivel': 'Bens inservíveis',
};

void baixarExportacao(
  BuildContext context,
  WidgetRef ref,
  String inventarioId,
) => baixarEAbrir(
  context,
  ref,
  caminho: '/v1/inventarios/$inventarioId/exportacao',
  nomeArquivo: 'inventario-${inventarioId.substring(0, 8)}.xlsx',
);

class TelaConciliacao extends ConsumerWidget {
  const TelaConciliacao({
    super.key,
    required this.inventarioId,
    required this.nomeInventario,
  });

  final String inventarioId;
  final String nomeInventario;

  Future<void> _atualizar(WidgetRef ref) async {
    ref.invalidate(inventarioPorIdProvider(inventarioId));
    ref.invalidate(conciliacaoProvider(inventarioId));
    await ref.read(inventarioPorIdProvider(inventarioId).future);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inventario = ref.watch(inventarioPorIdProvider(inventarioId));
    final conciliacao = ref.watch(conciliacaoProvider(inventarioId));
    final temBase = inventario.value?.baseSha256 != null;
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Conciliação'),
            Text(
              'Planilha do cliente × o que foi achado',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          if (temBase)
            TextButton.icon(
              onPressed: () => baixarExportacao(context, ref, inventarioId),
              icon: const Icon(Icons.file_download_outlined),
              label: const Text('Excel'),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => _atualizar(ref),
        child: ConteudoAssincrono(
          valor: inventario,
          aoRepetir: () =>
              ref.invalidate(inventarioPorIdProvider(inventarioId)),
          construir: (inv) {
            if (inv.baseSha256 == null) {
              return ListView(
                padding: const EdgeInsets.all(32),
                children: const [
                  SizedBox(height: 40),
                  Icon(Icons.table_chart_outlined, size: 56, color: corMarca),
                  SizedBox(height: 16),
                  Text(
                    'Importe a planilha do cliente para comparar.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'A conciliação compara a planilha do imobilizado com os '
                    'bens achados nas salas.',
                    textAlign: TextAlign.center,
                  ),
                ],
              );
            }
            return ConteudoAssincrono(
              valor: conciliacao,
              aoRepetir: () =>
                  ref.invalidate(conciliacaoProvider(inventarioId)),
              construir: (c) => _Conteudo(
                conciliacao: c,
                aoBaixar: () => baixarExportacao(context, ref, inventarioId),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Conteudo extends StatelessWidget {
  const _Conteudo({required this.conciliacao, required this.aoBaixar});

  final ConciliacaoInventario conciliacao;
  final VoidCallback aoBaixar;

  @override
  Widget build(BuildContext context) {
    final c = conciliacao;
    final numeros = tresNumeros(c);
    final salasSem = c.salasSemInventario.toList();
    final alertas = <String, List<AlertaSaida>>{};
    for (final a in c.alertas) {
      // A lista de salas sem inventário já vem à parte.
      if (a.tipo == 'sala_sem_inventario') continue;
      alertas.putIfAbsent(a.tipo, () => []).add(a);
    }
    final outros = <String>[
      if ((c.resumo['sala_divergente'] ?? 0) > 0)
        '${c.resumo['sala_divergente']} achados em outra sala',
      if ((c.resumo['achado_sem_plaqueta'] ?? 0) > 0)
        '${c.resumo['achado_sem_plaqueta']} achados sem plaqueta',
      if ((c.resumo['bem_de_terceiro'] ?? 0) > 0)
        '${c.resumo['bem_de_terceiro']} bens de terceiros',
      if ((c.resumo['nao_patrimoniado'] ?? 0) > 0)
        '${c.resumo['nao_patrimoniado']} não patrimoniados',
      if ((c.resumo['baixado_encontrado'] ?? 0) > 0)
        '${c.resumo['baixado_encontrado']} baixados achados',
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Row(
          children: [
            _Numero(numeros.achados, 'Na base e achados', corVerificada),
            const SizedBox(width: 8),
            _Numero(numeros.naoAchados, 'Na base, não achados', corAtencao),
            const SizedBox(width: 8),
            _Numero(numeros.foraDaBase, 'Achados fora da base', corAndamento),
          ],
        ),
        if (outros.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              outros.join(' · '),
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ),
        const SizedBox(height: 12),
        if (salasSem.isEmpty)
          const Faixa(
            texto: 'Todas as salas da planilha já têm bens registrados.',
            icone: Icons.check_circle_outline,
            cor: corVerificada,
            fundo: Color(0xFFE8F3EA),
          )
        else
          Faixa(
            texto: salasSem.length == 1
                ? '1 sala da planilha ainda não tem nenhum bem registrado.'
                : '${salasSem.length} salas da planilha ainda não têm nenhum '
                      'bem registrado.',
            icone: Icons.warning_amber_rounded,
            cor: corAndamento,
            fundo: const Color(0xFFFFF4E0),
          ),
        if (salasSem.isNotEmpty)
          _Secao<String>(
            titulo: 'Salas sem inventário',
            itens: salasSem,
            construir: (s) => ListTile(
              dense: true,
              leading: const Icon(
                Icons.meeting_room_outlined,
                color: corAndamento,
              ),
              title: Text(s),
            ),
          ),
        for (final tipo in [
          ..._tiposDeAlerta.keys.where(alertas.containsKey),
          ...alertas.keys.where((t) => !_tiposDeAlerta.containsKey(t)),
        ])
          _Secao<AlertaSaida>(
            titulo: _tiposDeAlerta[tipo] ?? rotuloCategoria(tipo),
            itens: alertas[tipo]!,
            construir: (a) => ListTile(
              dense: true,
              leading: const Icon(Icons.sell_outlined, color: corAtencao),
              title: Text(a.mensagem),
              subtitle: a.codigo == null && a.sala == null
                  ? null
                  : Text(
                      [
                        if (a.codigo != null) 'Plaqueta ${a.codigo}',
                        if (a.sala != null) 'Sala ${a.sala}',
                      ].join(' · '),
                    ),
            ),
          ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.table_view_outlined, color: corMarca),
            title: const Text('Lista de cada bem'),
            subtitle: const Text(
              'Os não achados e os achados fora da base, bem por bem, estão '
              'no Excel.',
            ),
            trailing: const Icon(Icons.file_download_outlined),
            onTap: aoBaixar,
          ),
        ),
      ],
    );
  }
}

class _Numero extends StatelessWidget {
  const _Numero(this.valor, this.rotulo, this.cor);

  final int valor;
  final String rotulo;
  final Color cor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$valor',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: cor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                rotulo,
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Uma seção com os primeiros 20 itens e "ver todos".
class _Secao<T> extends StatefulWidget {
  const _Secao({
    required this.titulo,
    required this.itens,
    required this.construir,
  });

  final String titulo;
  final List<T> itens;
  final Widget Function(T item) construir;

  @override
  State<_Secao<T>> createState() => _SecaoState<T>();
}

class _SecaoState<T> extends State<_Secao<T>> {
  static const _primeiros = 20;
  bool _todos = false;

  @override
  Widget build(BuildContext context) {
    final itens = widget.itens;
    final cabe = itens.length <= _primeiros;
    final visiveis = _todos || cabe ? itens : itens.take(_primeiros);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TituloSecao(
          widget.titulo,
          direita: cabe
              ? Text('${itens.length}')
              : TextButton(
                  onPressed: () => setState(() => _todos = !_todos),
                  child: Text(_todos ? 'ver menos' : 'ver ${itens.length}'),
                ),
        ),
        Card(
          child: Column(
            children: [for (final i in visiveis) widget.construir(i)],
          ),
        ),
      ],
    );
  }
}
