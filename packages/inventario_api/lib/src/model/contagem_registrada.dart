//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contagem_registrada.g.dart';

/// ContagemRegistrada
///
/// Properties:
/// * [versao] 
/// * [contagem] 
@BuiltValue()
abstract class ContagemRegistrada implements Built<ContagemRegistrada, ContagemRegistradaBuilder> {
  @BuiltValueField(wireName: r'versao')
  int get versao;

  @BuiltValueField(wireName: r'contagem')
  BuiltMap<String, int> get contagem;

  ContagemRegistrada._();

  factory ContagemRegistrada([void updates(ContagemRegistradaBuilder b)]) = _$ContagemRegistrada;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContagemRegistradaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContagemRegistrada> get serializer => _$ContagemRegistradaSerializer();
}

class _$ContagemRegistradaSerializer implements PrimitiveSerializer<ContagemRegistrada> {
  @override
  final Iterable<Type> types = const [ContagemRegistrada, _$ContagemRegistrada];

  @override
  final String wireName = r'ContagemRegistrada';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContagemRegistrada object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'versao';
    yield serializers.serialize(
      object.versao,
      specifiedType: const FullType(int),
    );
    yield r'contagem';
    yield serializers.serialize(
      object.contagem,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContagemRegistrada object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContagemRegistradaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'versao':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.versao = valueDes;
          break;
        case r'contagem':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
          ) as BuiltMap<String, int>;
          result.contagem.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContagemRegistrada deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContagemRegistradaBuilder();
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

