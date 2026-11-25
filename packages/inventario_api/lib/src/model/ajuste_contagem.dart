//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ajuste_contagem.g.dart';

/// AjusteContagem
///
/// Properties:
/// * [categoria] 
/// * [quantidade] 
/// * [motivo] 
@BuiltValue()
abstract class AjusteContagem implements Built<AjusteContagem, AjusteContagemBuilder> {
  @BuiltValueField(wireName: r'categoria')
  AjusteContagemCategoriaEnum get categoria;
  // enum categoriaEnum {  cadeira,  mesa,  armario,  arquivo,  gaveteiro,  estante,  cpu,  monitor,  notebook,  impressora,  ar_condicionado,  telefone,  projetor_tv,  eletrodomestico,  outros,  };

  @BuiltValueField(wireName: r'quantidade')
  int get quantidade;

  @BuiltValueField(wireName: r'motivo')
  String get motivo;

  AjusteContagem._();

  factory AjusteContagem([void updates(AjusteContagemBuilder b)]) = _$AjusteContagem;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AjusteContagemBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AjusteContagem> get serializer => _$AjusteContagemSerializer();
}

class _$AjusteContagemSerializer implements PrimitiveSerializer<AjusteContagem> {
  @override
  final Iterable<Type> types = const [AjusteContagem, _$AjusteContagem];

  @override
  final String wireName = r'AjusteContagem';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AjusteContagem object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'categoria';
    yield serializers.serialize(
      object.categoria,
      specifiedType: const FullType(AjusteContagemCategoriaEnum),
    );
    yield r'quantidade';
    yield serializers.serialize(
      object.quantidade,
      specifiedType: const FullType(int),
    );
    yield r'motivo';
    yield serializers.serialize(
      object.motivo,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AjusteContagem object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AjusteContagemBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'categoria':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AjusteContagemCategoriaEnum),
          ) as AjusteContagemCategoriaEnum;
          result.categoria = valueDes;
          break;
        case r'quantidade':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.quantidade = valueDes;
          break;
        case r'motivo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.motivo = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AjusteContagem deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AjusteContagemBuilder();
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

class AjusteContagemCategoriaEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'cadeira')
  static const AjusteContagemCategoriaEnum cadeira = _$ajusteContagemCategoriaEnum_cadeira;
  @BuiltValueEnumConst(wireName: r'mesa')
  static const AjusteContagemCategoriaEnum mesa = _$ajusteContagemCategoriaEnum_mesa;
  @BuiltValueEnumConst(wireName: r'armario')
  static const AjusteContagemCategoriaEnum armario = _$ajusteContagemCategoriaEnum_armario;
  @BuiltValueEnumConst(wireName: r'arquivo')
  static const AjusteContagemCategoriaEnum arquivo = _$ajusteContagemCategoriaEnum_arquivo;
  @BuiltValueEnumConst(wireName: r'gaveteiro')
  static const AjusteContagemCategoriaEnum gaveteiro = _$ajusteContagemCategoriaEnum_gaveteiro;
  @BuiltValueEnumConst(wireName: r'estante')
  static const AjusteContagemCategoriaEnum estante = _$ajusteContagemCategoriaEnum_estante;
  @BuiltValueEnumConst(wireName: r'cpu')
  static const AjusteContagemCategoriaEnum cpu = _$ajusteContagemCategoriaEnum_cpu;
  @BuiltValueEnumConst(wireName: r'monitor')
  static const AjusteContagemCategoriaEnum monitor = _$ajusteContagemCategoriaEnum_monitor;
  @BuiltValueEnumConst(wireName: r'notebook')
  static const AjusteContagemCategoriaEnum notebook = _$ajusteContagemCategoriaEnum_notebook;
  @BuiltValueEnumConst(wireName: r'impressora')
  static const AjusteContagemCategoriaEnum impressora = _$ajusteContagemCategoriaEnum_impressora;
  @BuiltValueEnumConst(wireName: r'ar_condicionado')
  static const AjusteContagemCategoriaEnum arCondicionado = _$ajusteContagemCategoriaEnum_arCondicionado;
  @BuiltValueEnumConst(wireName: r'telefone')
  static const AjusteContagemCategoriaEnum telefone = _$ajusteContagemCategoriaEnum_telefone;
  @BuiltValueEnumConst(wireName: r'projetor_tv')
  static const AjusteContagemCategoriaEnum projetorTv = _$ajusteContagemCategoriaEnum_projetorTv;
  @BuiltValueEnumConst(wireName: r'eletrodomestico')
  static const AjusteContagemCategoriaEnum eletrodomestico = _$ajusteContagemCategoriaEnum_eletrodomestico;
  @BuiltValueEnumConst(wireName: r'outros')
  static const AjusteContagemCategoriaEnum outros = _$ajusteContagemCategoriaEnum_outros;

  static Serializer<AjusteContagemCategoriaEnum> get serializer => _$ajusteContagemCategoriaEnumSerializer;

  const AjusteContagemCategoriaEnum._(String name): super(name);

  static BuiltSet<AjusteContagemCategoriaEnum> get values => _$ajusteContagemCategoriaEnumValues;
  static AjusteContagemCategoriaEnum valueOf(String name) => _$ajusteContagemCategoriaEnumValueOf(name);
}

