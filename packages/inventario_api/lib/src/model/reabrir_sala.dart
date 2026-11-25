//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'reabrir_sala.g.dart';

/// ReabrirSala
///
/// Properties:
/// * [motivo] 
@BuiltValue()
abstract class ReabrirSala implements Built<ReabrirSala, ReabrirSalaBuilder> {
  @BuiltValueField(wireName: r'motivo')
  String get motivo;

  ReabrirSala._();

  factory ReabrirSala([void updates(ReabrirSalaBuilder b)]) = _$ReabrirSala;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReabrirSalaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReabrirSala> get serializer => _$ReabrirSalaSerializer();
}

class _$ReabrirSalaSerializer implements PrimitiveSerializer<ReabrirSala> {
  @override
  final Iterable<Type> types = const [ReabrirSala, _$ReabrirSala];

  @override
  final String wireName = r'ReabrirSala';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReabrirSala object, {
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
    ReabrirSala object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReabrirSalaBuilder result,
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
  ReabrirSala deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReabrirSalaBuilder();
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

