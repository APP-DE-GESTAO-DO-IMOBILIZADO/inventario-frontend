//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:inventario_api/src/model/assistente_importacao_sugestao_mapeamento_value.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'assistente_importacao.g.dart';

/// Passo 1: cabecalhos e sugestao_mapeamento. Passo 2: textos e sugestao_de_para.
///
/// Properties:
/// * [cabecalhos] 
/// * [sugestaoMapeamento] 
/// * [textos] 
/// * [sugestaoDePara] 
@BuiltValue()
abstract class AssistenteImportacao implements Built<AssistenteImportacao, AssistenteImportacaoBuilder> {
  @BuiltValueField(wireName: r'cabecalhos')
  BuiltList<String>? get cabecalhos;

  @BuiltValueField(wireName: r'sugestao_mapeamento')
  BuiltMap<String, AssistenteImportacaoSugestaoMapeamentoValue?>? get sugestaoMapeamento;

  @BuiltValueField(wireName: r'textos')
  BuiltList<String>? get textos;

  @BuiltValueField(wireName: r'sugestao_de_para')
  BuiltMap<String, AssistenteImportacaoSugestaoMapeamentoValue?>? get sugestaoDePara;

  AssistenteImportacao._();

  factory AssistenteImportacao([void updates(AssistenteImportacaoBuilder b)]) = _$AssistenteImportacao;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AssistenteImportacaoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AssistenteImportacao> get serializer => _$AssistenteImportacaoSerializer();
}

class _$AssistenteImportacaoSerializer implements PrimitiveSerializer<AssistenteImportacao> {
  @override
  final Iterable<Type> types = const [AssistenteImportacao, _$AssistenteImportacao];

  @override
  final String wireName = r'AssistenteImportacao';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AssistenteImportacao object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.cabecalhos != null) {
      yield r'cabecalhos';
      yield serializers.serialize(
        object.cabecalhos,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
    if (object.sugestaoMapeamento != null) {
      yield r'sugestao_mapeamento';
      yield serializers.serialize(
        object.sugestaoMapeamento,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(AssistenteImportacaoSugestaoMapeamentoValue)]),
      );
    }
    if (object.textos != null) {
      yield r'textos';
      yield serializers.serialize(
        object.textos,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
    if (object.sugestaoDePara != null) {
      yield r'sugestao_de_para';
      yield serializers.serialize(
        object.sugestaoDePara,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(AssistenteImportacaoSugestaoMapeamentoValue)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AssistenteImportacao object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AssistenteImportacaoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'cabecalhos':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.cabecalhos.replace(valueDes);
          break;
        case r'sugestao_mapeamento':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(AssistenteImportacaoSugestaoMapeamentoValue)]),
          ) as BuiltMap<String, AssistenteImportacaoSugestaoMapeamentoValue?>?;
          if (valueDes == null) continue;
          result.sugestaoMapeamento.replace(valueDes);
          break;
        case r'textos':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.textos.replace(valueDes);
          break;
        case r'sugestao_de_para':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(AssistenteImportacaoSugestaoMapeamentoValue)]),
          ) as BuiltMap<String, AssistenteImportacaoSugestaoMapeamentoValue?>?;
          if (valueDes == null) continue;
          result.sugestaoDePara.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AssistenteImportacao deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AssistenteImportacaoBuilder();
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

