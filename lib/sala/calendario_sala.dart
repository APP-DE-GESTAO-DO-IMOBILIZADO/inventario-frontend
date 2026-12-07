import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../auth/sessao.dart';
import '../gestao/dados_gestao.dart';
import '../app/tema.dart';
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
  'Janeiro',
  'Fevereiro',
  'Março',
  'Abril',
  'Maio',
  'Junho',
  'Julho',
  'Agosto',
  'Setembro',
  'Outubro',
  'Novembro',
  'Dezembro',
];

const _diasSemana = [
  'Segunda',
  'Terça',
  'Quarta',
  'Quinta',
  'Sexta',
  'Sábado',
  'Domingo',
];

String _dois(int n) => n.toString().padLeft(2, '0');

/// Calendário da sala: verde = dia em que alguém mexeu nela; vermelho = dia
/// sem nenhuma verificação (só em sala de uso diário). Todos veem e tocam no
/// dia verde para ver quem mexeu; admin e gestor abrem o registro.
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

  /// Dia escolhido no mês aberto (null = o último dia com atividade).
  int? _dia;

  void _mudarMes(int passo) => setState(() {
    _mes = DateTime(_mes.year, _mes.month + passo);
    _dia = null;
  });

  void _verLog(DateTime dia, [String? usuarioId, String? usuarioNome]) {
    final iso = '${dia.year}-${_dois(dia.month)}-${_dois(dia.day)}';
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
    // Primeira coluna = segunda-feira.
    final vazios = DateTime(_mes.year, _mes.month).weekday - 1;
    final escolhido = (_dia != null && porDia.containsKey(_dia))
        ? _dia
        : (porDia.keys.isEmpty
              ? null
              : porDia.keys.reduce((a, b) => a > b ? a : b));

    // Cor de cada dia, calculada antes de montar a grade (a legenda conta).
    final cores = <int, Color?>{
      for (var d = 1; d <= diasNoMes; d++)
        d: porDia[d] != null
            ? corVerificada
            : (diario &&
                      inicio != null &&
                      !DateTime(_mes.year, _mes.month, d).isBefore(inicio) &&
                      DateTime(_mes.year, _mes.month, d).isBefore(hoje)
                  ? corAtencao
                  : null),
    };
    final vermelhos = cores.values.where((c) => c == corAtencao).length;
    final celulas = <Widget>[
      for (final letra in const ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'])
        Center(
          child: Text(
            letra,
            style: tema.textTheme.labelSmall?.copyWith(
              color: const Color(0xFF66717D),
            ),
          ),
        ),
      for (var i = 0; i < vazios; i++) const SizedBox.shrink(),
      for (var d = 1; d <= diasNoMes; d++)
        Builder(
          builder: (context) {
            final dia = DateTime(_mes.year, _mes.month, d);
            final ativo = porDia[d];
            final cor = cores[d];
            final eHoje = dia == hoje;
            final marcado = d == escolhido;
            return InkWell(
              customBorder: const CircleBorder(),
              onTap: ativo != null ? () => setState(() => _dia = d) : null,
              child: Center(
                child: Container(
                  width: 34,
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: cor,
                    border: eHoje || marcado
                        ? Border.all(
                            color: marcado ? const Color(0xFF1B232C) : corMarca,
                            width: 2,
                          )
                        : null,
                  ),
                  child: Text(
                    '$d',
                    style: tema.textTheme.bodySmall?.copyWith(
                      color: cor == null ? null : Colors.white,
                      fontWeight: eHoje || marcado ? FontWeight.bold : null,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
    ];

    final diaEscolhido = escolhido == null
        ? null
        : DateTime(_mes.year, _mes.month, escolhido);
    final atividadeDia = escolhido == null ? null : porDia[escolhido];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 4, 8, 14),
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
                        '${_meses[_mes.month - 1]} de ${_mes.year}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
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
                          cor: corVerificada,
                          texto: porDia.length == 1
                              ? '1 dia verificado'
                              : '${porDia.length} dias verificados',
                        ),
                        if (diario)
                          _Legenda(
                            cor: corAtencao,
                            texto: vermelhos == 1
                                ? '1 dia sem verificação'
                                : '$vermelhos dias sem verificação',
                          ),
                      ],
                    ),
                  ),
                  if (!diario)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
                      child: Text(
                        'Sala de uso eventual: dia sem verificação não conta '
                        'como falta.',
                        style: tema.textTheme.bodySmall,
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
        if (diaEscolhido != null && atividadeDia != null) ...[
          TituloSecao(
            '${_diasSemana[diaEscolhido.weekday - 1]}, '
            '${_dois(diaEscolhido.day)}/${_dois(diaEscolhido.month)}',
            direita: gestao
                ? TextButton(
                    style: TextButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: () => _verLog(diaEscolhido),
                    child: const Text('Ver tudo do dia'),
                  )
                : null,
          ),
          Card(
            child: Column(
              children: [
                if (atividadeDia.usuarios.isEmpty)
                  ListTile(
                    title: Text(
                      '${atividadeDia.registros} alteração(ões) na sala',
                    ),
                  ),
                for (final (i, u) in atividadeDia.usuarios.indexed) ...[
                  if (i > 0) const Divider(height: 1, indent: 64),
                  ListTile(
                    leading: _Iniciais(u.usuarioNome),
                    title: Text(u.usuarioNome ?? 'Sem usuário'),
                    subtitle: Text(
                      u.registros == 1
                          ? '1 alteração'
                          : '${u.registros} alterações',
                    ),
                    trailing: gestao && u.usuarioId != null
                        ? TextButton(
                            onPressed: () => _verLog(
                              diaEscolhido,
                              u.usuarioId,
                              u.usuarioNome,
                            ),
                            child: const Text('Registro'),
                          )
                        : null,
                  ),
                ],
              ],
            ),
          ),
        ] else if (dados != null)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Nenhuma verificação neste mês.',
              textAlign: TextAlign.center,
              style: tema.textTheme.bodySmall,
            ),
          ),
      ],
    );
  }
}

/// Bolinha com as iniciais da pessoa.
class _Iniciais extends StatelessWidget {
  const _Iniciais(this.nome);

  final String? nome;

  @override
  Widget build(BuildContext context) {
    final partes = (nome ?? '?')
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    final iniciais = partes.isEmpty
        ? '?'
        : (partes.first[0] + (partes.length > 1 ? partes.last[0] : ''))
              .toUpperCase();
    return CircleAvatar(
      radius: 18,
      backgroundColor: const Color(0xFFD6E4F2),
      child: Text(
        iniciais,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: corMarca,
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
