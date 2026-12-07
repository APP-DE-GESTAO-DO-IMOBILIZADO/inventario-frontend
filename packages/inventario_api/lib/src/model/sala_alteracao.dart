//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sala_alteracao.g.dart';

/// SalaAlteracao
///
/// Properties:
/// * [nome] 
/// * [uso] 
/// * [ativo] 
@BuiltValue()
abstract class SalaAlteracao implements Built<SalaAlteracao, SalaAlteracaoBuilder> {
  @BuiltValueField(wireName: r'nome')
  String? get nome;

  @BuiltValueField(wireName: r'uso')
  SalaAlteracaoUsoEnum? get uso;
  // enum usoEnum {  diario,  eventual,  };

  @BuiltValueField(wireName: r'ativo')
  bool? get ativo;

  SalaAlteracao._();

  factory SalaAlteracao([void updates(SalaAlteracaoBuilder b)]) = _$SalaAlteracao;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SalaAlteracaoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SalaAlteracao> get serializer => _$SalaAlteracaoSerializer();
}

class _$SalaAlteracaoSerializer implements PrimitiveSerializer<SalaAlteracao> {
  @override
  final Iterable<Type> types = const [SalaAlteracao, _$SalaAlteracao];

  @override
  final String wireName = r'SalaAlteracao';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SalaAlteracao object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.nome != null) {
      yield r'nome';
      yield serializers.serialize(
        object.nome,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.uso != null) {
      yield r'uso';
      yield serializers.serialize(
        object.uso,
        specifiedType: const FullType.nullable(SalaAlteracaoUsoEnum),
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
    SalaAlteracao object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SalaAlteracaoBuilder result,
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
        case r'uso':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SalaAlteracaoUsoEnum),
          ) as SalaAlteracaoUsoEnum?;
          if (valueDes == null) continue;
          result.uso = valueDes;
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
  SalaAlteracao deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SalaAlteracaoBuilder();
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

class SalaAlteracaoUsoEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'diario')
  static const SalaAlteracaoUsoEnum diario = _$salaAlteracaoUsoEnum_diario;
  @BuiltValueEnumConst(wireName: r'eventual')
  static const SalaAlteracaoUsoEnum eventual = _$salaAlteracaoUsoEnum_eventual;

  static Serializer<SalaAlteracaoUsoEnum> get serializer => _$salaAlteracaoUsoEnumSerializer;

  const SalaAlteracaoUsoEnum._(String name): super(name);

  static BuiltSet<SalaAlteracaoUsoEnum> get values => _$salaAlteracaoUsoEnumValues;
  static SalaAlteracaoUsoEnum valueOf(String name) => _$salaAlteracaoUsoEnumValueOf(name);
}

