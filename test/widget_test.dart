import 'package:flutter_test/flutter_test.dart';
import 'package:inventario/api/erros.dart';
import 'package:dio/dio.dart';

DioException _erro(int codigo, Object? dados) {
  final pedido = RequestOptions(path: '/x');
  return DioException(
    requestOptions: pedido,
    response: Response(requestOptions: pedido, statusCode: codigo, data: dados),
  );
}

void main() {
  group('mensagemErro', () {
    test('usa o texto do backend', () {
      expect(
        mensagemErro(_erro(409, {'detail': 'a sala já tem contagem'})),
        'a sala já tem contagem',
      );
    });

    test('junta a lista de problemas da revisão', () {
      expect(
        mensagemErro(
          _erro(422, {
            'detail': ['mesa: ajuste sem motivo', 'cadeira sem confirmação'],
          }),
        ),
        'mesa: ajuste sem motivo\ncadeira sem confirmação',
      );
    });

    test('mostra o campo no erro de validação do FastAPI', () {
      expect(
        mensagemErro(
          _erro(422, {
            'detail': [
              {
                'loc': ['body', 'senha_nova'],
                'msg': 'muito curta',
              },
            ],
          }),
        ),
        'senha_nova: muito curta',
      );
    });

    test('sem resposta é falta de conexão', () {
      final e = DioException(requestOptions: RequestOptions(path: '/x'));
      expect(semConexao(e), isTrue);
      expect(mensagemErro(e), contains('Sem conexão'));
    });

    test('404 sem texto vira "sem acesso"', () {
      expect(mensagemErro(_erro(404, null)), contains('não tem acesso'));
    });
  });
}
