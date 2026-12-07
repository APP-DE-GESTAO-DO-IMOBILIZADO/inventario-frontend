import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../auth/sessao.dart';
import '../gestao/dados_gestao.dart';
import '../inventarios/dados.dart';

typedef _MesDaSala = ({ChaveSala chave, int ano, int mes});

final _atividadeProvider = FutureProvider.autoDispose
    .family<AtividadeSala, _MesDaSala>((ref, m) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getCampoApi()
          .atividadeDaSalaV1InventariosInventarioIdSalasSalaIdAtividadeGet(
            inventarioId: m.chave.inventarioId,
            salaId: m.chave.salaId,
            mes: '${m.ano}-${m.mes.toString().padLeft(2, '0')}',
            fusoMin: DateTime.now().timeZoneOffset.inMinutes,
          );
      return r.data!;
    });

const _meses = [
  'janeiro',
  'fevereiro',
  'março',
  'abril',
  'maio',
  'junho',
  'julho',
  'agosto',
  'setembro',
  'outubro',
  'novembro',
  'dezembro',
];

String _dois(int n) => n.toString().padLeft(2, '0');

/// Calendário da sala: verde = dia em que alguém mexeu nela; vermelho = dia
/// sem nenhuma verificação (só em sala de uso diário). Todos veem; admin e
/// gestor tocam no dia verde para ver quem mexeu e abrir o registro.
class CalendarioSala extends ConsumerStatefulWidget {
  const CalendarioSala({
    super.key,
    required this.chave,
    required this.nomeSala,
  });

  final ChaveSala chave;
  final String nomeSala;

  @override
  ConsumerState<CalendarioSala> createState() => _CalendarioSalaState();
}

class _CalendarioSalaState extends ConsumerState<CalendarioSala> {
  late DateTime _mes = DateTime(DateTime.now().year, DateTime.now().month);

  void _mudarMes(int passo) =>
      setState(() => _mes = DateTime(_mes.year, _mes.month + passo));

  void _abrirDia(DateTime dia, AtividadeDia atividade) {
    final data = '${_dois(dia.day)}/${_dois(dia.month)}/${dia.year}';
    final iso = '${dia.year}-${_dois(dia.month)}-${_dois(dia.day)}';
    void verLog([String? usuarioId, String? usuarioNome]) {
      Navigator.pop(context);
      context.push(
        Uri(
          path: '/registros',
          queryParameters: {
            'sala': widget.chave.salaId,
            'salaNome': widget.nomeSala,
            'dia': iso,
            'usuario': ?usuarioId,
            'usuarioNome': ?usuarioNome,
          },
        ).toString(),
      );
    }

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ListTile(
              title: Text(
                'Verificada em $data',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              subtitle: Text('${atividade.registros} alteração(ões) na sala'),
            ),
            const Divider(height: 1),
            for (final u in atividade.usuarios)
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: Text(u.usuarioNome ?? 'Sem usuário'),
                subtitle: Text('${u.registros} alteração(ões)'),
                trailing: TextButton(
                  onPressed: u.usuarioId == null
                      ? null
                      : () => verLog(u.usuarioId, u.usuarioNome),
                  child: const Text('Ver log'),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: OutlinedButton.icon(
                onPressed: verLog,
                icon: const Icon(Icons.history),
                label: const Text('Ver tudo deste dia'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final gestao = fazGestao(ref.watch(sessaoProvider).usuario?.perfil);
    final atividade = ref.watch(
      _atividadeProvider((
        chave: widget.chave,
        ano: _mes.year,
        mes: _mes.month,
      )),
    );
    final hoje = DateUtils.dateOnly(DateTime.now());
    final esteMes = _mes.year == hoje.year && _mes.month == hoje.month;
    final dados = atividade.value;
    final diario = dados?.uso != AtividadeSalaUsoEnum.eventual;
    final inicio = dados?.inicio.toDateTime();
    final porDia = {
      for (final d in dados?.dias ?? const <AtividadeDia>[]) d.dia.day: d,
    };
    final diasNoMes = DateUtils.getDaysInMonth(_mes.year, _mes.month);
    // Primeira coluna = domingo.
    final vazios = DateTime(_mes.year, _mes.month).weekday % 7;

    // Cor de cada dia, calculada antes de montar a grade (a legenda conta).
    final cores = <int, Color?>{
      for (var d = 1; d <= diasNoMes; d++)
        d: porDia[d] != null
            ? Colors.green.shade600
            : (diario &&
                      inicio != null &&
                      !DateTime(_mes.year, _mes.month, d).isBefore(inicio) &&
                      DateTime(_mes.year, _mes.month, d).isBefore(hoje)
                  ? tema.colorScheme.error
                  : null),
    };
    final vermelhos = cores.values
        .where((c) => c == tema.colorScheme.error)
        .length;
    final celulas = <Widget>[
      for (final letra in const ['D', 'S', 'T', 'Q', 'Q', 'S', 'S'])
        Center(child: Text(letra, style: tema.textTheme.labelSmall)),
      for (var i = 0; i < vazios; i++) const SizedBox.shrink(),
      for (var d = 1; d <= diasNoMes; d++)
        Builder(
          builder: (context) {
            final dia = DateTime(_mes.year, _mes.month, d);
            final ativo = porDia[d];
            final cor = cores[d];
            final eHoje = dia == hoje;
            return InkWell(
              customBorder: const CircleBorder(),
              onTap: gestao && ativo != null
                  ? () => _abrirDia(dia, ativo)
                  : null,
              child: Center(
                child: Container(
                  width: 34,
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: cor,
                    border: eHoje
                        ? Border.all(color: tema.colorScheme.primary, width: 2)
                        : null,
                  ),
                  child: Text(
                    '$d',
                    style: tema.textTheme.bodySmall?.copyWith(
                      color: cor == null ? null : Colors.white,
                      fontWeight: eHoje ? FontWeight.bold : null,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                IconButton(
                  tooltip: 'Mês anterior',
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () => _mudarMes(-1),
                ),
                Expanded(
                  child: Text(
                    'Verificações · ${_meses[_mes.month - 1]} de ${_mes.year}',
                    textAlign: TextAlign.center,
                    style: tema.textTheme.titleSmall,
                  ),
                ),
                IconButton(
                  tooltip: 'Próximo mês',
                  icon: const Icon(Icons.chevron_right),
                  onPressed: esteMes ? null : () => _mudarMes(1),
                ),
              ],
            ),
            if (atividade.isLoading && dados == null)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (atividade.hasError && dados == null)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Não foi possível carregar o calendário.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: tema.colorScheme.error),
                ),
              )
            else ...[
              GridView.count(
                crossAxisCount: 7,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.15,
                children: celulas,
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Wrap(
                  spacing: 16,
                  runSpacing: 4,
                  children: [
                    _Legenda(
                      cor: Colors.green.shade600,
                      texto: '${porDia.length} dia(s) verificado(s)',
                    ),
                    if (diario)
                      _Legenda(
                        cor: tema.colorScheme.error,
                        texto: '$vermelhos dia(s) sem verificação',
                      ),
                  ],
                ),
              ),
              if (!diario)
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
                  child: Text(
                    'Sala de uso eventual: dia sem verificação não conta como '
                    'falta.',
                    style: tema.textTheme.bodySmall,
                  ),
                ),
              if (gestao && porDia.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
                  child: Text(
                    'Toque num dia verde para ver quem mexeu.',
                    style: tema.textTheme.bodySmall,
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Legenda extends StatelessWidget {
  const _Legenda({required this.cor, required this.texto});

  final Color cor;
  final String texto;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: cor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(texto, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
