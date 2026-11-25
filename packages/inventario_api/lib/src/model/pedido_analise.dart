//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:inventario_api/src/model/padrao_captura.dart';
import 'package:inventario_api/src/model/foto_analise.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'pedido_analise.g.dart';

/// Pedido de contagem por IA (passo 2): fotos já enviadas por /fotos, na ordem da captura.  'setores': uma foto por setor (A, B, C...), sem sobreposição. 'panorama', 'cantos' e 'video': fotos da sala inteira, sem setor.
///
/// Properties:
/// * [padraoCaptura] 
/// * [fotos] 
@BuiltValue()
abstract class PedidoAnalise implements Built<PedidoAnalise, PedidoAnaliseBuilder> {
  @BuiltValueField(wireName: r'padrao_captura')
  PadraoCaptura get padraoCaptura;
  // enum padraoCapturaEnum {  setores,  panorama,  cantos,  video,  };

  @BuiltValueField(wireName: r'fotos')
  BuiltList<FotoAnalise> get fotos;

  PedidoAnalise._();

  factory PedidoAnalise([void updates(PedidoAnaliseBuilder b)]) = _$PedidoAnalise;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PedidoAnaliseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PedidoAnalise> get serializer => _$PedidoAnaliseSerializer();
}

class _$PedidoAnaliseSerializer implements PrimitiveSerializer<PedidoAnalise> {
  @override
  final Iterable<Type> types = const [PedidoAnalise, _$PedidoAnalise];

  @override
  final String wireName = r'PedidoAnalise';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PedidoAnalise object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'padrao_captura';
    yield serializers.serialize(
      object.padraoCaptura,
      specifiedType: const FullType(PadraoCaptura),
    );
    yield r'fotos';
    yield serializers.serialize(
      object.fotos,
      specifiedType: const FullType(BuiltList, [FullType(FotoAnalise)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PedidoAnalise object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PedidoAnaliseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'padrao_captura':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PadraoCaptura),
          ) as PadraoCaptura;
          result.padraoCaptura = valueDes;
          break;
        case r'fotos':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(FotoAnalise)]),
          ) as BuiltList<FotoAnalise>;
          result.fotos.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PedidoAnalise deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PedidoAnaliseBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

