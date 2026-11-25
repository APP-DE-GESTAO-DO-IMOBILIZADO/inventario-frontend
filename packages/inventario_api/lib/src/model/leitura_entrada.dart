//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'leitura_entrada.g.dart';

/// LeituraEntrada
///
/// Properties:
/// * [id] - UUID gerado no celular (gravado em minúsculas)
/// * [salaId] 
/// * [categoria] 
/// * [codigo] 
/// * [propriedade] 
/// * [estado] 
/// * [descricao] 
/// * [fotoId] 
/// * [registradoEm] 
@BuiltValue()
abstract class LeituraEntrada implements Built<LeituraEntrada, LeituraEntradaBuilder> {
  /// UUID gerado no celular (gravado em minúsculas)
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'sala_id')
  String get salaId;

  @BuiltValueField(wireName: r'categoria')
  LeituraEntradaCategoriaEnum get categoria;
  // enum categoriaEnum {  cadeira,  mesa,  armario,  arquivo,  gaveteiro,  estante,  cpu,  monitor,  notebook,  impressora,  ar_condicionado,  telefone,  projetor_tv,  eletrodomestico,  outros,  };

  @BuiltValueField(wireName: r'codigo')
  String? get codigo;

  @BuiltValueField(wireName: r'propriedade')
  LeituraEntradaPropriedadeEnum? get propriedade;
  // enum propriedadeEnum {  propria,  terceiro,  nao_patrimoniado,  };

  @BuiltValueField(wireName: r'estado')
  LeituraEntradaEstadoEnum? get estado;
  // enum estadoEnum {  bom,  regular,  ruim,  inservivel,  };

  @BuiltValueField(wireName: r'descricao')
  String? get descricao;

  @BuiltValueField(wireName: r'foto_id')
  String? get fotoId;

  @BuiltValueField(wireName: r'registrado_em')
  DateTime get registradoEm;

  LeituraEntrada._();

  factory LeituraEntrada([void updates(LeituraEntradaBuilder b)]) = _$LeituraEntrada;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LeituraEntradaBuilder b) => b
      ..propriedade = const LeituraEntradaPropriedadeEnum._('propria');

  @BuiltValueSerializer(custom: true)
  static Serializer<LeituraEntrada> get serializer => _$LeituraEntradaSerializer();
}

class _$LeituraEntradaSerializer implements PrimitiveSerializer<LeituraEntrada> {
  @override
  final Iterable<Type> types = const [LeituraEntrada, _$LeituraEntrada];

  @override
  final String wireName = r'LeituraEntrada';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LeituraEntrada object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'sala_id';
    yield serializers.serialize(
      object.salaId,
      specifiedType: const FullType(String),
    );
    yield r'categoria';
    yield serializers.serialize(
      object.categoria,
      specifiedType: const FullType(LeituraEntradaCategoriaEnum),
    );
    if (object.codigo != null) {
      yield r'codigo';
      yield serializers.serialize(
        object.codigo,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.propriedade != null) {
      yield r'propriedade';
      yield serializers.serialize(
        object.propriedade,
        specifiedType: const FullType(LeituraEntradaPropriedadeEnum),
      );
    }
    if (object.estado != null) {
      yield r'estado';
      yield serializers.serialize(
        object.estado,
        specifiedType: const FullType.nullable(LeituraEntradaEstadoEnum),
      );
    }
    if (object.descricao != null) {
      yield r'descricao';
      yield serializers.serialize(
        object.descricao,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.fotoId != null) {
      yield r'foto_id';
      yield serializers.serialize(
        object.fotoId,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'registrado_em';
    yield serializers.serialize(
      object.registradoEm,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LeituraEntrada object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LeituraEntradaBuilder result,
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
        case r'sala_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.salaId = valueDes;
          break;
        case r'categoria':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LeituraEntradaCategoriaEnum),
          ) as LeituraEntradaCategoriaEnum;
          result.categoria = valueDes;
          break;
        case r'codigo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.codigo = valueDes;
          break;
        case r'propriedade':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LeituraEntradaPropriedadeEnum),
          ) as LeituraEntradaPropriedadeEnum;
          result.propriedade = valueDes;
          break;
        case r'estado':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(LeituraEntradaEstadoEnum),
          ) as LeituraEntradaEstadoEnum?;
          if (valueDes == null) continue;
          result.estado = valueDes;
          break;
        case r'descricao':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.descricao = valueDes;
          break;
        case r'foto_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.fotoId = valueDes;
          break;
        case r'registrado_em':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.registradoEm = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LeituraEntrada deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LeituraEntradaBuilder();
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

class LeituraEntradaCategoriaEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'cadeira')
  static const LeituraEntradaCategoriaEnum cadeira = _$leituraEntradaCategoriaEnum_cadeira;
  @BuiltValueEnumConst(wireName: r'mesa')
  static const LeituraEntradaCategoriaEnum mesa = _$leituraEntradaCategoriaEnum_mesa;
  @BuiltValueEnumConst(wireName: r'armario')
  static const LeituraEntradaCategoriaEnum armario = _$leituraEntradaCategoriaEnum_armario;
  @BuiltValueEnumConst(wireName: r'arquivo')
  static const LeituraEntradaCategoriaEnum arquivo = _$leituraEntradaCategoriaEnum_arquivo;
  @BuiltValueEnumConst(wireName: r'gaveteiro')
  static const LeituraEntradaCategoriaEnum gaveteiro = _$leituraEntradaCategoriaEnum_gaveteiro;
  @BuiltValueEnumConst(wireName: r'estante')
  static const LeituraEntradaCategoriaEnum estante = _$leituraEntradaCategoriaEnum_estante;
  @BuiltValueEnumConst(wireName: r'cpu')
  static const LeituraEntradaCategoriaEnum cpu = _$leituraEntradaCategoriaEnum_cpu;
  @BuiltValueEnumConst(wireName: r'monitor')
  static const LeituraEntradaCategoriaEnum monitor = _$leituraEntradaCategoriaEnum_monitor;
  @BuiltValueEnumConst(wireName: r'notebook')
  static const LeituraEntradaCategoriaEnum notebook = _$leituraEntradaCategoriaEnum_notebook;
  @BuiltValueEnumConst(wireName: r'impressora')
  static const LeituraEntradaCategoriaEnum impressora = _$leituraEntradaCategoriaEnum_impressora;
  @BuiltValueEnumConst(wireName: r'ar_condicionado')
  static const LeituraEntradaCategoriaEnum arCondicionado = _$leituraEntradaCategoriaEnum_arCondicionado;
  @BuiltValueEnumConst(wireName: r'telefone')
  static const LeituraEntradaCategoriaEnum telefone = _$leituraEntradaCategoriaEnum_telefone;
  @BuiltValueEnumConst(wireName: r'projetor_tv')
  static const LeituraEntradaCategoriaEnum projetorTv = _$leituraEntradaCategoriaEnum_projetorTv;
  @BuiltValueEnumConst(wireName: r'eletrodomestico')
  static const LeituraEntradaCategoriaEnum eletrodomestico = _$leituraEntradaCategoriaEnum_eletrodomestico;
  @BuiltValueEnumConst(wireName: r'outros')
  static const LeituraEntradaCategoriaEnum outros = _$leituraEntradaCategoriaEnum_outros;

  static Serializer<LeituraEntradaCategoriaEnum> get serializer => _$leituraEntradaCategoriaEnumSerializer;

  const LeituraEntradaCategoriaEnum._(String name): super(name);

  static BuiltSet<LeituraEntradaCategoriaEnum> get values => _$leituraEntradaCategoriaEnumValues;
  static LeituraEntradaCategoriaEnum valueOf(String name) => _$leituraEntradaCategoriaEnumValueOf(name);
}

class LeituraEntradaPropriedadeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'propria')
  static const LeituraEntradaPropriedadeEnum propria = _$leituraEntradaPropriedadeEnum_propria;
  @BuiltValueEnumConst(wireName: r'terceiro')
  static const LeituraEntradaPropriedadeEnum terceiro = _$leituraEntradaPropriedadeEnum_terceiro;
  @BuiltValueEnumConst(wireName: r'nao_patrimoniado')
  static const LeituraEntradaPropriedadeEnum naoPatrimoniado = _$leituraEntradaPropriedadeEnum_naoPatrimoniado;

  static Serializer<LeituraEntradaPropriedadeEnum> get serializer => _$leituraEntradaPropriedadeEnumSerializer;

  const LeituraEntradaPropriedadeEnum._(String name): super(name);

  static BuiltSet<LeituraEntradaPropriedadeEnum> get values => _$leituraEntradaPropriedadeEnumValues;
  static LeituraEntradaPropriedadeEnum valueOf(String name) => _$leituraEntradaPropriedadeEnumValueOf(name);
}

class LeituraEntradaEstadoEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'bom')
  static const LeituraEntradaEstadoEnum bom = _$leituraEntradaEstadoEnum_bom;
  @BuiltValueEnumConst(wireName: r'regular')
  static const LeituraEntradaEstadoEnum regular = _$leituraEntradaEstadoEnum_regular;
  @BuiltValueEnumConst(wireName: r'ruim')
  static const LeituraEntradaEstadoEnum ruim = _$leituraEntradaEstadoEnum_ruim;
  @BuiltValueEnumConst(wireName: r'inservivel')
  static const LeituraEntradaEstadoEnum inservivel = _$leituraEntradaEstadoEnum_inservivel;

  static Serializer<LeituraEntradaEstadoEnum> get serializer => _$leituraEntradaEstadoEnumSerializer;

  const LeituraEntradaEstadoEnum._(String name): super(name);

  static BuiltSet<LeituraEntradaEstadoEnum> get values => _$leituraEntradaEstadoEnumValues;
  static LeituraEntradaEstadoEnum valueOf(String name) => _$leituraEntradaEstadoEnumValueOf(name);
}

