//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'cancelar_leitura.g.dart';

/// CancelarLeitura
///
/// Properties:
/// * [motivo] 
@BuiltValue()
abstract class CancelarLeitura implements Built<CancelarLeitura, CancelarLeituraBuilder> {
  @BuiltValueField(wireName: r'motivo')
  String get motivo;

  CancelarLeitura._();

  factory CancelarLeitura([void updates(CancelarLeituraBuilder b)]) = _$CancelarLeitura;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CancelarLeituraBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CancelarLeitura> get serializer => _$CancelarLeituraSerializer();
}

class _$CancelarLeituraSerializer implements PrimitiveSerializer<CancelarLeitura> {
  @override
  final Iterable<Type> types = const [CancelarLeitura, _$CancelarLeitura];

  @override
  final String wireName = r'CancelarLeitura';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CancelarLeitura object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'motivo';
    yield serializers.serialize(
      object.motivo,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CancelarLeitura object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CancelarLeituraBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'motivo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.motivo = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CancelarLeitura deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CancelarLeituraBuilder();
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

