//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sala_saida.g.dart';

/// SalaSaida
///
/// Properties:
/// * [id] 
/// * [empresaId] 
/// * [unidadeId] 
/// * [codigo] 
/// * [nome] 
/// * [uso] 
/// * [ativo] 
@BuiltValue()
abstract class SalaSaida implements Built<SalaSaida, SalaSaidaBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'empresa_id')
  String get empresaId;

  @BuiltValueField(wireName: r'unidade_id')
  String get unidadeId;

  @BuiltValueField(wireName: r'codigo')
  String get codigo;

  @BuiltValueField(wireName: r'nome')
  String get nome;

  @BuiltValueField(wireName: r'uso')
  SalaSaidaUsoEnum get uso;
  // enum usoEnum {  diario,  eventual,  };

  @BuiltValueField(wireName: r'ativo')
  bool get ativo;

  SalaSaida._();

  factory SalaSaida([void updates(SalaSaidaBuilder b)]) = _$SalaSaida;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SalaSaidaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SalaSaida> get serializer => _$SalaSaidaSerializer();
}

class _$SalaSaidaSerializer implements PrimitiveSerializer<SalaSaida> {
  @override
  final Iterable<Type> types = const [SalaSaida, _$SalaSaida];

  @override
  final String wireName = r'SalaSaida';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SalaSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'empresa_id';
    yield serializers.serialize(
      object.empresaId,
      specifiedType: const FullType(String),
    );
    yield r'unidade_id';
    yield serializers.serialize(
      object.unidadeId,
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
    yield r'uso';
    yield serializers.serialize(
      object.uso,
      specifiedType: const FullType(SalaSaidaUsoEnum),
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
    SalaSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SalaSaidaBuilder result,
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
        case r'empresa_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.empresaId = valueDes;
          break;
        case r'unidade_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.unidadeId = valueDes;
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
        case r'uso':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SalaSaidaUsoEnum),
          ) as SalaSaidaUsoEnum;
          result.uso = valueDes;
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
  SalaSaida deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SalaSaidaBuilder();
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

class SalaSaidaUsoEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'diario')
  static const SalaSaidaUsoEnum diario = _$salaSaidaUsoEnum_diario;
  @BuiltValueEnumConst(wireName: r'eventual')
  static const SalaSaidaUsoEnum eventual = _$salaSaidaUsoEnum_eventual;

  static Serializer<SalaSaidaUsoEnum> get serializer => _$salaSaidaUsoEnumSerializer;

  const SalaSaidaUsoEnum._(String name): super(name);

  static BuiltSet<SalaSaidaUsoEnum> get values => _$salaSaidaUsoEnumValues;
  static SalaSaidaUsoEnum valueOf(String name) => _$salaSaidaUsoEnumValueOf(name);
}

