//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'renovar_entrada.g.dart';

/// RenovarEntrada
///
/// Properties:
/// * [tokenRenovacao] 
@BuiltValue()
abstract class RenovarEntrada implements Built<RenovarEntrada, RenovarEntradaBuilder> {
  @BuiltValueField(wireName: r'token_renovacao')
  String get tokenRenovacao;

  RenovarEntrada._();

  factory RenovarEntrada([void updates(RenovarEntradaBuilder b)]) = _$RenovarEntrada;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RenovarEntradaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RenovarEntrada> get serializer => _$RenovarEntradaSerializer();
}

class _$RenovarEntradaSerializer implements PrimitiveSerializer<RenovarEntrada> {
  @override
  final Iterable<Type> types = const [RenovarEntrada, _$RenovarEntrada];

  @override
  final String wireName = r'RenovarEntrada';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RenovarEntrada object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'token_renovacao';
    yield serializers.serialize(
      object.tokenRenovacao,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RenovarEntrada object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RenovarEntradaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'token_renovacao':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tokenRenovacao = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RenovarEntrada deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RenovarEntradaBuilder();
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

