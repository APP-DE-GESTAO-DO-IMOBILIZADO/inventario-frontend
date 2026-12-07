import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../app/tema.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';
import 'dados_gestao.dart';

/// Filtros dos registros. null = sem filtro.
typedef FiltroLogs = ({
  String? empresaId,
  String? salaId,
  String? usuarioId,
  String? acao,

  /// Dia (no fuso do aparelho): mostra só o que aconteceu nele.
  DateTime? dia,
});

DateTime? _desde(FiltroLogs f) => f.dia?.toUtc();

DateTime? _ate(FiltroLogs f) => f.dia == null
    ? null
    : DateTime(f.dia!.year, f.dia!.month, f.dia!.day + 1).toUtc();

final _logsProvider = FutureProvider.autoDispose
    .family<List<RegistroAuditoriaSaida>, FiltroLogs>((ref, f) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getAuditoriaApi()
          .consultarV1AuditoriaGet(
            empresaId: f.empresaId,
            salaId: f.salaId,
            usuarioId: f.usuarioId,
            acao: f.acao,
            desde: _desde(f),
            ate: _ate(f),
          );
      return r.data!.toList();
    });

final _rankingProvider = FutureProvider.autoDispose
    .family<List<AtividadeUsuario>, FiltroLogs>((ref, f) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getAuditoriaApi()
          .quemMaisMudouV1AuditoriaUsuariosGet(
            empresaId: f.empresaId,
            salaId: f.salaId,
            acao: f.acao,
            desde: _desde(f),
            ate: _ate(f),
          );
      return r.data!.toList();
    });

/// Nome de cada ação gravada pelo backend, como aparece na tela.
const _acoes = <String, String>{
  'login': 'Entrou no sistema',
  'login_falhou': 'Errou a senha',
  'login_bloqueado': 'Tentou entrar bloqueado',
  'login_senha_provisoria_vencida': 'Senha provisória vencida',
  'usuario_bloqueado': 'Usuário bloqueado',
  'senha_trocada': 'Trocou a senha',
  'troca_senha_falhou': 'Troca de senha falhou',
  'renovacao_reutilizada': 'Sessão reutilizada (suspeito)',
  'usuario_criado': 'Criou usuário',
  'usuario_alterado': 'Alterou usuário',
  'senha_provisoria': 'Gerou senha provisória',
  'empresa_criada': 'Criou empresa',
  'empresa_alterada': 'Alterou empresa',
  'unidade_criada': 'Criou unidade',
  'sala_criada': 'Criou sala',
  'sala_alterada': 'Alterou sala',
  'inventario_criado': 'Criou inventário',
  'base_importada': 'Importou a base do cliente',
  'foto_enviada': 'Enviou foto',
  'foto_baixada': 'Baixou foto',
  'analise_solicitada': 'Pediu contagem por IA',
  'contagem_registrada': 'Registrou contagem',
  'contagem_ajustada': 'Ajustou contagem',
  'leituras_recebidas': 'Enviou leituras',
  'leitura_cancelada': 'Cancelou leitura',
  'leitura_movida': 'Moveu leitura de sala',
  'pendencia_justificada': 'Justificou pendência',
  'sala_fechada': 'Fechou sala',
  'sala_reaberta': 'Reabriu sala',
  'unidade_fechada': 'Fechou unidade',
  'inventario_concluido': 'Concluiu inventário',
  'relatorio_baixado': 'Baixou relatório',
  'exportacao_baixada': 'Baixou a exportação',
};

String _nomeAcao(String acao) => _acoes[acao] ?? acao.replaceAll('_', ' ');

String _dois(int n) => n.toString().padLeft(2, '0');

/// Ícone e cor de cada tipo de ação, para bater o olho na lista.
(IconData, Color) _iconeAcao(String acao) {
  if (const {
    'login_falhou',
    'login_bloqueado',
    'usuario_bloqueado',
    'troca_senha_falhou',
    'renovacao_reutilizada',
    'login_senha_provisoria_vencida',
  }.contains(acao)) {
    return (Icons.warning_amber_rounded, corAtencao);
  }
  final icone = switch (acao) {
    'sala_fechada' || 'unidade_fechada' => Icons.lock_outline,
    'sala_reaberta' => Icons.lock_open,
    'inventario_concluido' => Icons.flag_outlined,
    'analise_solicitada' => Icons.auto_awesome_outlined,
    'foto_enviada' || 'foto_baixada' => Icons.photo_outlined,
    'login' => Icons.login,
    'senha_trocada' || 'senha_provisoria' => Icons.key_outlined,
    'usuario_criado' || 'usuario_alterado' => Icons.person_outline,
    'leituras_recebidas' || 'leitura_cancelada' => Icons.qr_code_2,
    'leitura_movida' => Icons.swap_horiz,
    'pendencia_justificada' => Icons.fact_check_outlined,
    'contagem_registrada' || 'contagem_ajustada' => Icons.exposure_outlined,
    'relatorio_baixado' || 'exportacao_baixada' => Icons.file_download_outlined,
    'base_importada' => Icons.upload_file_outlined,
    'empresa_criada' ||
    'empresa_alterada' ||
    'unidade_criada' => Icons.apartment,
    'sala_criada' || 'sala_alterada' => Icons.meeting_room_outlined,
    'inventario_criado' => Icons.inventory_2_outlined,
    _ => Icons.edit_outlined,
  };
  return (icone, corMarca);
}

/// Hora do registro; com o dia na frente quando não é de hoje.
String _hora(DateTime quando) {
  final d = quando.toLocal();
  final hora = '${_dois(d.hour)}:${_dois(d.minute)}';
  return DateUtils.isSameDay(d, DateTime.now())
      ? hora
      : '${_dois(d.day)}/${_dois(d.month)}\n$hora';
}

String _dataHora(DateTime quando) {
  final d = quando.toLocal();
  return '${_dois(d.day)}/${_dois(d.month)}/${d.year} '
      '${_dois(d.hour)}:${_dois(d.minute)}';
}

/// Registros do sistema (trilha de auditoria): as últimas ações e quem mais
/// mudou, com filtro por empresa, sala, usuário, ação e dia. O admin abre pelo
/// menu; admin e gestor também pelo calendário da sala, já com os filtros.
class TelaLogs extends ConsumerStatefulWidget {
  const TelaLogs({super.key, this.inicial, this.salaNome, this.usuarioNome});

  final FiltroLogs? inicial;

  /// Nomes para os filtros que chegam prontos (a sala pode ser de uma empresa
  /// que não está escolhida no filtro).
  final String? salaNome;
  final String? usuarioNome;

  @override
  ConsumerState<TelaLogs> createState() => _TelaLogsState();
}

class _TelaLogsState extends ConsumerState<TelaLogs> {
  late FiltroLogs _filtro =
      widget.inicial ??
      (empresaId: null, salaId: null, usuarioId: null, acao: null, dia: null);
  bool _ranking = false;

  /// Lista de opções numa folha. Devolve '' para "todos" e null se fechou.
  Future<String?> _escolher(
    String titulo,
    String todos,
    Map<String, String> opcoes,
    String? atual,
  ) {
    return showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.7,
          ),
          child: ListView(
            shrinkWrap: true,
            children: [
              ListTile(
                title: Text(
                  titulo,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              ListTile(
                title: Text(todos),
                trailing: atual == null ? const Icon(Icons.check) : null,
                onTap: () => Navigator.pop(context, ''),
              ),
              for (final o in opcoes.entries)
                ListTile(
                  title: Text(o.value),
                  trailing: atual == o.key ? const Icon(Icons.check) : null,
                  onTap: () => Navigator.pop(context, o.key),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _filtrarEmpresa(List<EmpresaSaida> empresas) async {
    final r = await _escolher('Empresa', 'Todas as empresas', {
      for (final e in empresas) e.id: e.nome,
    }, _filtro.empresaId);
    if (r == null) return;
    setState(() {
      // A sala é da empresa: trocar a empresa limpa a sala.
      _filtro = (
        empresaId: r.isEmpty ? null : r,
        salaId: null,
        usuarioId: _filtro.usuarioId,
        acao: _filtro.acao,
        dia: _filtro.dia,
      );
    });
  }

  Future<void> _filtrarSala(List<SalaSaida> salas) async {
    final r = await _escolher('Sala', 'Todas as salas', {
      for (final s in salas) s.id: '${s.codigo} · ${s.nome}',
    }, _filtro.salaId);
    if (r == null) return;
    setState(() {
      _filtro = (
        empresaId: _filtro.empresaId,
        salaId: r.isEmpty ? null : r,
        usuarioId: _filtro.usuarioId,
        acao: _filtro.acao,
        dia: _filtro.dia,
      );
    });
  }

  Future<void> _filtrarUsuario(List<UsuarioSaida> usuarios) async {
    final r = await _escolher('Pessoa', 'Todas as pessoas', {
      for (final u in usuarios) u.id: u.nome,
    }, _filtro.usuarioId);
    if (r == null) return;
    setState(() {
      _filtro = (
        empresaId: _filtro.empresaId,
        salaId: _filtro.salaId,
        usuarioId: r.isEmpty ? null : r,
        acao: _filtro.acao,
        dia: _filtro.dia,
      );
    });
  }

  Future<void> _filtrarDia() async {
    final hoje = DateTime.now();
    final escolhido = await showDatePicker(
      context: context,
      initialDate: _filtro.dia ?? hoje,
      firstDate: DateTime(2024),
      lastDate: hoje,
      helpText: 'Mostrar só este dia',
    );
    if (escolhido == null) return;
    _mudarDia(DateUtils.dateOnly(escolhido));
  }

  void _mudarDia(DateTime? dia) => setState(() {
    _filtro = (
      empresaId: _filtro.empresaId,
      salaId: _filtro.salaId,
      usuarioId: _filtro.usuarioId,
      acao: _filtro.acao,
      dia: dia,
    );
  });

  Future<void> _filtrarAcao() async {
    final r = await _escolher('Ação', 'Todas as ações', _acoes, _filtro.acao);
    if (r == null) return;
    setState(() {
      _filtro = (
        empresaId: _filtro.empresaId,
        salaId: _filtro.salaId,
        usuarioId: _filtro.usuarioId,
        acao: r.isEmpty ? null : r,
        dia: _filtro.dia,
      );
    });
  }

  void _detalhes(RegistroAuditoriaSaida r) {
    final detalhes = r.detalhes?.value;
    final linhas = <(String, String)>[
      ('Quando', _dataHora(r.quando)),
      ('Quem', r.usuarioNome ?? 'Sem usuário'),
      if (r.empresaNome != null) ('Empresa', r.empresaNome!),
      if (r.salaNome != null) ('Sala', r.salaNome!),
      if (r.ip != null) ('IP', r.ip!),
      if (detalhes is Map)
        for (final e in detalhes.entries)
          if (e.key != 'sala_id' && e.value != null)
            ('${e.key}'.replaceAll('_', ' '), '${e.value}'),
    ];
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(_nomeAcao(r.acao)),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final (rotulo, valor) in linhas)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '$rotulo: ',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        TextSpan(text: valor),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  Widget _chip(
    String rotulo,
    IconData icone,
    String? valor,
    VoidCallback? aoTocar,
  ) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: FilterChip(
        avatar: Icon(icone, size: 18),
        label: Text(valor ?? rotulo),
        selected: valor != null,
        onSelected: aoTocar == null ? null : (_) => aoTocar(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final empresas = ref.watch(empresasProvider).value ?? const [];
    final usuarios = ref.watch(usuariosProvider).value ?? const [];
    final salas = _filtro.empresaId == null
        ? const <SalaSaida>[]
        : ref.watch(salasDaEmpresaProvider(_filtro.empresaId!)).value ??
              const <SalaSaida>[];
    String? nomeDe<T>(
      Iterable<T> lista,
      bool Function(T) e,
      String Function(T) n,
    ) {
      for (final x in lista) {
        if (e(x)) return n(x);
      }
      return null;
    }

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Registros'),
            Text(
              'Quem fez o quê',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
            child: Row(
              children: [
                _chip(
                  'Empresa',
                  Icons.apartment,
                  nomeDe(
                    empresas,
                    (e) => e.id == _filtro.empresaId,
                    (e) => e.nome,
                  ),
                  () => _filtrarEmpresa(empresas),
                ),
                _chip(
                  'Sala',
                  Icons.meeting_room_outlined,
                  nomeDe(
                        salas,
                        (s) => s.id == _filtro.salaId,
                        (s) => '${s.codigo} · ${s.nome}',
                      ) ??
                      (_filtro.salaId == widget.inicial?.salaId &&
                              _filtro.salaId != null
                          ? widget.salaNome ?? 'Sala'
                          : null),
                  // A sala só pode ser escolhida depois da empresa; a que veio
                  // pronta do calendário sai com um toque.
                  _filtro.empresaId == null
                      ? (_filtro.salaId == null
                            ? null
                            : () => setState(() {
                                _filtro = (
                                  empresaId: null,
                                  salaId: null,
                                  usuarioId: _filtro.usuarioId,
                                  acao: _filtro.acao,
                                  dia: _filtro.dia,
                                );
                              }))
                      : () => _filtrarSala(salas),
                ),
                if (!_ranking)
                  _chip(
                    'Pessoa',
                    Icons.person_outline,
                    nomeDe(
                          usuarios,
                          (u) => u.id == _filtro.usuarioId,
                          (u) => u.nome,
                        ) ??
                        (_filtro.usuarioId != null &&
                                _filtro.usuarioId == widget.inicial?.usuarioId
                            ? widget.usuarioNome ?? 'Pessoa'
                            : null),
                    () => _filtrarUsuario(usuarios),
                  ),
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: InputChip(
                    avatar: const Icon(Icons.calendar_today_outlined, size: 18),
                    label: Text(
                      _filtro.dia == null
                          ? 'Dia'
                          : DateUtils.isSameDay(_filtro.dia, DateTime.now())
                          ? 'Hoje'
                          : '${_dois(_filtro.dia!.day)}/'
                                '${_dois(_filtro.dia!.month)}/${_filtro.dia!.year}',
                    ),
                    selected: _filtro.dia != null,
                    onPressed: _filtrarDia,
                    onDeleted: _filtro.dia == null
                        ? null
                        : () => _mudarDia(null),
                  ),
                ),
                _chip(
                  'Ação',
                  Icons.bolt_outlined,
                  _filtro.acao == null ? null : _nomeAcao(_filtro.acao!),
                  _filtrarAcao,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Últimos')),
                ButtonSegment(value: true, label: Text('Quem mais mudou')),
              ],
              selected: {_ranking},
              onSelectionChanged: (s) => setState(() => _ranking = s.single),
            ),
          ),
          Expanded(child: _ranking ? _listaRanking() : _listaRegistros()),
        ],
      ),
    );
  }

  Widget _listaRegistros() {
    final registros = ref.watch(_logsProvider(_filtro));
    return RefreshIndicator(
      onRefresh: () => ref.refresh(_logsProvider(_filtro).future),
      child: ConteudoAssincrono(
        valor: registros,
        aoRepetir: () => ref.invalidate(_logsProvider(_filtro)),
        construir: (lista) {
          if (lista.isEmpty) {
            return const ListaVazia('Nenhum registro com estes filtros.');
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Card(
                child: Column(
                  children: [
                    for (final (i, r) in lista.indexed) ...[
                      if (i > 0) const Divider(height: 1, indent: 56),
                      _linhaRegistro(r),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _linhaRegistro(RegistroAuditoriaSaida r) {
    final (icone, cor) = _iconeAcao(r.acao);
    final detalhes = r.detalhes?.value;
    final email = detalhes is Map ? detalhes['email'] : null;
    return ListTile(
      leading: Icon(icone, color: cor),
      title: Text(
        _nomeAcao(r.acao),
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        [
          r.usuarioNome ?? (email is String ? email : 'Sem usuário'),
          r.salaNome ?? r.empresaNome,
        ].nonNulls.join(' · '),
      ),
      trailing: Text(
        _hora(r.quando),
        textAlign: TextAlign.end,
        style: Theme.of(context).textTheme.labelSmall,
      ),
      onTap: () => _detalhes(r),
    );
  }

  Widget _listaRanking() {
    final ranking = ref.watch(_rankingProvider(_filtro));
    return RefreshIndicator(
      onRefresh: () => ref.refresh(_rankingProvider(_filtro).future),
      child: ConteudoAssincrono(
        valor: ranking,
        aoRepetir: () => ref.invalidate(_rankingProvider(_filtro)),
        construir: (lista) {
          if (lista.isEmpty) {
            return const ListaVazia('Nenhuma alteração com estes filtros.');
          }
          final maior = lista.first.registros;
          return ListView.builder(
            itemCount: lista.length,
            itemBuilder: (context, i) {
              final a = lista[i];
              return ListTile(
                leading: CircleAvatar(child: Text('${i + 1}')),
                title: Text(a.usuarioNome ?? 'Sem usuário'),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: LinearProgressIndicator(
                    value: a.registros / maior,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                trailing: Text(
                  '${a.registros}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                // Tocar mostra os registros dessa pessoa.
                onTap: a.usuarioId == null
                    ? null
                    : () => setState(() {
                        _ranking = false;
                        _filtro = (
                          empresaId: _filtro.empresaId,
                          salaId: _filtro.salaId,
                          usuarioId: a.usuarioId,
                          acao: _filtro.acao,
                          dia: _filtro.dia,
                        );
                      }),
              );
            },
          );
        },
      ),
    );
  }
}
