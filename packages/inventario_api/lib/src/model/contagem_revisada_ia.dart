//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contagem_revisada_ia.g.dart';

/// Revisão da sugestão da IA (passo 4): cada categoria confirmada; ajuste com motivo.  A sugestão não vem do app: a API lê o resultado gravado da análise (analise_id).
///
/// Properties:
/// * [analiseId] 
/// * [contagem] 
/// * [confirmadas] 
/// * [motivos] 
@BuiltValue()
abstract class ContagemRevisadaIA implements Built<ContagemRevisadaIA, ContagemRevisadaIABuilder> {
  @BuiltValueField(wireName: r'analise_id')
  String get analiseId;

  @BuiltValueField(wireName: r'contagem')
  BuiltMap<String, int> get contagem;

  @BuiltValueField(wireName: r'confirmadas')
  BuiltList<ContagemRevisadaIAConfirmadasEnum> get confirmadas;
  // enum confirmadasEnum {  cadeira,  mesa,  armario,  arquivo,  gaveteiro,  estante,  cpu,  monitor,  notebook,  impressora,  ar_condicionado,  telefone,  projetor_tv,  eletrodomestico,  outros,  };

  @BuiltValueField(wireName: r'motivos')
  BuiltMap<String, String>? get motivos;

  ContagemRevisadaIA._();

  factory ContagemRevisadaIA([void updates(ContagemRevisadaIABuilder b)]) = _$ContagemRevisadaIA;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContagemRevisadaIABuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContagemRevisadaIA> get serializer => _$ContagemRevisadaIASerializer();
}

class _$ContagemRevisadaIASerializer implements PrimitiveSerializer<ContagemRevisadaIA> {
  @override
  final Iterable<Type> types = const [ContagemRevisadaIA, _$ContagemRevisadaIA];

  @override
  final String wireName = r'ContagemRevisadaIA';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContagemRevisadaIA object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'analise_id';
    yield serializers.serialize(
      object.analiseId,
      specifiedType: const FullType(String),
    );
    yield r'contagem';
    yield serializers.serialize(
      object.contagem,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
    );
    yield r'confirmadas';
    yield serializers.serialize(
      object.confirmadas,
      specifiedType: const FullType(BuiltList, [FullType(ContagemRevisadaIAConfirmadasEnum)]),
    );
    if (object.motivos != null) {
      yield r'motivos';
      yield serializers.serialize(
        object.motivos,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContagemRevisadaIA object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContagemRevisadaIABuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'analise_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.analiseId = valueDes;
          break;
        case r'contagem':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
          ) as BuiltMap<String, int>;
          result.contagem.replace(valueDes);
          break;
        case r'confirmadas':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ContagemRevisadaIAConfirmadasEnum)]),
          ) as BuiltList<ContagemRevisadaIAConfirmadasEnum>;
          result.confirmadas.replace(valueDes);
          break;
        case r'motivos':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(String)]),
          ) as BuiltMap<String, String>;
          result.motivos.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContagemRevisadaIA deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContagemRevisadaIABuilder();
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

class ContagemRevisadaIAConfirmadasEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'cadeira')
  static const ContagemRevisadaIAConfirmadasEnum cadeira = _$contagemRevisadaIAConfirmadasEnum_cadeira;
  @BuiltValueEnumConst(wireName: r'mesa')
  static const ContagemRevisadaIAConfirmadasEnum mesa = _$contagemRevisadaIAConfirmadasEnum_mesa;
  @BuiltValueEnumConst(wireName: r'armario')
  static const ContagemRevisadaIAConfirmadasEnum armario = _$contagemRevisadaIAConfirmadasEnum_armario;
  @BuiltValueEnumConst(wireName: r'arquivo')
  static const ContagemRevisadaIAConfirmadasEnum arquivo = _$contagemRevisadaIAConfirmadasEnum_arquivo;
  @BuiltValueEnumConst(wireName: r'gaveteiro')
  static const ContagemRevisadaIAConfirmadasEnum gaveteiro = _$contagemRevisadaIAConfirmadasEnum_gaveteiro;
  @BuiltValueEnumConst(wireName: r'estante')
  static const ContagemRevisadaIAConfirmadasEnum estante = _$contagemRevisadaIAConfirmadasEnum_estante;
  @BuiltValueEnumConst(wireName: r'cpu')
  static const ContagemRevisadaIAConfirmadasEnum cpu = _$contagemRevisadaIAConfirmadasEnum_cpu;
  @BuiltValueEnumConst(wireName: r'monitor')
  static const ContagemRevisadaIAConfirmadasEnum monitor = _$contagemRevisadaIAConfirmadasEnum_monitor;
  @BuiltValueEnumConst(wireName: r'notebook')
  static const ContagemRevisadaIAConfirmadasEnum notebook = _$contagemRevisadaIAConfirmadasEnum_notebook;
  @BuiltValueEnumConst(wireName: r'impressora')
  static const ContagemRevisadaIAConfirmadasEnum impressora = _$contagemRevisadaIAConfirmadasEnum_impressora;
  @BuiltValueEnumConst(wireName: r'ar_condicionado')
  static const ContagemRevisadaIAConfirmadasEnum arCondicionado = _$contagemRevisadaIAConfirmadasEnum_arCondicionado;
  @BuiltValueEnumConst(wireName: r'telefone')
  static const ContagemRevisadaIAConfirmadasEnum telefone = _$contagemRevisadaIAConfirmadasEnum_telefone;
  @BuiltValueEnumConst(wireName: r'projetor_tv')
  static const ContagemRevisadaIAConfirmadasEnum projetorTv = _$contagemRevisadaIAConfirmadasEnum_projetorTv;
  @BuiltValueEnumConst(wireName: r'eletrodomestico')
  static const ContagemRevisadaIAConfirmadasEnum eletrodomestico = _$contagemRevisadaIAConfirmadasEnum_eletrodomestico;
  @BuiltValueEnumConst(wireName: r'outros')
  static const ContagemRevisadaIAConfirmadasEnum outros = _$contagemRevisadaIAConfirmadasEnum_outros;

  static Serializer<ContagemRevisadaIAConfirmadasEnum> get serializer => _$contagemRevisadaIAConfirmadasEnumSerializer;

  const ContagemRevisadaIAConfirmadasEnum._(String name): super(name);

  static BuiltSet<ContagemRevisadaIAConfirmadasEnum> get values => _$contagemRevisadaIAConfirmadasEnumValues;
  static ContagemRevisadaIAConfirmadasEnum valueOf(String name) => _$contagemRevisadaIAConfirmadasEnumValueOf(name);
}

