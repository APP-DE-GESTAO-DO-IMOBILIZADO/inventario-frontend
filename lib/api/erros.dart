import 'package:dio/dio.dart';

/// Código HTTP do erro, ou null quando não houve resposta (sem rede).
int? codigoHttp(Object erro) =>
    erro is DioException ? erro.response?.statusCode : null;

/// Verdadeiro quando a requisição nem chegou ao servidor (sem rede, tempo esgotado).
bool semConexao(Object erro) => erro is DioException && erro.response == null;

/// Transforma um erro da API numa mensagem em português para mostrar na tela.
///
/// O backend manda o motivo no campo `detail` (texto, lista de textos ou a
/// lista de validação do FastAPI).
String mensagemErro(Object erro) {
  if (erro is! DioException) return 'Erro inesperado: $erro';
  final resposta = erro.response;
  if (resposta == null) {
    return 'Sem conexão com o servidor. Verifique a rede e tente de novo.';
  }
  final codigo = resposta.statusCode ?? 0;
  if (codigo < 400) return 'O servidor respondeu num formato inesperado.';

  final detalhe = _detalhe(resposta.data);
  if (detalhe != null && detalhe.isNotEmpty) return detalhe;

  return switch (codigo) {
    401 => 'Sessão expirada. Entre de novo.',
    403 => 'Você não tem permissão para isso.',
    404 => 'Não encontrado, ou você não tem acesso.',
    409 => 'A situação mudou no servidor. Atualize a tela e tente de novo.',
    410 => 'Esse dado já foi apagado pelo prazo de guarda.',
    413 => 'Arquivo grande demais.',
    503 => 'Serviço indisponível no momento.',
    >= 500 => 'O servidor falhou. Tente de novo em instantes.',
    _ => 'Não foi possível concluir (erro $codigo).',
  };
}

String? _detalhe(Object? dados) {
  if (dados is! Map) return null;
  final d = dados['detail'];
  if (d is String) return d;
  if (d is List) {
    return d
        .map((item) {
          if (item is String) return item;
          if (item is Map && item['msg'] != null) {
            final campo = item['loc'] is List
                ? (item['loc'] as List).skip(1).join('.')
                : '';
            return campo.isEmpty ? '${item['msg']}' : '$campo: ${item['msg']}';
          }
          return '$item';
        })
        .join('\n');
  }
  return null;
}
