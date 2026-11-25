//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bem_sugerido.g.dart';

/// BemSugerido
///
/// Properties:
/// * [categoria] 
/// * [quantidade] 
/// * [confianca] 
/// * [porSetor] 
/// * [descricao] 
@BuiltValue()
abstract class BemSugerido implements Built<BemSugerido, BemSugeridoBuilder> {
  @BuiltValueField(wireName: r'categoria')
  String get categoria;

  @BuiltValueField(wireName: r'quantidade')
  int get quantidade;

  @BuiltValueField(wireName: r'confianca')
  BemSugeridoConfiancaEnum get confianca;
  // enum confiancaEnum {  alta,  media,  baixa,  };

  @BuiltValueField(wireName: r'por_setor')
  JsonObject? get porSetor;

  @BuiltValueField(wireName: r'descricao')
  String? get descricao;

  BemSugerido._();

  factory BemSugerido([void updates(BemSugeridoBuilder b)]) = _$BemSugerido;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BemSugeridoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BemSugerido> get serializer => _$BemSugeridoSerializer();
}

class _$BemSugeridoSerializer implements PrimitiveSerializer<BemSugerido> {
  @override
  final Iterable<Type> types = const [BemSugerido, _$BemSugerido];

  @override
  final String wireName = r'BemSugerido';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BemSugerido object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'categoria';
    yield serializers.serialize(
      object.categoria,
      specifiedType: const FullType(String),
    );
    yield r'quantidade';
    yield serializers.serialize(
      object.quantidade,
      specifiedType: const FullType(int),
    );
    yield r'confianca';
    yield serializers.serialize(
      object.confianca,
      specifiedType: const FullType(BemSugeridoConfiancaEnum),
    );
    if (object.porSetor != null) {
      yield r'por_setor';
      yield serializers.serialize(
        object.porSetor,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.descricao != null) {
      yield r'descricao';
      yield serializers.serialize(
        object.descricao,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BemSugerido object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BemSugeridoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'categoria':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.categoria = valueDes;
          break;
        case r'quantidade':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.quantidade = valueDes;
          break;
        case r'confianca':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BemSugeridoConfiancaEnum),
          ) as BemSugeridoConfiancaEnum;
          result.confianca = valueDes;
          break;
        case r'por_setor':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.porSetor = valueDes;
          break;
        case r'descricao':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.descricao = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BemSugerido deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BemSugeridoBuilder();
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

class BemSugeridoConfiancaEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'alta')
  static const BemSugeridoConfiancaEnum alta = _$bemSugeridoConfiancaEnum_alta;
  @BuiltValueEnumConst(wireName: r'media')
  static const BemSugeridoConfiancaEnum media = _$bemSugeridoConfiancaEnum_media;
  @BuiltValueEnumConst(wireName: r'baixa')
  static const BemSugeridoConfiancaEnum baixa = _$bemSugeridoConfiancaEnum_baixa;

  static Serializer<BemSugeridoConfiancaEnum> get serializer => _$bemSugeridoConfiancaEnumSerializer;

  const BemSugeridoConfiancaEnum._(String name): super(name);

  static BuiltSet<BemSugeridoConfiancaEnum> get values => _$bemSugeridoConfiancaEnumValues;
  static BemSugeridoConfiancaEnum valueOf(String name) => _$bemSugeridoConfiancaEnumValueOf(name);
}

