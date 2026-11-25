import 'package:built_value/serializer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:inventario/api/conversoes.dart';
import 'package:inventario/sala/quadros.dart';
import 'package:inventario_api/inventario_api.dart';

void main() {
  group('corpo da contagem', () {
    test('manual vira {"contagem": {...}}', () {
      final json = standardSerializers.serialize(
        corpoContagemManual({'cadeira': 4, 'mesa': 2}),
        specifiedType: const FullType(Dados),
      );
      expect(json, {
        'contagem': {'cadeira': 4, 'mesa': 2},
      });
    });

    test('revisada leva analise_id, confirmadas e motivos', () {
      final json = standardSerializers.serialize(
        corpoContagemRevisada(
          analiseId: 'abc',
          contagem: {'cadeira': 5},
          confirmadas: ['cadeira'],
          motivos: {'cadeira': 'uma atrás da porta'},
        ),
        specifiedType: const FullType(Dados),
      );
      expect(json, {
        'analise_id': 'abc',
        'contagem': {'cadeira': 5},
        'confirmadas': ['cadeira'],
        'motivos': {'cadeira': 'uma atrás da porta'},
      });
    });
  });

  group('instantes dos quadros', () {
    test('um a cada 2 s, incluindo o último', () {
      final t = instantesDosQuadros(const Duration(seconds: 9));
      expect(t, [0, 2000, 4000, 6000, 8000, 8700]);
    });

    test('no máximo 20, com o primeiro e o último', () {
      final t = instantesDosQuadros(const Duration(seconds: 60));
      expect(t.length, 20);
      expect(t.first, 0);
      expect(t.last, 59700);
      expect(t.toSet().length, 20);
    });

    test('vídeo muito curto dá um quadro só', () {
      expect(instantesDosQuadros(const Duration(milliseconds: 200)), [0]);
    });
  });
}
