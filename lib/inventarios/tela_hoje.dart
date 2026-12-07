import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../app/rotas.dart';
import '../app/tema.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../gestao/dados_gestao.dart';
import '../gestao/tela_faltas.dart';
import 'dados.dart';
import 'tela_salas.dart';

/// Aba "Hoje": a primeira tela depois do login. Cada cargo vê o que é dele:
/// o inventariante, as salas que faltam e a próxima; o gestor, o que precisa
/// dele; o fiscal, um painel só de consulta; o administrador, a visão geral.
///
/// Hoje tudo sai da lista de salas do inventário e das pendências. Quando o
/// backend tiver "salas de hoje" (uso diário, verificada em), a lista passa a
/// considerar o dia.
class TelaHoje extends ConsumerStatefulWidget {
  const TelaHoje({super.key});

  @override
  ConsumerState<TelaHoje> createState() => _TelaHojeState();
}

class _TelaHojeState extends ConsumerState<TelaHoje> {
  String? _empresaId;

  @override
  Widget build(BuildContext context) {
    final usuario = ref.watch(sessaoProvider).usuario;
    if (usuario?.perfil == Perfil.admin) return const _HojeAdmin();
    final empresas = ref.watch(empresasProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Hoje')),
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
            children: [
              if (lista.length > 1)
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
                  child: Row(
                    children: [
                      for (final e in lista)
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            label: Text(e.nome),
                            selected: e.id == escolhida.id,
                            onSelected: (_) =>
                                setState(() => _empresaId = e.id),
                          ),
                        ),
                    ],
                  ),
                ),
              Expanded(
                child: _HojeDaEmpresa(
                  key: ValueKey(escolhida.id),
                  empresa: escolhida,
                  usuario: usuario,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

String _saudacao(String? nome) {
  final hora = DateTime.now().hour;
  final parte = hora < 12
      ? 'Bom dia'
      : hora < 18
      ? 'Boa tarde'
      : 'Boa noite';
  final primeiro = (nome ?? '').trim().split(RegExp(r'\s+')).first;
  return primeiro.isEmpty ? parte : '$parte, $primeiro';
}

class _HojeDaEmpresa extends ConsumerWidget {
  const _HojeDaEmpresa({
    super.key,
    required this.empresa,
    required this.usuario,
  });

  final EmpresaSaida empresa;
  final UsuarioSaida? usuario;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inv = ref.watch(inventarioAtualProvider(empresa.id));
    return ConteudoAssincrono(
      valor: inv,
      aoRepetir: () => ref.invalidate(inventarioAtualProvider(empresa.id)),
      construir: (inventario) {
        if (inventario == null) {
          return const ListaVazia(
            'Esta empresa ainda não tem salas. Peça ao gestor para cadastrar.',
          );
        }
        final salas = ref.watch(salasDoInventarioProvider(inventario.id));
        return RefreshIndicator(
          onRefresh: () {
            ref.invalidate(faltasDoInventarioProvider(inventario.id));
            return ref.refresh(salasDoInventarioProvider(inventario.id).future);
          },
          child: ConteudoAssincrono(
            valor: salas,
            aoRepetir: () =>
                ref.invalidate(salasDoInventarioProvider(inventario.id)),
            construir: (lista) {
              final perfil = usuario?.perfil;
              if (fazGestao(perfil)) {
                return _HojeGestor(
                  empresa: empresa,
                  inventarioId: inventario.id,
                  salas: lista,
                  nome: usuario?.nome,
                );
              }
              if (perfil == Perfil.fiscal) {
                return _PainelFiscal(
                  empresa: empresa,
                  inventarioId: inventario.id,
                  salas: lista,
                );
              }
              return _HojeCampo(
                empresa: empresa,
                inventarioId: inventario.id,
                salas: lista,
                nome: usuario?.nome,
              );
            },
          ),
        );
      },
    );
  }
}

/// Abre a sala e, na volta, atualiza a lista.
Future<void> _abrirSala(
  BuildContext context,
  WidgetRef ref,
  String inventarioId,
  SalaPainel sala, {
  bool filmar = false,
}) async {
  final chave = (inventarioId: inventarioId, salaId: sala.id);
  // Sala ainda não iniciada: "Verificar" já abre o caminho de filmar.
  await context.push(caminhoSala(chave, filmar ? 'orientacoes' : ''));
  ref.invalidate(salasDoInventarioProvider(inventarioId));
  ref.invalidate(andamentoProvider);
}

List<SalaPainel> _pendentes(List<SalaPainel> salas) {
  final faltam = salas
      .where((s) => s.situacao != SalaPainelSituacaoEnum.fechada)
      .toList();
  // Em andamento primeiro (já começadas), depois as não iniciadas.
  faltam.sort((a, b) {
    int peso(SalaPainel s) =>
        s.situacao == SalaPainelSituacaoEnum.emAndamento ? 0 : 1;
    final p = peso(a).compareTo(peso(b));
    return p != 0 ? p : a.codigo.compareTo(b.codigo);
  });
  return faltam;
}

// ------------------------------------------------------------ inventariante

class _HojeCampo extends ConsumerWidget {
  const _HojeCampo({
    required this.empresa,
    required this.inventarioId,
    required this.salas,
    required this.nome,
  });

  final EmpresaSaida empresa;
  final String inventarioId;
  final List<SalaPainel> salas;
  final String? nome;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final faltam = _pendentes(salas);
    final feitas = salas
        .where((s) => s.situacao == SalaPainelSituacaoEnum.fechada)
        .toList();
    if (salas.isEmpty) {
      return const ListaVazia('Nenhuma sala cadastrada nesta empresa.');
    }
    if (faltam.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 24),
          Center(
            child: _Anel(
              valor: 1,
              centro: '${salas.length}/${salas.length}',
              rotulo: 'salas',
              tamanho: 130,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Tudo verificado!',
            textAlign: TextAlign.center,
            style: tema.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Todas as salas de ${empresa.nome} estão verificadas.',
            textAlign: TextAlign.center,
          ),
        ],
      );
    }
    final proxima = faltam.first;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Row(
          children: [
            _Anel(
              valor: feitas.length / salas.length,
              centro: '${feitas.length}/${salas.length}',
              rotulo: 'feitas',
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _saudacao(nome),
                    style: tema.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    faltam.length == 1
                        ? '1 sala para verificar em ${empresa.nome}'
                        : '${faltam.length} salas para verificar em '
                              '${empresa.nome}',
                  ),
                ],
              ),
            ),
          ],
        ),
        const TituloSecao('Próxima'),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: corMarca, width: 2),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  '${proxima.codigo} · ${proxima.nome}',
                  style: tema.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '${textoSituacaoSala(proxima.situacao)} · '
                  '${textoBens(proxima.leituras)}',
                  style: tema.textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                  ),
                  onPressed: () => _abrirSala(
                    context,
                    ref,
                    inventarioId,
                    proxima,
                    filmar:
                        proxima.situacao == SalaPainelSituacaoEnum.naoIniciada,
                  ),
                  icon: const Icon(Icons.videocam),
                  label: const Text('Verificar agora'),
                ),
              ],
            ),
          ),
        ),
        if (faltam.length > 1) ...[
          const TituloSecao('Depois'),
          Card(
            child: Column(
              children: [
                for (final (i, s) in faltam.skip(1).indexed) ...[
                  if (i > 0) const Divider(height: 1, indent: 56),
                  ListTile(
                    leading: SeloSituacaoSala(s.situacao),
                    title: Text('${s.codigo} · ${s.nome}'),
                    subtitle: Text(textoSituacaoSala(s.situacao)),
                    trailing: FilledButton.tonal(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 36),
                      ),
                      onPressed: () => _abrirSala(
                        context,
                        ref,
                        inventarioId,
                        s,
                        filmar:
                            s.situacao == SalaPainelSituacaoEnum.naoIniciada,
                      ),
                      child: const Text('Verificar'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
        if (feitas.isNotEmpty) ...[
          const TituloSecao('Já verificadas'),
          Card(
            child: Column(
              children: [
                for (final (i, s) in feitas.take(5).indexed) ...[
                  if (i > 0) const Divider(height: 1, indent: 56),
                  ListTile(
                    leading: SeloSituacaoSala(s.situacao),
                    title: Text('${s.codigo} · ${s.nome}'),
                    subtitle: Text(textoBens(s.leituras)),
                    onTap: () => _abrirSala(context, ref, inventarioId, s),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

// ------------------------------------------------------------ gestor

class _HojeGestor extends ConsumerWidget {
  const _HojeGestor({
    required this.empresa,
    required this.inventarioId,
    required this.salas,
    required this.nome,
  });

  final EmpresaSaida empresa;
  final String inventarioId;
  final List<SalaPainel> salas;
  final String? nome;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final faltas = ref.watch(faltasDoInventarioProvider(inventarioId));
    final comFalta = faltas.value ?? const <FaltasDaSala>[];
    final fechadas = salas
        .where((s) => s.situacao == SalaPainelSituacaoEnum.fechada)
        .length;
    final andamento = salas
        .where((s) => s.situacao == SalaPainelSituacaoEnum.emAndamento)
        .toList();
    final naoIniciadas = salas
        .where((s) => s.situacao == SalaPainelSituacaoEnum.naoIniciada)
        .toList();
    final idsComFalta = {for (final f in comFalta) f.sala.id};
    final emCampo = andamento.where((s) => !idsComFalta.contains(s.id));
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Text(
          _saudacao(nome),
          style: tema.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(empresa.nome, style: tema.textTheme.bodySmall),
        const SizedBox(height: 10),
        Row(
          children: [
            _Numero('$fechadas', 'verificadas', corVerificada),
            const SizedBox(width: 8),
            _Numero('${andamento.length}', 'em andamento', corAndamento),
            const SizedBox(width: 8),
            _Numero(
              faltas.isLoading && !faltas.hasValue ? '…' : '${comFalta.length}',
              'precisam de você',
              corAtencao,
            ),
          ],
        ),
        const TituloSecao('Precisa de você'),
        if (faltas.isLoading && !faltas.hasValue)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (comFalta.isEmpty)
          const Card(
            child: ListTile(
              leading: Icon(Icons.check_circle, color: corVerificada),
              title: Text('Nada pendente agora'),
              subtitle: Text('Nenhuma sala com pendência em aberto.'),
            ),
          )
        else
          Card(
            child: Column(
              children: [
                for (final (i, f) in comFalta.indexed) ...[
                  if (i > 0) const Divider(height: 1, indent: 56),
                  ListTile(
                    leading: const Icon(
                      Icons.warning_amber_rounded,
                      color: corAtencao,
                    ),
                    title: Text('${f.sala.codigo} · ${f.sala.nome}'),
                    subtitle: Text(
                      f.pendencias.first.mensagem,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: FilledButton.tonal(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 36),
                      ),
                      onPressed: () async {
                        await _abrirSala(context, ref, inventarioId, f.sala);
                        ref.invalidate(
                          faltasDoInventarioProvider(inventarioId),
                        );
                      },
                      child: const Text('Conferir'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        if (emCampo.isNotEmpty) ...[
          const TituloSecao('Em andamento'),
          Card(
            child: Column(
              children: [
                for (final (i, s) in emCampo.indexed) ...[
                  if (i > 0) const Divider(height: 1, indent: 56),
                  ListTile(
                    leading: SeloSituacaoSala(s.situacao),
                    title: Text('${s.codigo} · ${s.nome}'),
                    subtitle: Text(textoBens(s.leituras)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _abrirSala(context, ref, inventarioId, s),
                  ),
                ],
              ],
            ),
          ),
        ],
        if (naoIniciadas.isNotEmpty) ...[
          TituloSecao(
            'Não iniciadas · ${naoIniciadas.length}',
            direita: TextButton(
              onPressed: () => context.go('/'),
              child: const Text('Ver todas'),
            ),
          ),
          Card(
            child: Column(
              children: [
                for (final (i, s) in naoIniciadas.take(4).indexed) ...[
                  if (i > 0) const Divider(height: 1, indent: 56),
                  ListTile(
                    leading: SeloSituacaoSala(s.situacao),
                    title: Text('${s.codigo} · ${s.nome}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _abrirSala(context, ref, inventarioId, s),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

// ------------------------------------------------------------ fiscal

class _PainelFiscal extends ConsumerWidget {
  const _PainelFiscal({
    required this.empresa,
    required this.inventarioId,
    required this.salas,
  });

  final EmpresaSaida empresa;
  final String inventarioId;
  final List<SalaPainel> salas;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final fechadas = salas
        .where((s) => s.situacao == SalaPainelSituacaoEnum.fechada)
        .toList();
    final bens = salas.fold<int>(0, (t, s) => t + s.leituras);
    final pct = salas.isEmpty ? 0.0 : fechadas.length / salas.length;
    final faltam = _pendentes(salas);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        const Faixa.somenteConsulta(),
        const SizedBox(height: 12),
        Row(
          children: [
            _Anel(
              valor: pct,
              centro: '${(pct * 100).round()}%',
              rotulo: 'verificado',
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    empresa.nome,
                    style: tema.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${fechadas.length} de ${salas.length} salas · '
                    '${textoBens(bens)}',
                  ),
                ],
              ),
            ),
          ],
        ),
        if (fechadas.isNotEmpty) ...[
          const TituloSecao('Verificadas'),
          Card(
            child: Column(
              children: [
                for (final (i, s) in fechadas.indexed) ...[
                  if (i > 0) const Divider(height: 1, indent: 56),
                  ListTile(
                    leading: SeloSituacaoSala(s.situacao),
                    title: Text('${s.codigo} · ${s.nome}'),
                    subtitle: Text(textoBens(s.leituras)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _abrirSala(context, ref, inventarioId, s),
                  ),
                ],
              ],
            ),
          ),
        ],
        if (faltam.isNotEmpty) ...[
          const TituloSecao('Faltam'),
          Card(
            child: Column(
              children: [
                for (final (i, s) in faltam.indexed) ...[
                  if (i > 0) const Divider(height: 1, indent: 56),
                  ListTile(
                    leading: SeloSituacaoSala(s.situacao),
                    title: Text('${s.codigo} · ${s.nome}'),
                    subtitle: Text(textoSituacaoSala(s.situacao)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _abrirSala(context, ref, inventarioId, s),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

// ------------------------------------------------------------ admin

final _alertasProvider =
    FutureProvider.autoDispose<List<RegistroAuditoriaSaida>>((ref) async {
      final api = ref.watch(clienteApiProvider).getAuditoriaApi();
      final desde = DateTime.now().subtract(const Duration(days: 7));
      final resultado = <RegistroAuditoriaSaida>[];
      for (final acao in ['usuario_bloqueado', 'renovacao_reutilizada']) {
        final r = await api.consultarV1AuditoriaGet(
          acao: acao,
          desde: desde,
          limite: 10,
        );
        resultado.addAll(r.data!);
      }
      resultado.sort((a, b) => b.quando.compareTo(a.quando));
      return resultado;
    });

class _HojeAdmin extends ConsumerWidget {
  const _HojeAdmin();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final empresas = ref.watch(empresasProvider);
    final andamento = ref.watch(andamentoProvider).value ?? const {};
    final alertas = ref.watch(_alertasProvider).value ?? const [];
    return Scaffold(
      appBar: AppBar(title: const Text('Início')),
      body: RefreshIndicator(
        onRefresh: () {
          ref.invalidate(andamentoProvider);
          ref.invalidate(_alertasProvider);
          return ref.refresh(empresasProvider.future);
        },
        child: ConteudoAssincrono(
          valor: empresas,
          aoRepetir: () => ref.invalidate(empresasProvider),
          construir: (todas) {
            final lista = todas.where((e) => e.ativo).toList();
            var salas = 0, fechadas = 0;
            for (final e in lista) {
              salas += andamento[e.id]?.salas ?? 0;
              fechadas += andamento[e.id]?.fechadas ?? 0;
            }
            final pct = salas == 0 ? 0 : (fechadas * 100 / salas).round();
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              children: [
                Text(
                  'Visão geral',
                  style: tema.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '${lista.length} empresa(s) ativa(s)',
                  style: tema.textTheme.bodySmall,
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _Numero('$pct%', 'salas verificadas', corVerificada),
                    const SizedBox(width: 8),
                    _Numero(
                      '${salas - fechadas}',
                      'salas faltam',
                      corAndamento,
                    ),
                    const SizedBox(width: 8),
                    _Numero('${alertas.length}', 'alertas', corAtencao),
                  ],
                ),
                if (alertas.isNotEmpty) ...[
                  const TituloSecao('Alertas da semana'),
                  Card(
                    child: Column(
                      children: [
                        for (final (i, a) in alertas.take(5).indexed) ...[
                          if (i > 0) const Divider(height: 1, indent: 56),
                          ListTile(
                            leading: const Icon(
                              Icons.shield_outlined,
                              color: corAtencao,
                            ),
                            title: Text(
                              a.acao == 'usuario_bloqueado'
                                  ? 'Usuário bloqueado por senha errada'
                                  : 'Sessão reutilizada (suspeito)',
                            ),
                            subtitle: Text(
                              '${a.usuarioNome ?? 'Sem usuário'} · '
                              '${_dataCurta(a.quando)}',
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => context.push(
                              Uri(
                                path: '/registros',
                                queryParameters: {
                                  if (a.usuarioId != null)
                                    'usuario': a.usuarioId!,
                                  if (a.usuarioNome != null)
                                    'usuarioNome': a.usuarioNome!,
                                },
                              ).toString(),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
                const TituloSecao('Empresas'),
                if (lista.isEmpty)
                  const Card(
                    child: ListTile(title: Text('Nenhuma empresa ativa.')),
                  ),
                for (final e in lista)
                  Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () async {
                        await context.push(
                          Uri(
                            path: '/empresas/${e.id}/salas',
                            queryParameters: {'nome': e.nome},
                          ).toString(),
                        );
                        ref.invalidate(andamentoProvider);
                      },
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                        child: _LinhaEmpresa(e, andamento[e.id]),
                      ),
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

String _dataCurta(DateTime d) {
  final l = d.toLocal();
  String dois(int n) => n.toString().padLeft(2, '0');
  return '${dois(l.day)}/${dois(l.month)} ${dois(l.hour)}:${dois(l.minute)}';
}

class _LinhaEmpresa extends StatelessWidget {
  const _LinhaEmpresa(this.empresa, this.andamento);

  final EmpresaSaida empresa;
  final AndamentoEmpresa? andamento;

  @override
  Widget build(BuildContext context) {
    final a = andamento;
    final total = a?.salas ?? 0;
    final feitas = a?.fechadas ?? 0;
    final completo = total > 0 && feitas >= total;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                empresa.nome,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            Text(
              total == 0
                  ? 'sem salas'
                  : completo
                  ? '✔ 100%'
                  : '${(feitas * 100 / total).round()}%',
              style: TextStyle(
                color: completo ? corVerificada : null,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: total == 0 ? 0 : feitas / total,
          minHeight: 6,
          color: completo ? corVerificada : corMarca,
          backgroundColor: const Color(0xFFE3E8EE),
          borderRadius: BorderRadius.circular(3),
        ),
        const SizedBox(height: 4),
        Text(
          '$feitas de $total salas verificadas',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

// ------------------------------------------------------------ peças

class _Numero extends StatelessWidget {
  const _Numero(this.valor, this.rotulo, this.cor);

  final String valor;
  final String rotulo;
  final Color cor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          child: Column(
            children: [
              Text(
                valor,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: cor,
                ),
              ),
              Text(
                rotulo,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Anel extends StatelessWidget {
  const _Anel({
    required this.valor,
    required this.centro,
    required this.rotulo,
    this.tamanho = 78,
  });

  final double valor;
  final String centro;
  final String rotulo;
  final double tamanho;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: tamanho,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: valor,
            strokeWidth: tamanho / 10,
            color: corVerificada,
            backgroundColor: const Color(0xFFE3E8EE),
            strokeCap: StrokeCap.round,
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  centro,
                  style: TextStyle(
                    fontSize: tamanho / 4.6,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(rotulo, style: const TextStyle(fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
