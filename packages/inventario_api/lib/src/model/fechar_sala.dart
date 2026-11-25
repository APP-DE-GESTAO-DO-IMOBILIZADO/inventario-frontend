//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'fechar_sala.g.dart';

/// FecharSala
///
/// Properties:
/// * [referenciaAssinatura] 
@BuiltValue()
abstract class FecharSala implements Built<FecharSala, FecharSalaBuilder> {
  @BuiltValueField(wireName: r'referencia_assinatura')
  String? get referenciaAssinatura;

  FecharSala._();

  factory FecharSala([void updates(FecharSalaBuilder b)]) = _$FecharSala;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FecharSalaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FecharSala> get serializer => _$FecharSalaSerializer();
}

class _$FecharSalaSerializer implements PrimitiveSerializer<FecharSala> {
  @override
  final Iterable<Type> types = const [FecharSala, _$FecharSala];

  @override
  final String wireName = r'FecharSala';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FecharSala object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.referenciaAssinatura != null) {
      yield r'referencia_assinatura';
      yield serializers.serialize(
        object.referenciaAssinatura,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    FecharSala object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FecharSalaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'referencia_assinatura':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.referenciaAssinatura = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FecharSala deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FecharSalaBuilder();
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

