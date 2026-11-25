//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'confirmar_local.g.dart';

/// ConfirmarLocal
///
/// Properties:
/// * [codigo] 
@BuiltValue()
abstract class ConfirmarLocal implements Built<ConfirmarLocal, ConfirmarLocalBuilder> {
  @BuiltValueField(wireName: r'codigo')
  String get codigo;

  ConfirmarLocal._();

  factory ConfirmarLocal([void updates(ConfirmarLocalBuilder b)]) = _$ConfirmarLocal;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConfirmarLocalBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConfirmarLocal> get serializer => _$ConfirmarLocalSerializer();
}

class _$ConfirmarLocalSerializer implements PrimitiveSerializer<ConfirmarLocal> {
  @override
  final Iterable<Type> types = const [ConfirmarLocal, _$ConfirmarLocal];

  @override
  final String wireName = r'ConfirmarLocal';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConfirmarLocal object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'codigo';
    yield serializers.serialize(
      object.codigo,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ConfirmarLocal object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConfirmarLocalBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'codigo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.codigo = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ConfirmarLocal deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConfirmarLocalBuilder();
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

