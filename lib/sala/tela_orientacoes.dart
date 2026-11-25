import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../app/rotas.dart';
import '../inventarios/dados.dart';
import 'tela_gravar.dart';

/// Como filmar a sala, mostrado antes de abrir a câmera.
class TelaOrientacoes extends StatelessWidget {
  const TelaOrientacoes({super.key, required this.chave});

  final ChaveSala chave;

  static final _passos = [
    (Icons.door_front_door_outlined, 'Comece na porta da sala.'),
    (Icons.threesixty, 'Gire devagar, mostrando a sala inteira.'),
    (
      Icons.timer_outlined,
      'Grave de ${duracaoMinimaVideo.inSeconds} a '
          '${duracaoMaximaVideo.inSeconds} segundos. Sala grande pede mais tempo.',
    ),
    (Icons.table_restaurant_outlined, 'Mostre também embaixo das mesas.'),
    (Icons.person_off_outlined, 'Sem pessoas na frente da câmera.'),
    (Icons.stay_current_landscape, 'Segure o celular firme, sem tremer.'),
  ];

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Como filmar a sala')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  for (final (icone, texto) in _passos)
                    ListTile(
                      leading: Icon(icone, color: tema.colorScheme.primary),
                      title: Text(texto),
                    ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'O vídeo não sai do celular: o app tira até 20 fotos '
                      'dele, envia as fotos e apaga o vídeo. A contagem da '
                      'IA é só uma sugestão, que você confere em seguida.',
                      style: tema.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () =>
                      context.pushReplacement(caminhoSala(chave, 'gravar')),
                  icon: const Icon(Icons.videocam),
                  label: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text('Abrir a câmera'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
