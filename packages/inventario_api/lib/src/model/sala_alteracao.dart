//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sala_alteracao.g.dart';

/// SalaAlteracao
///
/// Properties:
/// * [nome] 
/// * [ativo] 
@BuiltValue()
abstract class SalaAlteracao implements Built<SalaAlteracao, SalaAlteracaoBuilder> {
  @BuiltValueField(wireName: r'nome')
  String? get nome;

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

