//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sala_painel.g.dart';

/// SalaPainel
///
/// Properties:
/// * [id] 
/// * [codigo] 
/// * [nome] 
/// * [unidadeId] 
/// * [situacao] 
/// * [leituras] 
@BuiltValue()
abstract class SalaPainel implements Built<SalaPainel, SalaPainelBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'codigo')
  String get codigo;

  @BuiltValueField(wireName: r'nome')
  String get nome;

  @BuiltValueField(wireName: r'unidade_id')
  String get unidadeId;

  @BuiltValueField(wireName: r'situacao')
  SalaPainelSituacaoEnum get situacao;
  // enum situacaoEnum {  nao_iniciada,  em_andamento,  fechada,  };

  @BuiltValueField(wireName: r'leituras')
  int get leituras;

  SalaPainel._();

  factory SalaPainel([void updates(SalaPainelBuilder b)]) = _$SalaPainel;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SalaPainelBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SalaPainel> get serializer => _$SalaPainelSerializer();
}

class _$SalaPainelSerializer implements PrimitiveSerializer<SalaPainel> {
  @override
  final Iterable<Type> types = const [SalaPainel, _$SalaPainel];

  @override
  final String wireName = r'SalaPainel';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SalaPainel object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'codigo';
    yield serializers.serialize(
      object.codigo,
      specifiedType: const FullType(String),
    );
    yield r'nome';
    yield serializers.serialize(
      object.nome,
      specifiedType: const FullType(String),
    );
    yield r'unidade_id';
    yield serializers.serialize(
      object.unidadeId,
      specifiedType: const FullType(String),
    );
    yield r'situacao';
    yield serializers.serialize(
      object.situacao,
      specifiedType: const FullType(SalaPainelSituacaoEnum),
    );
    yield r'leituras';
    yield serializers.serialize(
      object.leituras,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SalaPainel object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SalaPainelBuilder result,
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
        case r'codigo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.codigo = valueDes;
          break;
        case r'nome':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.nome = valueDes;
          break;
        case r'unidade_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.unidadeId = valueDes;
          break;
        case r'situacao':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SalaPainelSituacaoEnum),
          ) as SalaPainelSituacaoEnum;
          result.situacao = valueDes;
          break;
        case r'leituras':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.leituras = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SalaPainel deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SalaPainelBuilder();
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

class SalaPainelSituacaoEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'nao_iniciada')
  static const SalaPainelSituacaoEnum naoIniciada = _$salaPainelSituacaoEnum_naoIniciada;
  @BuiltValueEnumConst(wireName: r'em_andamento')
  static const SalaPainelSituacaoEnum emAndamento = _$salaPainelSituacaoEnum_emAndamento;
  @BuiltValueEnumConst(wireName: r'fechada')
  static const SalaPainelSituacaoEnum fechada = _$salaPainelSituacaoEnum_fechada;

  static Serializer<SalaPainelSituacaoEnum> get serializer => _$salaPainelSituacaoEnumSerializer;

  const SalaPainelSituacaoEnum._(String name): super(name);

  static BuiltSet<SalaPainelSituacaoEnum> get values => _$salaPainelSituacaoEnumValues;
  static SalaPainelSituacaoEnum valueOf(String name) => _$salaPainelSituacaoEnumValueOf(name);
}

