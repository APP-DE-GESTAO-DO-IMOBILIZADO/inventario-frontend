import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../app/rotas.dart';
import '../app/tema.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';
import '../inventarios/tela_salas.dart';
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

/// Nome do bem na tela: a descrição, ou a categoria quando não há descrição.
String _nomeDoBem(BemDaSala b) => (b.descricao ?? '').isNotEmpty
    ? b.descricao!
    : rotuloCategoria(b.categoria);

String _plaqueta(BemDaSala b) =>
    b.codigo == null ? 'Sem plaqueta' : 'Plaqueta ${b.codigo}';

/// De quem é o bem (RF-16).
const _rotulosPropriedade = <String, String>{
  'propria': 'Da própria empresa',
  'terceiro': 'De terceiro (locado ou comodato)',
  'nao_patrimoniado': 'Não patrimoniado',
};

String _dois(int n) => n.toString().padLeft(2, '0');

/// Aba Bens, para todo mundo: escolhe a empresa nas bolinhas do alto e busca
/// qualquer bem do inventário atual dela (plaqueta, descrição ou categoria).
/// Sem busca, mostra as salas com quantos bens cada uma tem.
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
              // Empresa nas bolinhas do alto, como antes.
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                child: Row(
                  children: [
                    for (final e in lista)
                      Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: ChoiceChip(
                          label: Text(e.nome),
                          selected: e.id == escolhida.id,
                          onSelected: (_) => setState(() => _empresaId = e.id),
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: _BensDaEmpresa(
                  key: ValueKey(escolhida.id),
                  empresa: escolhida,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Busca e salas de uma empresa.
class _BensDaEmpresa extends ConsumerStatefulWidget {
  const _BensDaEmpresa({super.key, required this.empresa});

  final EmpresaSaida empresa;

  @override
  ConsumerState<_BensDaEmpresa> createState() => _BensDaEmpresaState();
}

class _BensDaEmpresaState extends ConsumerState<_BensDaEmpresa> {
  final _busca = TextEditingController();

  EmpresaSaida get empresa => widget.empresa;

  @override
  void dispose() {
    _busca.dispose();
    super.dispose();
  }

  bool _passa(BemDaSala b, String busca) => [
    b.codigo ?? '',
    b.descricao ?? '',
    b.categoria,
    rotuloCategoria(b.categoria),
  ].any((t) => t.toLowerCase().contains(busca));

  @override
  Widget build(BuildContext context) {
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
              final todos = bens.value ?? const <BemDaSala>[];
              final busca = _busca.text.trim().toLowerCase();
              final quantos = <String, int>{};
              for (final b in todos) {
                quantos[b.salaId] = (quantos[b.salaId] ?? 0) + 1;
              }
              final achados = busca.isEmpty
                  ? const <BemDaSala>[]
                  : todos.where((b) => _passa(b, busca)).toList();
              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
                children: [
                  TextField(
                    controller: _busca,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Plaqueta, descrição ou categoria',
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
                  if (busca.isEmpty) ...[
                    TituloSecao(
                      'Por sala',
                      direita: Text(
                        bens.hasValue ? textoBens(todos.length) : '',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    Card(
                      child: Column(
                        children: [
                          for (final (i, s) in listaSalas.indexed) ...[
                            if (i > 0) const Divider(height: 1, indent: 48),
                            ListTile(
                              leading: _Bolinha(s.situacao),
                              minLeadingWidth: 16,
                              title: Text(
                                '${s.codigo} · ${s.nome}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(
                                bens.hasValue
                                    ? textoBens(quantos[s.id] ?? 0)
                                    : 'Carregando...',
                              ),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => _TelaBensDaSala(
                                    inventarioId: inv.id,
                                    salaId: s.id,
                                    titulo: '${s.codigo} · ${s.nome}',
                                    situacao: textoSituacaoSala(s.situacao),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ] else ...[
                    TituloSecao(
                      bens.isLoading && !bens.hasValue
                          ? 'Buscando...'
                          : achados.isEmpty
                          ? 'Nenhum bem encontrado'
                          : achados.length == 1
                          ? '1 bem encontrado'
                          : '${achados.length} bens encontrados',
                    ),
                    if (achados.isNotEmpty)
                      Card(
                        child: Column(
                          children: [
                            for (final (i, b) in achados.indexed) ...[
                              if (i > 0) const Divider(height: 1, indent: 72),
                              _LinhaBem(
                                bem: b,
                                comSala: true,
                                aoTocar: () =>
                                    _abrirOndeEsta(context, inv.id, b.id),
                              ),
                            ],
                          ],
                        ),
                      ),
                  ],
                ],
              );
            },
          ),
        );
      },
    );
  }
}

/// Abre "Onde está o bem?".
void _abrirOndeEsta(BuildContext context, String inventarioId, String bemId) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => _TelaOndeEsta(inventarioId: inventarioId, bemId: bemId),
    ),
  );
}

/// Bolinha pequena da situação da sala.
class _Bolinha extends StatelessWidget {
  const _Bolinha(this.situacao);

  final SalaPainelSituacaoEnum situacao;

  @override
  Widget build(BuildContext context) {
    final cor = switch (situacao) {
      SalaPainelSituacaoEnum.fechada => corVerificada,
      SalaPainelSituacaoEnum.emAndamento => corAndamento,
      _ => null,
    };
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: cor ?? Colors.white,
        border: cor == null
            ? Border.all(color: const Color(0xFF8A94A0), width: 2)
            : null,
      ),
    );
  }
}

/// Uma linha de bem: foto (ou ícone), nome e plaqueta.
class _LinhaBem extends StatelessWidget {
  const _LinhaBem({
    required this.bem,
    required this.aoTocar,
    this.comSala = false,
  });

  final BemDaSala bem;
  final VoidCallback aoTocar;
  final bool comSala;

  @override
  Widget build(BuildContext context) {
    final b = bem;
    return ListTile(
      leading: b.fotoId != null
          ? MiniaturaFoto(b.fotoId!)
          : _SemFoto(semPlaqueta: b.codigo == null),
      title: Text(_nomeDoBem(b)),
      subtitle: Text(
        [
          _plaqueta(b),
          if (comSala)
            '${b.salaCodigo} · ${b.salaNome}'
          else
            rotuloCategoria(b.categoria),
          if (b.estado != null) rotulosEstado[b.estado] ?? b.estado!,
        ].join(' · '),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: aoTocar,
    );
  }
}

class _SemFoto extends StatelessWidget {
  const _SemFoto({required this.semPlaqueta, this.tamanho = 44});

  final bool semPlaqueta;
  final double tamanho;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tamanho,
      height: tamanho,
      decoration: BoxDecoration(
        color: const Color(0xFFE8EDF2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        semPlaqueta ? Icons.label_off_outlined : Icons.qr_code_2,
        color: const Color(0xFF6B7682),
        size: tamanho * .5,
      ),
    );
  }
}

/// Filtro da lista de bens da sala.
enum _FiltroBens { todos, semPlaqueta, semFoto, ruim, inservivel }

/// Os bens de uma sala, com filtros. Tocar num bem abre "Onde está o bem?".
class _TelaBensDaSala extends ConsumerStatefulWidget {
  const _TelaBensDaSala({
    required this.inventarioId,
    required this.salaId,
    required this.titulo,
    required this.situacao,
  });

  final String inventarioId;
  final String salaId;
  final String titulo;
  final String situacao;

  @override
  ConsumerState<_TelaBensDaSala> createState() => _TelaBensDaSalaState();
}

class _TelaBensDaSalaState extends ConsumerState<_TelaBensDaSala> {
  _FiltroBens _filtro = _FiltroBens.todos;

  bool _passa(BemDaSala b, _FiltroBens f) => switch (f) {
    _FiltroBens.todos => true,
    _FiltroBens.semPlaqueta => b.codigo == null,
    _FiltroBens.semFoto => b.fotoId == null,
    _FiltroBens.ruim => b.estado == 'ruim',
    _FiltroBens.inservivel => b.estado == 'inservivel',
  };

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final bens = ref.watch(_bensProvider(widget.inventarioId));
    final daSala = (bens.value ?? const <BemDaSala>[])
        .where((b) => b.salaId == widget.salaId)
        .toList();
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.titulo),
            Text(
              bens.hasValue
                  ? '${widget.situacao} · ${textoBens(daSala.length)}'
                  : widget.situacao,
              style: tema.textTheme.bodySmall,
            ),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(_bensProvider(widget.inventarioId).future),
        child: ConteudoAssincrono(
          valor: bens,
          aoRepetir: () => ref.invalidate(_bensProvider(widget.inventarioId)),
          construir: (_) {
            if (daSala.isEmpty) {
              return const ListaVazia('Nenhum bem registrado nesta sala.');
            }
            int conta(_FiltroBens f) =>
                daSala.where((b) => _passa(b, f)).length;
            final filtros = [
              (_FiltroBens.todos, 'Todos'),
              (_FiltroBens.semPlaqueta, 'Sem plaqueta'),
              (_FiltroBens.semFoto, 'Sem foto'),
              (_FiltroBens.ruim, 'Ruim'),
              (_FiltroBens.inservivel, 'Inservível'),
            ].where((f) => f.$1.index < 3 || conta(f.$1) > 0);
            final visiveis = daSala.where((b) => _passa(b, _filtro)).toList();
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final (f, rotulo) in filtros)
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            label: Text('$rotulo ${conta(f)}'),
                            selected: _filtro == f,
                            onSelected: (_) => setState(() => _filtro = f),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                if (visiveis.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'Nenhum bem com este filtro.',
                      textAlign: TextAlign.center,
                    ),
                  )
                else
                  Card(
                    child: Column(
                      children: [
                        for (final (i, b) in visiveis.indexed) ...[
                          if (i > 0) const Divider(height: 1, indent: 72),
                          _LinhaBem(
                            bem: b,
                            aoTocar: () => _abrirOndeEsta(
                              context,
                              widget.inventarioId,
                              b.id,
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

/// "Onde está o bem?": foto, descrição, plaqueta, a sala onde está e o que se
/// sabe dele. Abre a sala; admin e gestor editam (com a sala aberta).
class _TelaOndeEsta extends ConsumerWidget {
  const _TelaOndeEsta({required this.inventarioId, required this.bemId});

  final String inventarioId;
  final String bemId;

  Future<void> _editar(
    BuildContext context,
    WidgetRef ref,
    BemDaSala bem,
  ) async {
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
      appBar: AppBar(title: const Text('Onde está o bem?')),
      body: ConteudoAssincrono(
        valor: bens,
        aoRepetir: () => ref.invalidate(_bensProvider(inventarioId)),
        construir: (todos) {
          final bem = todos.where((b) => b.id == bemId).firstOrNull;
          if (bem == null) {
            return const ListaVazia('Este bem não está mais registrado.');
          }
          final r = bem.registradoEm.toLocal();
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bem.fotoId != null
                          ? MiniaturaFoto(bem.fotoId!, tamanho: 104)
                          : _SemFoto(
                              semPlaqueta: bem.codigo == null,
                              tamanho: 104,
                            ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _nomeDoBem(bem),
                              style: tema.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              [
                                _plaqueta(bem),
                                if (bem.estado != null)
                                  rotulosEstado[bem.estado] ?? bem.estado!,
                              ].join(' · '),
                              style: tema.textTheme.bodySmall,
                            ),
                            const SizedBox(height: 8),
                            Chip(
                              avatar: const Icon(
                                Icons.meeting_room_outlined,
                                size: 18,
                                color: corMarca,
                              ),
                              label: Text(
                                '${bem.salaCodigo} · ${bem.salaNome}',
                                style: const TextStyle(
                                  color: corMarca,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.schedule),
                      title: Text(
                        'Registrado em ${_dois(r.day)}/${_dois(r.month)}/'
                        '${r.year} às ${_dois(r.hour)}:${_dois(r.minute)}',
                      ),
                    ),
                    const Divider(height: 1, indent: 56),
                    ListTile(
                      leading: const Icon(Icons.category_outlined),
                      title: Text(rotuloCategoria(bem.categoria)),
                      subtitle: const Text('Categoria'),
                    ),
                    if (bem.propriedade.isNotEmpty) ...[
                      const Divider(height: 1, indent: 56),
                      ListTile(
                        leading: const Icon(Icons.business_outlined),
                        title: Text(
                          _rotulosPropriedade[bem.propriedade] ??
                              rotuloCategoria(bem.propriedade),
                        ),
                        subtitle: const Text('Propriedade'),
                      ),
                    ],
                    if (bem.salaFechada) ...[
                      const Divider(height: 1, indent: 56),
                      const ListTile(
                        leading: Icon(Icons.lock_outline),
                        title: Text('A sala está fechada'),
                        subtitle: Text('Reabra a sala para editar o bem.'),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.tonalIcon(
                      icon: const Icon(Icons.meeting_room_outlined),
                      label: const Text('Abrir a sala'),
                      onPressed: () async {
                        await context.push(
                          caminhoSala((
                            inventarioId: inventarioId,
                            salaId: bem.salaId,
                          )),
                        );
                        ref.invalidate(_bensProvider(inventarioId));
                      },
                    ),
                  ),
                  if (edita && !bem.salaFechada) ...[
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.edit_outlined),
                        label: const Text('Editar'),
                        onPressed: () => _editar(context, ref, bem),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
