//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'empresa_saida.g.dart';

/// EmpresaSaida
///
/// Properties:
/// * [id] 
/// * [nome] 
/// * [cnpj] 
/// * [descricao] 
/// * [provedoresPermitidos] 
/// * [retencaoDias] 
/// * [ativo] 
@BuiltValue()
abstract class EmpresaSaida implements Built<EmpresaSaida, EmpresaSaidaBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'nome')
  String get nome;

  @BuiltValueField(wireName: r'cnpj')
  String? get cnpj;

  @BuiltValueField(wireName: r'descricao')
  String? get descricao;

  @BuiltValueField(wireName: r'provedores_permitidos')
  BuiltList<String>? get provedoresPermitidos;

  @BuiltValueField(wireName: r'retencao_dias')
  int? get retencaoDias;

  @BuiltValueField(wireName: r'ativo')
  bool get ativo;

  EmpresaSaida._();

  factory EmpresaSaida([void updates(EmpresaSaidaBuilder b)]) = _$EmpresaSaida;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(EmpresaSaidaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<EmpresaSaida> get serializer => _$EmpresaSaidaSerializer();
}

class _$EmpresaSaidaSerializer implements PrimitiveSerializer<EmpresaSaida> {
  @override
  final Iterable<Type> types = const [EmpresaSaida, _$EmpresaSaida];

  @override
  final String wireName = r'EmpresaSaida';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    EmpresaSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'nome';
    yield serializers.serialize(
      object.nome,
      specifiedType: const FullType(String),
    );
    yield r'cnpj';
    yield object.cnpj == null ? null : serializers.serialize(
      object.cnpj,
      specifiedType: const FullType.nullable(String),
    );
    yield r'descricao';
    yield object.descricao == null ? null : serializers.serialize(
      object.descricao,
      specifiedType: const FullType.nullable(String),
    );
    yield r'provedores_permitidos';
    yield object.provedoresPermitidos == null ? null : serializers.serialize(
      object.provedoresPermitidos,
      specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
    );
    yield r'retencao_dias';
    yield object.retencaoDias == null ? null : serializers.serialize(
      object.retencaoDias,
      specifiedType: const FullType.nullable(int),
    );
    yield r'ativo';
    yield serializers.serialize(
      object.ativo,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    EmpresaSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required EmpresaSaidaBuilder result,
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
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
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
            specifiedType: const FullType(bool),
          ) as bool;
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
  EmpresaSaida deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = EmpresaSaidaBuilder();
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

