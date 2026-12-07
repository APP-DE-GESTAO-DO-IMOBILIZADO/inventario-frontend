//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'empresa_nova.g.dart';

/// EmpresaNova
///
/// Properties:
/// * [nome] 
/// * [cnpj] 
/// * [descricao] 
/// * [provedoresPermitidos] 
/// * [retencaoDias] 
@BuiltValue()
abstract class EmpresaNova implements Built<EmpresaNova, EmpresaNovaBuilder> {
  @BuiltValueField(wireName: r'nome')
  String get nome;

  @BuiltValueField(wireName: r'cnpj')
  String? get cnpj;

  @BuiltValueField(wireName: r'descricao')
  String? get descricao;

  @BuiltValueField(wireName: r'provedores_permitidos')
  BuiltList<EmpresaNovaProvedoresPermitidosEnum>? get provedoresPermitidos;
  // enum provedoresPermitidosEnum {  anthropic,  deepseek,  gemini,  openrouter,  };

  @BuiltValueField(wireName: r'retencao_dias')
  int? get retencaoDias;

  EmpresaNova._();

  factory EmpresaNova([void updates(EmpresaNovaBuilder b)]) = _$EmpresaNova;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(EmpresaNovaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<EmpresaNova> get serializer => _$EmpresaNovaSerializer();
}

class _$EmpresaNovaSerializer implements PrimitiveSerializer<EmpresaNova> {
  @override
  final Iterable<Type> types = const [EmpresaNova, _$EmpresaNova];

  @override
  final String wireName = r'EmpresaNova';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    EmpresaNova object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'nome';
    yield serializers.serialize(
      object.nome,
      specifiedType: const FullType(String),
    );
    if (object.cnpj != null) {
      yield r'cnpj';
      yield serializers.serialize(
        object.cnpj,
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
        specifiedType: const FullType.nullable(BuiltList, [FullType(EmpresaNovaProvedoresPermitidosEnum)]),
      );
    }
    if (object.retencaoDias != null) {
      yield r'retencao_dias';
      yield serializers.serialize(
        object.retencaoDias,
        specifiedType: const FullType.nullable(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    EmpresaNova object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required EmpresaNovaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'nome':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.nome = valueDes;
          break;
        case r'cnpj':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cnpj = valueDes;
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
            specifiedType: const FullType.nullable(BuiltList, [FullType(EmpresaNovaProvedoresPermitidosEnum)]),
          ) as BuiltList<EmpresaNovaProvedoresPermitidosEnum>?;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  EmpresaNova deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = EmpresaNovaBuilder();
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

class EmpresaNovaProvedoresPermitidosEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'anthropic')
  static const EmpresaNovaProvedoresPermitidosEnum anthropic = _$empresaNovaProvedoresPermitidosEnum_anthropic;
  @BuiltValueEnumConst(wireName: r'deepseek')
  static const EmpresaNovaProvedoresPermitidosEnum deepseek = _$empresaNovaProvedoresPermitidosEnum_deepseek;
  @BuiltValueEnumConst(wireName: r'gemini')
  static const EmpresaNovaProvedoresPermitidosEnum gemini = _$empresaNovaProvedoresPermitidosEnum_gemini;
  @BuiltValueEnumConst(wireName: r'openrouter')
  static const EmpresaNovaProvedoresPermitidosEnum openrouter = _$empresaNovaProvedoresPermitidosEnum_openrouter;

  static Serializer<EmpresaNovaProvedoresPermitidosEnum> get serializer => _$empresaNovaProvedoresPermitidosEnumSerializer;

  const EmpresaNovaProvedoresPermitidosEnum._(String name): super(name);

  static BuiltSet<EmpresaNovaProvedoresPermitidosEnum> get values => _$empresaNovaProvedoresPermitidosEnumValues;
  static EmpresaNovaProvedoresPermitidosEnum valueOf(String name) => _$empresaNovaProvedoresPermitidosEnumValueOf(name);
}

