//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'pendencia_saida.g.dart';

/// PendenciaSaida
///
/// Properties:
/// * [chave] 
/// * [tipo] 
/// * [mensagem] 
/// * [categoria] 
/// * [codigo] 
/// * [quantidade] 
/// * [justificativa] 
/// * [aberta] 
@BuiltValue()
abstract class PendenciaSaida implements Built<PendenciaSaida, PendenciaSaidaBuilder> {
  @BuiltValueField(wireName: r'chave')
  String get chave;

  @BuiltValueField(wireName: r'tipo')
  String get tipo;

  @BuiltValueField(wireName: r'mensagem')
  String get mensagem;

  @BuiltValueField(wireName: r'categoria')
  String? get categoria;

  @BuiltValueField(wireName: r'codigo')
  String? get codigo;

  @BuiltValueField(wireName: r'quantidade')
  int? get quantidade;

  @BuiltValueField(wireName: r'justificativa')
  BuiltList<JsonObject?>? get justificativa;

  @BuiltValueField(wireName: r'aberta')
  bool get aberta;

  PendenciaSaida._();

  factory PendenciaSaida([void updates(PendenciaSaidaBuilder b)]) = _$PendenciaSaida;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PendenciaSaidaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PendenciaSaida> get serializer => _$PendenciaSaidaSerializer();
}

class _$PendenciaSaidaSerializer implements PrimitiveSerializer<PendenciaSaida> {
  @override
  final Iterable<Type> types = const [PendenciaSaida, _$PendenciaSaida];

  @override
  final String wireName = r'PendenciaSaida';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PendenciaSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'chave';
    yield serializers.serialize(
      object.chave,
      specifiedType: const FullType(String),
    );
    yield r'tipo';
    yield serializers.serialize(
      object.tipo,
      specifiedType: const FullType(String),
    );
    yield r'mensagem';
    yield serializers.serialize(
      object.mensagem,
      specifiedType: const FullType(String),
    );
    yield r'categoria';
    yield object.categoria == null ? null : serializers.serialize(
      object.categoria,
      specifiedType: const FullType.nullable(String),
    );
    yield r'codigo';
    yield object.codigo == null ? null : serializers.serialize(
      object.codigo,
      specifiedType: const FullType.nullable(String),
    );
    yield r'quantidade';
    yield object.quantidade == null ? null : serializers.serialize(
      object.quantidade,
      specifiedType: const FullType.nullable(int),
    );
    yield r'justificativa';
    yield object.justificativa == null ? null : serializers.serialize(
      object.justificativa,
      specifiedType: const FullType.nullable(BuiltList, [FullType.nullable(JsonObject)]),
    );
    yield r'aberta';
    yield serializers.serialize(
      object.aberta,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PendenciaSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PendenciaSaidaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'chave':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.chave = valueDes;
          break;
        case r'tipo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tipo = valueDes;
          break;
        case r'mensagem':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.mensagem = valueDes;
          break;
        case r'categoria':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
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
        case r'quantidade':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.quantidade = valueDes;
          break;
        case r'justificativa':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType.nullable(JsonObject)]),
          ) as BuiltList<JsonObject?>?;
          if (valueDes == null) continue;
          result.justificativa.replace(valueDes);
          break;
        case r'aberta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.aberta = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PendenciaSaida deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PendenciaSaidaBuilder();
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

