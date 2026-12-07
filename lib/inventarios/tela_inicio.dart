import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../app/tema.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../gestao/dados_gestao.dart';
import 'dados.dart';
import 'tela_salas.dart';

/// Primeira tela depois do login: as empresas do usuário. Quem tem uma
/// empresa só vai direto para os inventários dela; o admin sempre vê a lista,
/// porque é aqui que ele cadastra empresa.
class TelaInicio extends ConsumerWidget {
  const TelaInicio({super.key});

  Future<void> _novaEmpresa(BuildContext context, WidgetRef ref) async {
    final dados = await pedirCampos(
      context,
      titulo: 'Nova empresa',
      confirmar: 'Continuar',
      campos: const [
        CampoTexto('nome', 'Nome'),
        CampoTexto(
          'descricao',
          'Descrição',
          opcional: true,
          ajuda: 'Ex.: cliente de auditoria, filial de Recife',
        ),
      ],
    );
    if (dados == null || !context.mounted) return;
    // LGPD: as fotos só vão à IA se o cliente autorizou o provedor.
    final comIa = await confirmar(
      context,
      titulo: 'Contagem por IA',
      texto:
          'O cliente autorizou o envio das fotos das salas para a IA '
          '(OpenRouter)? Sem a autorização, a contagem desta empresa é só '
          'manual.',
      acao: 'Autorizou',
      negar: 'Não autorizou',
    );
    if (!context.mounted) return;
    await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getCadastroApi()
          .criarEmpresaV1EmpresasPost(
            empresaNova: EmpresaNova((b) {
              b.nome = dados['nome'];
              if (dados['descricao']!.isNotEmpty) {
                b.descricao = dados['descricao'];
              }
              if (comIa) {
                b.provedoresPermitidos.replace([
                  EmpresaNovaProvedoresPermitidosEnum.openrouter,
                ]);
              }
            }),
          ),
      sucesso: 'Empresa criada.',
    );
    ref.invalidate(empresasProvider);
  }

  /// Admin corrige a empresa: nome, descrição, autorização da IA e se está
  /// ativa (desativada some para os outros perfis).
  Future<void> _editarEmpresa(
    BuildContext context,
    WidgetRef ref,
    EmpresaSaida empresa,
  ) async {
    final nome = TextEditingController(text: empresa.nome);
    final descricao = TextEditingController(text: empresa.descricao ?? '');
    final permitidos = empresa.provedoresPermitidos;
    var comIa = permitidos == null || permitidos.contains('openrouter');
    var ativa = empresa.ativo;
    final form = GlobalKey<FormState>();
    final salvar = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Editar empresa'),
          content: Form(
            key: form,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 4),
                  TextFormField(
                    controller: nome,
                    decoration: const InputDecoration(
                      labelText: 'Nome',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v ?? '').trim().length < 2 ? 'Preencha o nome' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: descricao,
                    decoration: const InputDecoration(
                      labelText: 'Descrição (opcional)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Contagem por IA autorizada'),
                    subtitle: const Text(
                      'O cliente autorizou enviar as fotos das salas para a IA.',
                    ),
                    value: comIa,
                    onChanged: (v) => setState(() => comIa = v),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Empresa ativa'),
                    subtitle: const Text(
                      'Desativada some para todos, menos o administrador.',
                    ),
                    value: ativa,
                    onChanged: (v) => setState(() => ativa = v),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () {
                if (form.currentState!.validate()) {
                  Navigator.pop(context, true);
                }
              },
              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
    final novoNome = nome.text.trim();
    final novaDescricao = descricao.text.trim();
    nome.dispose();
    descricao.dispose();
    if (salvar != true || !context.mounted) return;
    await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getCadastroApi()
          .alterarEmpresaV1EmpresasEmpresaIdPatch(
            empresaId: empresa.id,
            empresaAlteracao: EmpresaAlteracao((b) {
              b
                ..nome = novoNome
                ..descricao = novaDescricao
                ..ativo = ativa;
              // Lista vazia = nenhum provedor autorizado (contagem só manual).
              b.provedoresPermitidos.replace([
                if (comIa) EmpresaAlteracaoProvedoresPermitidosEnum.openrouter,
              ]);
            }),
          ),
      sucesso: 'Empresa atualizada.',
    );
    ref.invalidate(empresasProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final empresas = ref.watch(empresasProvider);
    final andamento = ref.watch(andamentoProvider).value ?? const {};
    final admin = ref.watch(sessaoProvider).usuario?.perfil == Perfil.admin;
    final unica = !admin && empresas.value?.length == 1
        ? empresas.value!.single
        : null;
    if (unica != null) {
      return TelaSalasDaEmpresa(empresaId: unica.id, nomeEmpresa: unica.nome);
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Empresas')),
      floatingActionButton: admin
          ? FloatingActionButton.extended(
              icon: const Icon(Icons.add_business_outlined),
              label: const Text('Nova empresa'),
              onPressed: () => _novaEmpresa(context, ref),
            )
          : null,
      body: RefreshIndicator(
        onRefresh: () {
          ref.invalidate(andamentoProvider);
          return ref.refresh(empresasProvider.future);
        },
        child: ConteudoAssincrono(
          valor: empresas,
          aoRepetir: () => ref.invalidate(empresasProvider),
          construir: (lista) {
            if (lista.isEmpty) {
              return ListaVazia(
                admin
                    ? 'Nenhuma empresa cadastrada. Crie a primeira.'
                    : 'Nenhuma empresa vinculada ao seu usuário.',
              );
            }
            return _ListaEmpresas(
              lista: lista,
              andamento: andamento,
              admin: admin,
              aoEditar: (e) => _editarEmpresa(context, ref, e),
            );
          },
        ),
      ),
    );
  }
}

/// Lista de empresas com busca e os números do conjunto no alto.
class _ListaEmpresas extends ConsumerStatefulWidget {
  const _ListaEmpresas({
    required this.lista,
    required this.andamento,
    required this.admin,
    required this.aoEditar,
  });

  final List<EmpresaSaida> lista;
  final Map<String, AndamentoEmpresa> andamento;
  final bool admin;
  final void Function(EmpresaSaida) aoEditar;

  @override
  ConsumerState<_ListaEmpresas> createState() => _ListaEmpresasState();
}

class _ListaEmpresasState extends ConsumerState<_ListaEmpresas> {
  String _busca = '';

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final ativas = widget.lista.where((e) => e.ativo);
    var salas = 0, fechadas = 0;
    for (final e in ativas) {
      salas += widget.andamento[e.id]?.salas ?? 0;
      fechadas += widget.andamento[e.id]?.fechadas ?? 0;
    }
    final pct = salas == 0 ? 0 : (fechadas * 100 / salas).round();
    final visiveis = widget.lista
        .where((e) => e.nome.toLowerCase().contains(_busca.toLowerCase()))
        .toList();
    return ListView(
      padding: EdgeInsets.fromLTRB(16, 0, 16, widget.admin ? 96 : 24),
      children: [
        TextField(
          onChanged: (t) => setState(() => _busca = t.trim()),
          decoration: InputDecoration(
            hintText: 'Buscar empresa',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: const Color(0xFFE8EDF2),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
              borderSide: BorderSide.none,
            ),
            contentPadding: EdgeInsets.zero,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _Numero('${ativas.length}', 'empresas', corMarca),
            const SizedBox(width: 8),
            _Numero('$pct%', 'salas verificadas', corVerificada),
            const SizedBox(width: 8),
            _Numero('${salas - fechadas}', 'salas faltam', corAndamento),
          ],
        ),
        const SizedBox(height: 6),
        for (final e in visiveis)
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
                // Na volta, a barra mostra o que foi fechado lá dentro.
                ref.invalidate(andamentoProvider);
              },
              child: Opacity(
                opacity: e.ativo ? 1 : .55,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 6, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.apartment,
                            color: e.ativo ? corMarca : Colors.grey,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  e.nome,
                                  style: tema.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  !e.ativo
                                      ? 'Desativada'
                                      : (e.descricao ?? '').isNotEmpty
                                      ? e.descricao!
                                      : 'Empresa',
                                  style: tema.textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          widget.admin
                              ? IconButton(
                                  tooltip: 'Editar empresa',
                                  icon: const Icon(Icons.edit_outlined),
                                  onPressed: () => widget.aoEditar(e),
                                )
                              : const Icon(Icons.chevron_right),
                        ],
                      ),
                      if (widget.andamento[e.id] != null)
                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: _BarraEmpresa(
                            widget.andamento[e.id]!,
                            comIa: e.provedoresPermitidos?.isNotEmpty ?? false,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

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
          padding: const EdgeInsets.symmetric(vertical: 10),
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

/// Quantas salas da empresa já foram fechadas, com o aviso de completo.
class _BarraEmpresa extends StatelessWidget {
  const _BarraEmpresa(this.andamento, {required this.comIa});

  final AndamentoEmpresa andamento;
  final bool comIa;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final a = andamento;
    if (a.inventarios == 0 || a.salas == 0) {
      return Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(
          a.inventarios == 0 ? 'Sem inventário' : 'Sem salas cadastradas',
          style: tema.textTheme.bodySmall,
        ),
      );
    }
    final completo = a.fechadas >= a.salas;
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LinearProgressIndicator(
            value: a.fechadas / a.salas,
            minHeight: 6,
            color: completo ? corVerificada : corMarca,
            backgroundColor: const Color(0xFFE3E8EE),
            borderRadius: BorderRadius.circular(3),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              if (completo) ...[
                Icon(
                  Icons.check_circle,
                  size: 14,
                  color: tema.colorScheme.primary,
                ),
                const SizedBox(width: 4),
              ],
              Text(
                completo
                    ? 'Completo · ${a.salas} de ${a.salas} salas'
                    : '${a.fechadas} de ${a.salas} salas',
                style: tema.textTheme.bodySmall,
              ),
              const Spacer(),
              _SeloIa(comIa),
            ],
          ),
        ],
      ),
    );
  }
}

/// "IA autorizada" ou "Só manual" (LGPD: fotos só vão à IA com autorização).
class _SeloIa extends StatelessWidget {
  const _SeloIa(this.comIa);

  final bool comIa;

  @override
  Widget build(BuildContext context) {
    final cor = comIa ? corVerificada : const Color(0xFF8A94A0);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: cor.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: cor.withValues(alpha: .35)),
      ),
      child: Text(
        comIa ? 'IA autorizada' : 'Só manual',
        style: TextStyle(fontSize: 11, color: cor, fontWeight: FontWeight.w600),
      ),
    );
  }
}
