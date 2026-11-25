//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:inventario_api/src/model/bem_sugerido.dart';
import 'package:built_collection/built_collection.dart';
import 'package:inventario_api/src/model/item_incerto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'analise_saida.g.dart';

/// 'contagem', 'bens' e o resto só vêm na consulta de uma análise concluída.
///
/// Properties:
/// * [id] 
/// * [situacao] 
/// * [padraoCaptura] 
/// * [modelo] 
/// * [solicitadoEm] 
/// * [concluidoEm] 
/// * [erro] 
/// * [contagem] 
/// * [bens] 
/// * [itensIncertos] 
/// * [observacoes] 
/// * [inconsistencias] 
@BuiltValue()
abstract class AnaliseSaida implements Built<AnaliseSaida, AnaliseSaidaBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'situacao')
  AnaliseSaidaSituacaoEnum get situacao;
  // enum situacaoEnum {  pendente,  concluida,  falhou,  };

  @BuiltValueField(wireName: r'padrao_captura')
  String get padraoCaptura;

  @BuiltValueField(wireName: r'modelo')
  String get modelo;

  @BuiltValueField(wireName: r'solicitado_em')
  DateTime get solicitadoEm;

  @BuiltValueField(wireName: r'concluido_em')
  DateTime? get concluidoEm;

  @BuiltValueField(wireName: r'erro')
  String? get erro;

  @BuiltValueField(wireName: r'contagem')
  BuiltMap<String, int>? get contagem;

  @BuiltValueField(wireName: r'bens')
  BuiltList<BemSugerido>? get bens;

  @BuiltValueField(wireName: r'itens_incertos')
  BuiltList<ItemIncerto>? get itensIncertos;

  @BuiltValueField(wireName: r'observacoes')
  String? get observacoes;

  @BuiltValueField(wireName: r'inconsistencias')
  BuiltList<String>? get inconsistencias;

  AnaliseSaida._();

  factory AnaliseSaida([void updates(AnaliseSaidaBuilder b)]) = _$AnaliseSaida;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AnaliseSaidaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AnaliseSaida> get serializer => _$AnaliseSaidaSerializer();
}

class _$AnaliseSaidaSerializer implements PrimitiveSerializer<AnaliseSaida> {
  @override
  final Iterable<Type> types = const [AnaliseSaida, _$AnaliseSaida];

  @override
  final String wireName = r'AnaliseSaida';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AnaliseSaida object, {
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
      specifiedType: const FullType(AnaliseSaidaSituacaoEnum),
    );
    yield r'padrao_captura';
    yield serializers.serialize(
      object.padraoCaptura,
      specifiedType: const FullType(String),
    );
    yield r'modelo';
    yield serializers.serialize(
      object.modelo,
      specifiedType: const FullType(String),
    );
    yield r'solicitado_em';
    yield serializers.serialize(
      object.solicitadoEm,
      specifiedType: const FullType(DateTime),
    );
    yield r'concluido_em';
    yield object.concluidoEm == null ? null : serializers.serialize(
      object.concluidoEm,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'erro';
    yield object.erro == null ? null : serializers.serialize(
      object.erro,
      specifiedType: const FullType.nullable(String),
    );
    if (object.contagem != null) {
      yield r'contagem';
      yield serializers.serialize(
        object.contagem,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(int)]),
      );
    }
    if (object.bens != null) {
      yield r'bens';
      yield serializers.serialize(
        object.bens,
        specifiedType: const FullType.nullable(BuiltList, [FullType(BemSugerido)]),
      );
    }
    if (object.itensIncertos != null) {
      yield r'itens_incertos';
      yield serializers.serialize(
        object.itensIncertos,
        specifiedType: const FullType.nullable(BuiltList, [FullType(ItemIncerto)]),
      );
    }
    if (object.observacoes != null) {
      yield r'observacoes';
      yield serializers.serialize(
        object.observacoes,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.inconsistencias != null) {
      yield r'inconsistencias';
      yield serializers.serialize(
        object.inconsistencias,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AnaliseSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AnaliseSaidaBuilder result,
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
            specifiedType: const FullType(AnaliseSaidaSituacaoEnum),
          ) as AnaliseSaidaSituacaoEnum;
          result.situacao = valueDes;
          break;
        case r'padrao_captura':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.padraoCaptura = valueDes;
          break;
        case r'modelo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.modelo = valueDes;
          break;
        case r'solicitado_em':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.solicitadoEm = valueDes;
          break;
        case r'concluido_em':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.concluidoEm = valueDes;
          break;
        case r'erro':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.erro = valueDes;
          break;
        case r'contagem':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(int)]),
          ) as BuiltMap<String, int>?;
          if (valueDes == null) continue;
          result.contagem.replace(valueDes);
          break;
        case r'bens':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BemSugerido)]),
          ) as BuiltList<BemSugerido>?;
          if (valueDes == null) continue;
          result.bens.replace(valueDes);
          break;
        case r'itens_incertos':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ItemIncerto)]),
          ) as BuiltList<ItemIncerto>?;
          if (valueDes == null) continue;
          result.itensIncertos.replace(valueDes);
          break;
        case r'observacoes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.observacoes = valueDes;
          break;
        case r'inconsistencias':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.inconsistencias.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AnaliseSaida deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AnaliseSaidaBuilder();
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

class AnaliseSaidaSituacaoEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'pendente')
  static const AnaliseSaidaSituacaoEnum pendente = _$analiseSaidaSituacaoEnum_pendente;
  @BuiltValueEnumConst(wireName: r'concluida')
  static const AnaliseSaidaSituacaoEnum concluida = _$analiseSaidaSituacaoEnum_concluida;
  @BuiltValueEnumConst(wireName: r'falhou')
  static const AnaliseSaidaSituacaoEnum falhou = _$analiseSaidaSituacaoEnum_falhou;

  static Serializer<AnaliseSaidaSituacaoEnum> get serializer => _$analiseSaidaSituacaoEnumSerializer;

  const AnaliseSaidaSituacaoEnum._(String name): super(name);

  static BuiltSet<AnaliseSaidaSituacaoEnum> get values => _$analiseSaidaSituacaoEnumValues;
  static AnaliseSaidaSituacaoEnum valueOf(String name) => _$analiseSaidaSituacaoEnumValueOf(name);
}

