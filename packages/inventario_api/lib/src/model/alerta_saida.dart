//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'alerta_saida.g.dart';

/// AlertaSaida
///
/// Properties:
/// * [tipo] 
/// * [mensagem] 
/// * [codigo] 
/// * [sala] 
@BuiltValue()
abstract class AlertaSaida implements Built<AlertaSaida, AlertaSaidaBuilder> {
  @BuiltValueField(wireName: r'tipo')
  String get tipo;

  @BuiltValueField(wireName: r'mensagem')
  String get mensagem;

  @BuiltValueField(wireName: r'codigo')
  String? get codigo;

  @BuiltValueField(wireName: r'sala')
  String? get sala;

  AlertaSaida._();

  factory AlertaSaida([void updates(AlertaSaidaBuilder b)]) = _$AlertaSaida;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AlertaSaidaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AlertaSaida> get serializer => _$AlertaSaidaSerializer();
}

class _$AlertaSaidaSerializer implements PrimitiveSerializer<AlertaSaida> {
  @override
  final Iterable<Type> types = const [AlertaSaida, _$AlertaSaida];

  @override
  final String wireName = r'AlertaSaida';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AlertaSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    yield r'codigo';
    yield object.codigo == null ? null : serializers.serialize(
      object.codigo,
      specifiedType: const FullType.nullable(String),
    );
    yield r'sala';
    yield object.sala == null ? null : serializers.serialize(
      object.sala,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AlertaSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AlertaSaidaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'codigo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.codigo = valueDes;
          break;
        case r'sala':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sala = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AlertaSaida deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AlertaSaidaBuilder();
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

