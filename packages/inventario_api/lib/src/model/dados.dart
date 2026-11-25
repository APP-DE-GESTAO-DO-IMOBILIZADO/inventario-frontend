//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:inventario_api/src/model/contagem_manual.dart';
import 'package:inventario_api/src/model/contagem_revisada_ia.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/any_of.dart';

part 'dados.g.dart';

/// Dados
///
/// Properties:
/// * [contagem] 
/// * [analiseId] 
/// * [confirmadas] 
/// * [motivos] 
@BuiltValue()
abstract class Dados implements Built<Dados, DadosBuilder> {
  /// Any Of [ContagemManual], [ContagemRevisadaIA]
  AnyOf get anyOf;

  Dados._();

  factory Dados([void updates(DadosBuilder b)]) = _$Dados;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DadosBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Dados> get serializer => _$DadosSerializer();
}

class _$DadosSerializer implements PrimitiveSerializer<Dados> {
  @override
  final Iterable<Type> types = const [Dados, _$Dados];

  @override
  final String wireName = r'Dados';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Dados object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    Dados object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final anyOf = object.anyOf;
    return serializers.serialize(anyOf, specifiedType: FullType(AnyOf, anyOf.valueTypes.map((type) => FullType(type)).toList()))!;
  }

  @override
  Dados deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DadosBuilder();
    Object? anyOfDataSrc;
    final targetType = const FullType(AnyOf, [FullType(ContagemManual), FullType(ContagemRevisadaIA), ]);
    anyOfDataSrc = serialized;
    result.anyOf = serializers.deserialize(anyOfDataSrc, specifiedType: targetType) as AnyOf;
    return result.build();
  }
}

class DadosConfirmadasEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'cadeira')
  static const DadosConfirmadasEnum cadeira = _$dadosConfirmadasEnum_cadeira;
  @BuiltValueEnumConst(wireName: r'mesa')
  static const DadosConfirmadasEnum mesa = _$dadosConfirmadasEnum_mesa;
  @BuiltValueEnumConst(wireName: r'armario')
  static const DadosConfirmadasEnum armario = _$dadosConfirmadasEnum_armario;
  @BuiltValueEnumConst(wireName: r'arquivo')
  static const DadosConfirmadasEnum arquivo = _$dadosConfirmadasEnum_arquivo;
  @BuiltValueEnumConst(wireName: r'gaveteiro')
  static const DadosConfirmadasEnum gaveteiro = _$dadosConfirmadasEnum_gaveteiro;
  @BuiltValueEnumConst(wireName: r'estante')
  static const DadosConfirmadasEnum estante = _$dadosConfirmadasEnum_estante;
  @BuiltValueEnumConst(wireName: r'cpu')
  static const DadosConfirmadasEnum cpu = _$dadosConfirmadasEnum_cpu;
  @BuiltValueEnumConst(wireName: r'monitor')
  static const DadosConfirmadasEnum monitor = _$dadosConfirmadasEnum_monitor;
  @BuiltValueEnumConst(wireName: r'notebook')
  static const DadosConfirmadasEnum notebook = _$dadosConfirmadasEnum_notebook;
  @BuiltValueEnumConst(wireName: r'impressora')
  static const DadosConfirmadasEnum impressora = _$dadosConfirmadasEnum_impressora;
  @BuiltValueEnumConst(wireName: r'ar_condicionado')
  static const DadosConfirmadasEnum arCondicionado = _$dadosConfirmadasEnum_arCondicionado;
  @BuiltValueEnumConst(wireName: r'telefone')
  static const DadosConfirmadasEnum telefone = _$dadosConfirmadasEnum_telefone;
  @BuiltValueEnumConst(wireName: r'projetor_tv')
  static const DadosConfirmadasEnum projetorTv = _$dadosConfirmadasEnum_projetorTv;
  @BuiltValueEnumConst(wireName: r'eletrodomestico')
  static const DadosConfirmadasEnum eletrodomestico = _$dadosConfirmadasEnum_eletrodomestico;
  @BuiltValueEnumConst(wireName: r'outros')
  static const DadosConfirmadasEnum outros = _$dadosConfirmadasEnum_outros;

  static Serializer<DadosConfirmadasEnum> get serializer => _$dadosConfirmadasEnumSerializer;

  const DadosConfirmadasEnum._(String name): super(name);

  static BuiltSet<DadosConfirmadasEnum> get values => _$dadosConfirmadasEnumValues;
  static DadosConfirmadasEnum valueOf(String name) => _$dadosConfirmadasEnumValueOf(name);
}

