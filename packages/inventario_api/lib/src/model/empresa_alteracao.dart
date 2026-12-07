//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'empresa_alteracao.g.dart';

/// EmpresaAlteracao
///
/// Properties:
/// * [nome] 
/// * [descricao] 
/// * [provedoresPermitidos] 
/// * [retencaoDias] 
/// * [ativo] 
@BuiltValue()
abstract class EmpresaAlteracao implements Built<EmpresaAlteracao, EmpresaAlteracaoBuilder> {
  @BuiltValueField(wireName: r'nome')
  String? get nome;

  @BuiltValueField(wireName: r'descricao')
  String? get descricao;

  @BuiltValueField(wireName: r'provedores_permitidos')
  BuiltList<EmpresaAlteracaoProvedoresPermitidosEnum>? get provedoresPermitidos;
  // enum provedoresPermitidosEnum {  anthropic,  deepseek,  gemini,  openrouter,  };

  @BuiltValueField(wireName: r'retencao_dias')
  int? get retencaoDias;

  @BuiltValueField(wireName: r'ativo')
  bool? get ativo;

  EmpresaAlteracao._();

  factory EmpresaAlteracao([void updates(EmpresaAlteracaoBuilder b)]) = _$EmpresaAlteracao;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(EmpresaAlteracaoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<EmpresaAlteracao> get serializer => _$EmpresaAlteracaoSerializer();
}

class _$EmpresaAlteracaoSerializer implements PrimitiveSerializer<EmpresaAlteracao> {
  @override
  final Iterable<Type> types = const [EmpresaAlteracao, _$EmpresaAlteracao];

  @override
  final String wireName = r'EmpresaAlteracao';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    EmpresaAlteracao object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.nome != null) {
      yield r'nome';
      yield serializers.serialize(
        object.nome,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.descricao != null) {
      yield r'descricao';
      yield serializers.serialize(
        object.descricao,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.provedoresPermitidos != null) {
      yield r'provedores_permitidos';
      yield serializers.serialize(
        object.provedoresPermitidos,
        specifiedType: const FullType.nullable(BuiltList, [FullType(EmpresaAlteracaoProvedoresPermitidosEnum)]),
      );
    }
    if (object.retencaoDias != null) {
      yield r'retencao_dias';
      yield serializers.serialize(
        object.retencaoDias,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.ativo != null) {
      yield r'ativo';
      yield serializers.serialize(
        object.ativo,
        specifiedType: const FullType.nullable(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    EmpresaAlteracao object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required EmpresaAlteracaoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'nome':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.nome = valueDes;
          break;
        case r'descricao':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.descricao = valueDes;
          break;
        case r'provedores_permitidos':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(EmpresaAlteracaoProvedoresPermitidosEnum)]),
          ) as BuiltList<EmpresaAlteracaoProvedoresPermitidosEnum>?;
          if (valueDes == null) continue;
          result.provedoresPermitidos.replace(valueDes);
          break;
        case r'retencao_dias':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.retencaoDias = valueDes;
          break;
        case r'ativo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.ativo = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  EmpresaAlteracao deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = EmpresaAlteracaoBuilder();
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

class EmpresaAlteracaoProvedoresPermitidosEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'anthropic')
  static const EmpresaAlteracaoProvedoresPermitidosEnum anthropic = _$empresaAlteracaoProvedoresPermitidosEnum_anthropic;
  @BuiltValueEnumConst(wireName: r'deepseek')
  static const EmpresaAlteracaoProvedoresPermitidosEnum deepseek = _$empresaAlteracaoProvedoresPermitidosEnum_deepseek;
  @BuiltValueEnumConst(wireName: r'gemini')
  static const EmpresaAlteracaoProvedoresPermitidosEnum gemini = _$empresaAlteracaoProvedoresPermitidosEnum_gemini;
  @BuiltValueEnumConst(wireName: r'openrouter')
  static const EmpresaAlteracaoProvedoresPermitidosEnum openrouter = _$empresaAlteracaoProvedoresPermitidosEnum_openrouter;

  static Serializer<EmpresaAlteracaoProvedoresPermitidosEnum> get serializer => _$empresaAlteracaoProvedoresPermitidosEnumSerializer;

  const EmpresaAlteracaoProvedoresPermitidosEnum._(String name): super(name);

  static BuiltSet<EmpresaAlteracaoProvedoresPermitidosEnum> get values => _$empresaAlteracaoProvedoresPermitidosEnumValues;
  static EmpresaAlteracaoProvedoresPermitidosEnum valueOf(String name) => _$empresaAlteracaoProvedoresPermitidosEnumValueOf(name);
}

