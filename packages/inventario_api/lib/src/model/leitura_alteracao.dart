//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'leitura_alteracao.g.dart';

/// Correção de um bem já registrado (admin e gestor). Só vão os campos que mudam. codigo vazio (\"\") tira a plaqueta: o bem passa a ser sem plaqueta.
///
/// Properties:
/// * [categoria] 
/// * [codigo] 
/// * [estado] 
/// * [descricao] 
/// * [fotoId] 
@BuiltValue()
abstract class LeituraAlteracao implements Built<LeituraAlteracao, LeituraAlteracaoBuilder> {
  @BuiltValueField(wireName: r'categoria')
  LeituraAlteracaoCategoriaEnum? get categoria;
  // enum categoriaEnum {  cadeira,  mesa,  armario,  arquivo,  gaveteiro,  estante,  cpu,  monitor,  notebook,  impressora,  ar_condicionado,  telefone,  projetor_tv,  eletrodomestico,  outros,  };

  @BuiltValueField(wireName: r'codigo')
  String? get codigo;

  @BuiltValueField(wireName: r'estado')
  LeituraAlteracaoEstadoEnum? get estado;
  // enum estadoEnum {  bom,  regular,  ruim,  inservivel,  };

  @BuiltValueField(wireName: r'descricao')
  String? get descricao;

  @BuiltValueField(wireName: r'foto_id')
  String? get fotoId;

  LeituraAlteracao._();

  factory LeituraAlteracao([void updates(LeituraAlteracaoBuilder b)]) = _$LeituraAlteracao;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LeituraAlteracaoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LeituraAlteracao> get serializer => _$LeituraAlteracaoSerializer();
}

class _$LeituraAlteracaoSerializer implements PrimitiveSerializer<LeituraAlteracao> {
  @override
  final Iterable<Type> types = const [LeituraAlteracao, _$LeituraAlteracao];

  @override
  final String wireName = r'LeituraAlteracao';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LeituraAlteracao object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.categoria != null) {
      yield r'categoria';
      yield serializers.serialize(
        object.categoria,
        specifiedType: const FullType.nullable(LeituraAlteracaoCategoriaEnum),
      );
    }
    if (object.codigo != null) {
      yield r'codigo';
      yield serializers.serialize(
        object.codigo,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.estado != null) {
      yield r'estado';
      yield serializers.serialize(
        object.estado,
        specifiedType: const FullType.nullable(LeituraAlteracaoEstadoEnum),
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
  }

  @override
  Object serialize(
    Serializers serializers,
    LeituraAlteracao object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LeituraAlteracaoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'categoria':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(LeituraAlteracaoCategoriaEnum),
          ) as LeituraAlteracaoCategoriaEnum?;
          if (valueDes == null) continue;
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
        case r'estado':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(LeituraAlteracaoEstadoEnum),
          ) as LeituraAlteracaoEstadoEnum?;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LeituraAlteracao deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LeituraAlteracaoBuilder();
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

class LeituraAlteracaoCategoriaEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'cadeira')
  static const LeituraAlteracaoCategoriaEnum cadeira = _$leituraAlteracaoCategoriaEnum_cadeira;
  @BuiltValueEnumConst(wireName: r'mesa')
  static const LeituraAlteracaoCategoriaEnum mesa = _$leituraAlteracaoCategoriaEnum_mesa;
  @BuiltValueEnumConst(wireName: r'armario')
  static const LeituraAlteracaoCategoriaEnum armario = _$leituraAlteracaoCategoriaEnum_armario;
  @BuiltValueEnumConst(wireName: r'arquivo')
  static const LeituraAlteracaoCategoriaEnum arquivo = _$leituraAlteracaoCategoriaEnum_arquivo;
  @BuiltValueEnumConst(wireName: r'gaveteiro')
  static const LeituraAlteracaoCategoriaEnum gaveteiro = _$leituraAlteracaoCategoriaEnum_gaveteiro;
  @BuiltValueEnumConst(wireName: r'estante')
  static const LeituraAlteracaoCategoriaEnum estante = _$leituraAlteracaoCategoriaEnum_estante;
  @BuiltValueEnumConst(wireName: r'cpu')
  static const LeituraAlteracaoCategoriaEnum cpu = _$leituraAlteracaoCategoriaEnum_cpu;
  @BuiltValueEnumConst(wireName: r'monitor')
  static const LeituraAlteracaoCategoriaEnum monitor = _$leituraAlteracaoCategoriaEnum_monitor;
  @BuiltValueEnumConst(wireName: r'notebook')
  static const LeituraAlteracaoCategoriaEnum notebook = _$leituraAlteracaoCategoriaEnum_notebook;
  @BuiltValueEnumConst(wireName: r'impressora')
  static const LeituraAlteracaoCategoriaEnum impressora = _$leituraAlteracaoCategoriaEnum_impressora;
  @BuiltValueEnumConst(wireName: r'ar_condicionado')
  static const LeituraAlteracaoCategoriaEnum arCondicionado = _$leituraAlteracaoCategoriaEnum_arCondicionado;
  @BuiltValueEnumConst(wireName: r'telefone')
  static const LeituraAlteracaoCategoriaEnum telefone = _$leituraAlteracaoCategoriaEnum_telefone;
  @BuiltValueEnumConst(wireName: r'projetor_tv')
  static const LeituraAlteracaoCategoriaEnum projetorTv = _$leituraAlteracaoCategoriaEnum_projetorTv;
  @BuiltValueEnumConst(wireName: r'eletrodomestico')
  static const LeituraAlteracaoCategoriaEnum eletrodomestico = _$leituraAlteracaoCategoriaEnum_eletrodomestico;
  @BuiltValueEnumConst(wireName: r'outros')
  static const LeituraAlteracaoCategoriaEnum outros = _$leituraAlteracaoCategoriaEnum_outros;

  static Serializer<LeituraAlteracaoCategoriaEnum> get serializer => _$leituraAlteracaoCategoriaEnumSerializer;

  const LeituraAlteracaoCategoriaEnum._(String name): super(name);

  static BuiltSet<LeituraAlteracaoCategoriaEnum> get values => _$leituraAlteracaoCategoriaEnumValues;
  static LeituraAlteracaoCategoriaEnum valueOf(String name) => _$leituraAlteracaoCategoriaEnumValueOf(name);
}

class LeituraAlteracaoEstadoEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'bom')
  static const LeituraAlteracaoEstadoEnum bom = _$leituraAlteracaoEstadoEnum_bom;
  @BuiltValueEnumConst(wireName: r'regular')
  static const LeituraAlteracaoEstadoEnum regular = _$leituraAlteracaoEstadoEnum_regular;
  @BuiltValueEnumConst(wireName: r'ruim')
  static const LeituraAlteracaoEstadoEnum ruim = _$leituraAlteracaoEstadoEnum_ruim;
  @BuiltValueEnumConst(wireName: r'inservivel')
  static const LeituraAlteracaoEstadoEnum inservivel = _$leituraAlteracaoEstadoEnum_inservivel;

  static Serializer<LeituraAlteracaoEstadoEnum> get serializer => _$leituraAlteracaoEstadoEnumSerializer;

  const LeituraAlteracaoEstadoEnum._(String name): super(name);

  static BuiltSet<LeituraAlteracaoEstadoEnum> get values => _$leituraAlteracaoEstadoEnumValues;
  static LeituraAlteracaoEstadoEnum valueOf(String name) => _$leituraAlteracaoEstadoEnumValueOf(name);
}

