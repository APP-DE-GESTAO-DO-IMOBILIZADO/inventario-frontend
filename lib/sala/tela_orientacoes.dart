import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/rotas.dart';
import '../app/tema.dart';
import '../auth/sessao.dart';
import '../inventarios/dados.dart';
import 'pecas_sala.dart';
import 'tela_gravar.dart';

/// Como filmar a sala, mostrado antes de abrir a câmera. Quem marcou "Não
/// mostrar de novo" vai direto para a câmera.
class TelaOrientacoes extends ConsumerStatefulWidget {
  const TelaOrientacoes({super.key, required this.chave});

  final ChaveSala chave;

  @override
  ConsumerState<TelaOrientacoes> createState() => _TelaOrientacoesState();
}

class _TelaOrientacoesState extends ConsumerState<TelaOrientacoes> {
  /// Enquanto lê a escolha guardada no aparelho.
  bool _lendo = true;
  bool _naoMostrar = false;

  static final _passos = [
    (Icons.door_front_door_outlined, 'Comece na porta e gire devagar', null),
    (Icons.table_restaurant_outlined, 'Mostre também embaixo das mesas', null),
    (
      Icons.timer_outlined,
      '${duracaoMinimaVideo.inSeconds} a ${duracaoMaximaVideo.inSeconds} '
          'segundos',
      'Sala grande pede mais tempo',
    ),
    (Icons.person_off_outlined, 'Sem pessoas na frente', null),
  ];

  @override
  void initState() {
    super.initState();
    _verificarPulo();
  }

  Future<void> _verificarPulo() async {
    String? pular;
    try {
      pular = await ref
          .read(armazenamentoSeguroProvider)
          .read(key: chavePularOrientacoes);
    } catch (_) {
      // Sem acesso ao cofre do aparelho: mostra as dicas.
    }
    if (!mounted) return;
    if (pular == '1') {
      context.pushReplacement(caminhoSala(widget.chave, 'gravar'));
      return;
    }
    setState(() => _lendo = false);
  }

  Future<void> _abrirCamera() async {
    if (_naoMostrar) {
      try {
        await ref
            .read(armazenamentoSeguroProvider)
            .write(key: chavePularOrientacoes, value: '1');
      } catch (_) {
        // Não guardou: as dicas aparecem de novo da próxima vez.
      }
    }
    if (!mounted) return;
    context.pushReplacement(caminhoSala(widget.chave, 'gravar'));
  }

  @override
  Widget build(BuildContext context) {
    if (_lendo) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Como filmar')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          const _Desenho(),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                for (final (i, (icone, texto, detalhe)) in _passos.indexed) ...[
                  if (i > 0) const Divider(height: 1, indent: 56),
                  ListTile(
                    leading: Icon(icone, color: corMarca),
                    title: Text(texto),
                    subtitle: detalhe == null ? null : Text(detalhe),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.lock_outline,
                  size: 16,
                  color: Color(0xFF66717D),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'O vídeo não sai do celular: o app tira até 20 fotos, '
                    'envia e apaga. A contagem da IA é só uma sugestão, que '
                    'você confere em seguida.',
                    style: tema.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          CheckboxListTile(
            value: _naoMostrar,
            onChanged: (v) => setState(() => _naoMostrar = v ?? false),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            title: const Text('Não mostrar de novo'),
          ),
        ],
      ),
      bottomNavigationBar: RodapeAcoes(
        filhos: [
          FilledButton.icon(
            onPressed: _abrirCamera,
            icon: const Icon(Icons.photo_camera_outlined),
            label: const Text('Abrir a câmera'),
          ),
        ],
      ),
    );
  }
}

/// Painel escuro com o desenho do giro: da porta, girando devagar.
class _Desenho extends StatelessWidget {
  const _Desenho();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: const Color(0xFF1B232C),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white24),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          const Positioned(
            left: 28,
            bottom: 34,
            child: Icon(
              Icons.door_front_door_outlined,
              color: Colors.white,
              size: 34,
            ),
          ),
          const Center(
            child: Icon(Icons.threesixty, color: Color(0xFF8FD19E), size: 72),
          ),
          const Positioned(
            left: 0,
            right: 0,
            bottom: 22,
            child: Text(
              'da porta, girando devagar',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
