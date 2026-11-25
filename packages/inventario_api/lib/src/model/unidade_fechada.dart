//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'unidade_fechada.g.dart';

/// UnidadeFechada
///
/// Properties:
/// * [sha256] 
/// * [salas] 
@BuiltValue()
abstract class UnidadeFechada implements Built<UnidadeFechada, UnidadeFechadaBuilder> {
  @BuiltValueField(wireName: r'sha256')
  String get sha256;

  @BuiltValueField(wireName: r'salas')
  int get salas;

  UnidadeFechada._();

  factory UnidadeFechada([void updates(UnidadeFechadaBuilder b)]) = _$UnidadeFechada;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UnidadeFechadaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UnidadeFechada> get serializer => _$UnidadeFechadaSerializer();
}

class _$UnidadeFechadaSerializer implements PrimitiveSerializer<UnidadeFechada> {
  @override
  final Iterable<Type> types = const [UnidadeFechada, _$UnidadeFechada];

  @override
  final String wireName = r'UnidadeFechada';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UnidadeFechada object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'sha256';
    yield serializers.serialize(
      object.sha256,
      specifiedType: const FullType(String),
    );
    yield r'salas';
    yield serializers.serialize(
      object.salas,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UnidadeFechada object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UnidadeFechadaBuilder result,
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
        case r'salas':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.salas = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UnidadeFechada deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UnidadeFechadaBuilder();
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

