//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:inventario_api/src/model/leitura_entrada.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'lote_leituras.g.dart';

/// LoteLeituras
///
/// Properties:
/// * [aparelho] 
/// * [leituras] 
@BuiltValue()
abstract class LoteLeituras implements Built<LoteLeituras, LoteLeiturasBuilder> {
  @BuiltValueField(wireName: r'aparelho')
  String? get aparelho;

  @BuiltValueField(wireName: r'leituras')
  BuiltList<LeituraEntrada> get leituras;

  LoteLeituras._();

  factory LoteLeituras([void updates(LoteLeiturasBuilder b)]) = _$LoteLeituras;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LoteLeiturasBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LoteLeituras> get serializer => _$LoteLeiturasSerializer();
}

class _$LoteLeiturasSerializer implements PrimitiveSerializer<LoteLeituras> {
  @override
  final Iterable<Type> types = const [LoteLeituras, _$LoteLeituras];

  @override
  final String wireName = r'LoteLeituras';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LoteLeituras object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.aparelho != null) {
      yield r'aparelho';
      yield serializers.serialize(
        object.aparelho,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'leituras';
    yield serializers.serialize(
      object.leituras,
      specifiedType: const FullType(BuiltList, [FullType(LeituraEntrada)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LoteLeituras object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LoteLeiturasBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'aparelho':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.aparelho = valueDes;
          break;
        case r'leituras':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(LeituraEntrada)]),
          ) as BuiltList<LeituraEntrada>;
          result.leituras.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LoteLeituras deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LoteLeiturasBuilder();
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

