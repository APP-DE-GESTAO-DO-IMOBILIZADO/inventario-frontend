//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sala_fechada.g.dart';

/// SalaFechada
///
/// Properties:
/// * [sha256] 
/// * [pendenciasJustificadas] 
@BuiltValue()
abstract class SalaFechada implements Built<SalaFechada, SalaFechadaBuilder> {
  @BuiltValueField(wireName: r'sha256')
  String get sha256;

  @BuiltValueField(wireName: r'pendencias_justificadas')
  int get pendenciasJustificadas;

  SalaFechada._();

  factory SalaFechada([void updates(SalaFechadaBuilder b)]) = _$SalaFechada;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SalaFechadaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SalaFechada> get serializer => _$SalaFechadaSerializer();
}

class _$SalaFechadaSerializer implements PrimitiveSerializer<SalaFechada> {
  @override
  final Iterable<Type> types = const [SalaFechada, _$SalaFechada];

  @override
  final String wireName = r'SalaFechada';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SalaFechada object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'sha256';
    yield serializers.serialize(
      object.sha256,
      specifiedType: const FullType(String),
    );
    yield r'pendencias_justificadas';
    yield serializers.serialize(
      object.pendenciasJustificadas,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SalaFechada object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SalaFechadaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'sha256':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sha256 = valueDes;
          break;
        case r'pendencias_justificadas':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.pendenciasJustificadas = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SalaFechada deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SalaFechadaBuilder();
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

