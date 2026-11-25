//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'categoria_info.g.dart';

/// CategoriaInfo
///
/// Properties:
/// * [categoria] 
/// * [regra] 
@BuiltValue()
abstract class CategoriaInfo implements Built<CategoriaInfo, CategoriaInfoBuilder> {
  @BuiltValueField(wireName: r'categoria')
  CategoriaInfoCategoriaEnum get categoria;
  // enum categoriaEnum {  cadeira,  mesa,  armario,  arquivo,  gaveteiro,  estante,  cpu,  monitor,  notebook,  impressora,  ar_condicionado,  telefone,  projetor_tv,  eletrodomestico,  outros,  };

  @BuiltValueField(wireName: r'regra')
  String get regra;

  CategoriaInfo._();

  factory CategoriaInfo([void updates(CategoriaInfoBuilder b)]) = _$CategoriaInfo;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CategoriaInfoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CategoriaInfo> get serializer => _$CategoriaInfoSerializer();
}

class _$CategoriaInfoSerializer implements PrimitiveSerializer<CategoriaInfo> {
  @override
  final Iterable<Type> types = const [CategoriaInfo, _$CategoriaInfo];

  @override
  final String wireName = r'CategoriaInfo';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CategoriaInfo object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'categoria';
    yield serializers.serialize(
      object.categoria,
      specifiedType: const FullType(CategoriaInfoCategoriaEnum),
    );
    yield r'regra';
    yield serializers.serialize(
      object.regra,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CategoriaInfo object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CategoriaInfoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'categoria':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CategoriaInfoCategoriaEnum),
          ) as CategoriaInfoCategoriaEnum;
          result.categoria = valueDes;
          break;
        case r'regra':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.regra = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CategoriaInfo deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CategoriaInfoBuilder();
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

class CategoriaInfoCategoriaEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'cadeira')
  static const CategoriaInfoCategoriaEnum cadeira = _$categoriaInfoCategoriaEnum_cadeira;
  @BuiltValueEnumConst(wireName: r'mesa')
  static const CategoriaInfoCategoriaEnum mesa = _$categoriaInfoCategoriaEnum_mesa;
  @BuiltValueEnumConst(wireName: r'armario')
  static const CategoriaInfoCategoriaEnum armario = _$categoriaInfoCategoriaEnum_armario;
  @BuiltValueEnumConst(wireName: r'arquivo')
  static const CategoriaInfoCategoriaEnum arquivo = _$categoriaInfoCategoriaEnum_arquivo;
  @BuiltValueEnumConst(wireName: r'gaveteiro')
  static const CategoriaInfoCategoriaEnum gaveteiro = _$categoriaInfoCategoriaEnum_gaveteiro;
  @BuiltValueEnumConst(wireName: r'estante')
  static const CategoriaInfoCategoriaEnum estante = _$categoriaInfoCategoriaEnum_estante;
  @BuiltValueEnumConst(wireName: r'cpu')
  static const CategoriaInfoCategoriaEnum cpu = _$categoriaInfoCategoriaEnum_cpu;
  @BuiltValueEnumConst(wireName: r'monitor')
  static const CategoriaInfoCategoriaEnum monitor = _$categoriaInfoCategoriaEnum_monitor;
  @BuiltValueEnumConst(wireName: r'notebook')
  static const CategoriaInfoCategoriaEnum notebook = _$categoriaInfoCategoriaEnum_notebook;
  @BuiltValueEnumConst(wireName: r'impressora')
  static const CategoriaInfoCategoriaEnum impressora = _$categoriaInfoCategoriaEnum_impressora;
  @BuiltValueEnumConst(wireName: r'ar_condicionado')
  static const CategoriaInfoCategoriaEnum arCondicionado = _$categoriaInfoCategoriaEnum_arCondicionado;
  @BuiltValueEnumConst(wireName: r'telefone')
  static const CategoriaInfoCategoriaEnum telefone = _$categoriaInfoCategoriaEnum_telefone;
  @BuiltValueEnumConst(wireName: r'projetor_tv')
  static const CategoriaInfoCategoriaEnum projetorTv = _$categoriaInfoCategoriaEnum_projetorTv;
  @BuiltValueEnumConst(wireName: r'eletrodomestico')
  static const CategoriaInfoCategoriaEnum eletrodomestico = _$categoriaInfoCategoriaEnum_eletrodomestico;
  @BuiltValueEnumConst(wireName: r'outros')
  static const CategoriaInfoCategoriaEnum outros = _$categoriaInfoCategoriaEnum_outros;

  static Serializer<CategoriaInfoCategoriaEnum> get serializer => _$categoriaInfoCategoriaEnumSerializer;

  const CategoriaInfoCategoriaEnum._(String name): super(name);

  static BuiltSet<CategoriaInfoCategoriaEnum> get values => _$categoriaInfoCategoriaEnumValues;
  static CategoriaInfoCategoriaEnum valueOf(String name) => _$categoriaInfoCategoriaEnumValueOf(name);
}

