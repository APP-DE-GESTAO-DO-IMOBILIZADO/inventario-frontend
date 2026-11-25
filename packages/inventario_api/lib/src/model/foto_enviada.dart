//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'foto_enviada.g.dart';

/// FotoEnviada
///
/// Properties:
/// * [id] 
/// * [sha256] 
/// * [chave] 
/// * [gpsRemovido] 
@BuiltValue()
abstract class FotoEnviada implements Built<FotoEnviada, FotoEnviadaBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'sha256')
  String get sha256;

  @BuiltValueField(wireName: r'chave')
  String get chave;

  @BuiltValueField(wireName: r'gps_removido')
  bool get gpsRemovido;

  FotoEnviada._();

  factory FotoEnviada([void updates(FotoEnviadaBuilder b)]) = _$FotoEnviada;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FotoEnviadaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FotoEnviada> get serializer => _$FotoEnviadaSerializer();
}

class _$FotoEnviadaSerializer implements PrimitiveSerializer<FotoEnviada> {
  @override
  final Iterable<Type> types = const [FotoEnviada, _$FotoEnviada];

  @override
  final String wireName = r'FotoEnviada';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FotoEnviada object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'sha256';
    yield serializers.serialize(
      object.sha256,
      specifiedType: const FullType(String),
    );
    yield r'chave';
    yield serializers.serialize(
      object.chave,
      specifiedType: const FullType(String),
    );
    yield r'gps_removido';
    yield serializers.serialize(
      object.gpsRemovido,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    FotoEnviada object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FotoEnviadaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'sha256':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sha256 = valueDes;
          break;
        case r'chave':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.chave = valueDes;
          break;
        case r'gps_removido':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.gpsRemovido = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FotoEnviada deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FotoEnviadaBuilder();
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

