import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'cliente_api.dart';
import 'erros.dart';

/// Baixa um arquivo da API (planilha de relatório ou exportação) e abre no
/// aparelho. Sem app que abra o arquivo, oferece compartilhar.
///
/// [caminho] é o caminho da API a partir de `/v1` (ex.: `/v1/inventarios/...`).
/// O arquivo fica na pasta temporária do app, que o sistema limpa sozinho.
Future<void> baixarEAbrir(
  BuildContext context,
  WidgetRef ref, {
  required String caminho,
  required String nomeArquivo,
}) async {
  final mensageiro = ScaffoldMessenger.of(context);
  mensageiro.showSnackBar(const SnackBar(content: Text('Baixando...')));
  try {
    final resposta = await ref
        .read(dioProvider)
        .get<List<int>>(
          caminho,
          options: Options(responseType: ResponseType.bytes),
        );
    final pasta = await getTemporaryDirectory();
    final arquivo = File(p.join(pasta.path, nomeArquivo));
    await arquivo.writeAsBytes(resposta.data!, flush: true);
    mensageiro.hideCurrentSnackBar();
    final aberto = await OpenFilex.open(arquivo.path);
    if (aberto.type != ResultType.done) {
      await SharePlus.instance.share(ShareParams(files: [XFile(arquivo.path)]));
    }
  } catch (e) {
    mensageiro.hideCurrentSnackBar();
    mensageiro.showSnackBar(SnackBar(content: Text(mensagemErro(e))));
  }
}
