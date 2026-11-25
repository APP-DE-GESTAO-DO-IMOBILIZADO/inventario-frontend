//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'trocar_senha_entrada.g.dart';

/// TrocarSenhaEntrada
///
/// Properties:
/// * [senhaAtual] 
/// * [senhaNova] 
@BuiltValue()
abstract class TrocarSenhaEntrada implements Built<TrocarSenhaEntrada, TrocarSenhaEntradaBuilder> {
  @BuiltValueField(wireName: r'senha_atual')
  String get senhaAtual;

  @BuiltValueField(wireName: r'senha_nova')
  String get senhaNova;

  TrocarSenhaEntrada._();

  factory TrocarSenhaEntrada([void updates(TrocarSenhaEntradaBuilder b)]) = _$TrocarSenhaEntrada;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TrocarSenhaEntradaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TrocarSenhaEntrada> get serializer => _$TrocarSenhaEntradaSerializer();
}

class _$TrocarSenhaEntradaSerializer implements PrimitiveSerializer<TrocarSenhaEntrada> {
  @override
  final Iterable<Type> types = const [TrocarSenhaEntrada, _$TrocarSenhaEntrada];

  @override
  final String wireName = r'TrocarSenhaEntrada';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TrocarSenhaEntrada object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'senha_atual';
    yield serializers.serialize(
      object.senhaAtual,
      specifiedType: const FullType(String),
    );
    yield r'senha_nova';
    yield serializers.serialize(
      object.senhaNova,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TrocarSenhaEntrada object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TrocarSenhaEntradaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'senha_atual':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.senhaAtual = valueDes;
          break;
        case r'senha_nova':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.senhaNova = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TrocarSenhaEntrada deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TrocarSenhaEntradaBuilder();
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

