//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'analise_pedida.g.dart';

/// AnalisePedida
///
/// Properties:
/// * [id] 
/// * [situacao] 
/// * [modelo] 
@BuiltValue()
abstract class AnalisePedida implements Built<AnalisePedida, AnalisePedidaBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'situacao')
  AnalisePedidaSituacaoEnum get situacao;
  // enum situacaoEnum {  pendente,  };

  @BuiltValueField(wireName: r'modelo')
  String get modelo;

  AnalisePedida._();

  factory AnalisePedida([void updates(AnalisePedidaBuilder b)]) = _$AnalisePedida;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AnalisePedidaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AnalisePedida> get serializer => _$AnalisePedidaSerializer();
}

class _$AnalisePedidaSerializer implements PrimitiveSerializer<AnalisePedida> {
  @override
  final Iterable<Type> types = const [AnalisePedida, _$AnalisePedida];

  @override
  final String wireName = r'AnalisePedida';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AnalisePedida object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'situacao';
    yield serializers.serialize(
      object.situacao,
      specifiedType: const FullType(AnalisePedidaSituacaoEnum),
    );
    yield r'modelo';
    yield serializers.serialize(
      object.modelo,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AnalisePedida object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AnalisePedidaBuilder result,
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
        case r'situacao':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AnalisePedidaSituacaoEnum),
          ) as AnalisePedidaSituacaoEnum;
          result.situacao = valueDes;
          break;
        case r'modelo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.modelo = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AnalisePedida deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AnalisePedidaBuilder();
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

class AnalisePedidaSituacaoEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'pendente')
  static const AnalisePedidaSituacaoEnum pendente = _$analisePedidaSituacaoEnum_pendente;

  static Serializer<AnalisePedidaSituacaoEnum> get serializer => _$analisePedidaSituacaoEnumSerializer;

  const AnalisePedidaSituacaoEnum._(String name): super(name);

  static BuiltSet<AnalisePedidaSituacaoEnum> get values => _$analisePedidaSituacaoEnumValues;
  static AnalisePedidaSituacaoEnum valueOf(String name) => _$analisePedidaSituacaoEnumValueOf(name);
}

