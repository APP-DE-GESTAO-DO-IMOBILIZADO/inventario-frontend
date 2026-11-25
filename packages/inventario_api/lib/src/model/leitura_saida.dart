//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'leitura_saida.g.dart';

/// LeituraSaida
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
@BuiltValue()
abstract class LeituraSaida implements Built<LeituraSaida, LeituraSaidaBuilder> {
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

  LeituraSaida._();

  factory LeituraSaida([void updates(LeituraSaidaBuilder b)]) = _$LeituraSaida;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LeituraSaidaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LeituraSaida> get serializer => _$LeituraSaidaSerializer();
}

class _$LeituraSaidaSerializer implements PrimitiveSerializer<LeituraSaida> {
  @override
  final Iterable<Type> types = const [LeituraSaida, _$LeituraSaida];

  @override
  final String wireName = r'LeituraSaida';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LeituraSaida object, {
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
  }

  @override
  Object serialize(
    Serializers serializers,
    LeituraSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LeituraSaidaBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LeituraSaida deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LeituraSaidaBuilder();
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

