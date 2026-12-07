//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sala_nova.g.dart';

/// SalaNova
///
/// Properties:
/// * [unidadeId] 
/// * [codigo] 
/// * [nome] 
/// * [uso] 
@BuiltValue()
abstract class SalaNova implements Built<SalaNova, SalaNovaBuilder> {
  @BuiltValueField(wireName: r'unidade_id')
  String get unidadeId;

  @BuiltValueField(wireName: r'codigo')
  String get codigo;

  @BuiltValueField(wireName: r'nome')
  String get nome;

  @BuiltValueField(wireName: r'uso')
  SalaNovaUsoEnum? get uso;
  // enum usoEnum {  diario,  eventual,  };

  SalaNova._();

  factory SalaNova([void updates(SalaNovaBuilder b)]) = _$SalaNova;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SalaNovaBuilder b) => b
      ..uso = const SalaNovaUsoEnum._('diario');

  @BuiltValueSerializer(custom: true)
  static Serializer<SalaNova> get serializer => _$SalaNovaSerializer();
}

class _$SalaNovaSerializer implements PrimitiveSerializer<SalaNova> {
  @override
  final Iterable<Type> types = const [SalaNova, _$SalaNova];

  @override
  final String wireName = r'SalaNova';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SalaNova object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    if (object.uso != null) {
      yield r'uso';
      yield serializers.serialize(
        object.uso,
        specifiedType: const FullType(SalaNovaUsoEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SalaNova object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SalaNovaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
            specifiedType: const FullType(SalaNovaUsoEnum),
          ) as SalaNovaUsoEnum;
          result.uso = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SalaNova deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SalaNovaBuilder();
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

class SalaNovaUsoEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'diario')
  static const SalaNovaUsoEnum diario = _$salaNovaUsoEnum_diario;
  @BuiltValueEnumConst(wireName: r'eventual')
  static const SalaNovaUsoEnum eventual = _$salaNovaUsoEnum_eventual;

  static Serializer<SalaNovaUsoEnum> get serializer => _$salaNovaUsoEnumSerializer;

  const SalaNovaUsoEnum._(String name): super(name);

  static BuiltSet<SalaNovaUsoEnum> get values => _$salaNovaUsoEnumValues;
  static SalaNovaUsoEnum valueOf(String name) => _$salaNovaUsoEnumValueOf(name);
}

