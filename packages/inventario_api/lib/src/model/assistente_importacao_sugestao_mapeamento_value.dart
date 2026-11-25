//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'dart:core';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/any_of.dart';

part 'assistente_importacao_sugestao_mapeamento_value.g.dart';

/// AssistenteImportacaoSugestaoMapeamentoValue
@BuiltValue()
abstract class AssistenteImportacaoSugestaoMapeamentoValue implements Built<AssistenteImportacaoSugestaoMapeamentoValue, AssistenteImportacaoSugestaoMapeamentoValueBuilder> {
  /// Any Of [String]
  AnyOf get anyOf;

  AssistenteImportacaoSugestaoMapeamentoValue._();

  factory AssistenteImportacaoSugestaoMapeamentoValue([void updates(AssistenteImportacaoSugestaoMapeamentoValueBuilder b)]) = _$AssistenteImportacaoSugestaoMapeamentoValue;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AssistenteImportacaoSugestaoMapeamentoValueBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AssistenteImportacaoSugestaoMapeamentoValue> get serializer => _$AssistenteImportacaoSugestaoMapeamentoValueSerializer();
}

class _$AssistenteImportacaoSugestaoMapeamentoValueSerializer implements PrimitiveSerializer<AssistenteImportacaoSugestaoMapeamentoValue> {
  @override
  final Iterable<Type> types = const [AssistenteImportacaoSugestaoMapeamentoValue, _$AssistenteImportacaoSugestaoMapeamentoValue];

  @override
  final String wireName = r'AssistenteImportacaoSugestaoMapeamentoValue';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AssistenteImportacaoSugestaoMapeamentoValue object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    AssistenteImportacaoSugestaoMapeamentoValue object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final anyOf = object.anyOf;
    return serializers.serialize(anyOf, specifiedType: FullType(AnyOf, anyOf.valueTypes.map((type) => FullType(type)).toList()))!;
  }

  @override
  AssistenteImportacaoSugestaoMapeamentoValue deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AssistenteImportacaoSugestaoMapeamentoValueBuilder();
    Object? anyOfDataSrc;
    final targetType = const FullType(AnyOf, [FullType.nullable(String), ]);
    anyOfDataSrc = serialized;
    result.anyOf = serializers.deserialize(anyOfDataSrc, specifiedType: targetType) as AnyOf;
    return result.build();
  }
}

