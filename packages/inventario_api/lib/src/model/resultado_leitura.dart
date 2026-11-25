//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'resultado_leitura.g.dart';

/// ResultadoLeitura
///
/// Properties:
/// * [id] 
/// * [situacao] 
/// * [mensagem] 
@BuiltValue()
abstract class ResultadoLeitura implements Built<ResultadoLeitura, ResultadoLeituraBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'situacao')
  ResultadoLeituraSituacaoEnum get situacao;
  // enum situacaoEnum {  aceita,  ja_recebida,  duplicada,  conflito,  sala_fechada,  invalida,  };

  @BuiltValueField(wireName: r'mensagem')
  String? get mensagem;

  ResultadoLeitura._();

  factory ResultadoLeitura([void updates(ResultadoLeituraBuilder b)]) = _$ResultadoLeitura;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResultadoLeituraBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ResultadoLeitura> get serializer => _$ResultadoLeituraSerializer();
}

class _$ResultadoLeituraSerializer implements PrimitiveSerializer<ResultadoLeitura> {
  @override
  final Iterable<Type> types = const [ResultadoLeitura, _$ResultadoLeitura];

  @override
  final String wireName = r'ResultadoLeitura';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResultadoLeitura object, {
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
      specifiedType: const FullType(ResultadoLeituraSituacaoEnum),
    );
    if (object.mensagem != null) {
      yield r'mensagem';
      yield serializers.serialize(
        object.mensagem,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ResultadoLeitura object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ResultadoLeituraBuilder result,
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
            specifiedType: const FullType(ResultadoLeituraSituacaoEnum),
          ) as ResultadoLeituraSituacaoEnum;
          result.situacao = valueDes;
          break;
        case r'mensagem':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.mensagem = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ResultadoLeitura deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResultadoLeituraBuilder();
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

class ResultadoLeituraSituacaoEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'aceita')
  static const ResultadoLeituraSituacaoEnum aceita = _$resultadoLeituraSituacaoEnum_aceita;
  @BuiltValueEnumConst(wireName: r'ja_recebida')
  static const ResultadoLeituraSituacaoEnum jaRecebida = _$resultadoLeituraSituacaoEnum_jaRecebida;
  @BuiltValueEnumConst(wireName: r'duplicada')
  static const ResultadoLeituraSituacaoEnum duplicada = _$resultadoLeituraSituacaoEnum_duplicada;
  @BuiltValueEnumConst(wireName: r'conflito')
  static const ResultadoLeituraSituacaoEnum conflito = _$resultadoLeituraSituacaoEnum_conflito;
  @BuiltValueEnumConst(wireName: r'sala_fechada')
  static const ResultadoLeituraSituacaoEnum salaFechada = _$resultadoLeituraSituacaoEnum_salaFechada;
  @BuiltValueEnumConst(wireName: r'invalida')
  static const ResultadoLeituraSituacaoEnum invalida = _$resultadoLeituraSituacaoEnum_invalida;

  static Serializer<ResultadoLeituraSituacaoEnum> get serializer => _$resultadoLeituraSituacaoEnumSerializer;

  const ResultadoLeituraSituacaoEnum._(String name): super(name);

  static BuiltSet<ResultadoLeituraSituacaoEnum> get values => _$resultadoLeituraSituacaoEnumValues;
  static ResultadoLeituraSituacaoEnum valueOf(String name) => _$resultadoLeituraSituacaoEnumValueOf(name);
}

