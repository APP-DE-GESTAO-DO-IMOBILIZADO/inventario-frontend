//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bem_da_sala.g.dart';

/// Um bem registrado, com a sala em que está (lista de bens do inventário).
///
/// Properties:
/// * [id] 
/// * [categoria] 
/// * [codigo] 
/// * [propriedade] 
/// * [estado] 
/// * [descricao] 
/// * [fotoId] 
/// * [registradoEm] 
/// * [salaId] 
/// * [salaCodigo] 
/// * [salaNome] 
/// * [salaFechada] 
@BuiltValue()
abstract class BemDaSala implements Built<BemDaSala, BemDaSalaBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'categoria')
  String get categoria;

  @BuiltValueField(wireName: r'codigo')
  String? get codigo;

  @BuiltValueField(wireName: r'propriedade')
  String get propriedade;

  @BuiltValueField(wireName: r'estado')
  String? get estado;

  @BuiltValueField(wireName: r'descricao')
  String? get descricao;

  @BuiltValueField(wireName: r'foto_id')
  String? get fotoId;

  @BuiltValueField(wireName: r'registrado_em')
  DateTime get registradoEm;

  @BuiltValueField(wireName: r'sala_id')
  String get salaId;

  @BuiltValueField(wireName: r'sala_codigo')
  String get salaCodigo;

  @BuiltValueField(wireName: r'sala_nome')
  String get salaNome;

  @BuiltValueField(wireName: r'sala_fechada')
  bool get salaFechada;

  BemDaSala._();

  factory BemDaSala([void updates(BemDaSalaBuilder b)]) = _$BemDaSala;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BemDaSalaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BemDaSala> get serializer => _$BemDaSalaSerializer();
}

class _$BemDaSalaSerializer implements PrimitiveSerializer<BemDaSala> {
  @override
  final Iterable<Type> types = const [BemDaSala, _$BemDaSala];

  @override
  final String wireName = r'BemDaSala';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BemDaSala object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'categoria';
    yield serializers.serialize(
      object.categoria,
      specifiedType: const FullType(String),
    );
    yield r'codigo';
    yield object.codigo == null ? null : serializers.serialize(
      object.codigo,
      specifiedType: const FullType.nullable(String),
    );
    yield r'propriedade';
    yield serializers.serialize(
      object.propriedade,
      specifiedType: const FullType(String),
    );
    yield r'estado';
    yield object.estado == null ? null : serializers.serialize(
      object.estado,
      specifiedType: const FullType.nullable(String),
    );
    yield r'descricao';
    yield object.descricao == null ? null : serializers.serialize(
      object.descricao,
      specifiedType: const FullType.nullable(String),
    );
    yield r'foto_id';
    yield object.fotoId == null ? null : serializers.serialize(
      object.fotoId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'registrado_em';
    yield serializers.serialize(
      object.registradoEm,
      specifiedType: const FullType(DateTime),
    );
    yield r'sala_id';
    yield serializers.serialize(
      object.salaId,
      specifiedType: const FullType(String),
    );
    yield r'sala_codigo';
    yield serializers.serialize(
      object.salaCodigo,
      specifiedType: const FullType(String),
    );
    yield r'sala_nome';
    yield serializers.serialize(
      object.salaNome,
      specifiedType: const FullType(String),
    );
    yield r'sala_fechada';
    yield serializers.serialize(
      object.salaFechada,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BemDaSala object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BemDaSalaBuilder result,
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
        case r'categoria':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
            specifiedType: const FullType(String),
          ) as String;
          result.propriedade = valueDes;
          break;
        case r'estado':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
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
        case r'sala_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.salaId = valueDes;
          break;
        case r'sala_codigo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.salaCodigo = valueDes;
          break;
        case r'sala_nome':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.salaNome = valueDes;
          break;
        case r'sala_fechada':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.salaFechada = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BemDaSala deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BemDaSalaBuilder();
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

