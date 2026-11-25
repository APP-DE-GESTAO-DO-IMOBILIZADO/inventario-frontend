//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'justificativa_entrada.g.dart';

/// JustificativaEntrada
///
/// Properties:
/// * [chavePendencia] 
/// * [codigo] 
/// * [texto] 
@BuiltValue()
abstract class JustificativaEntrada implements Built<JustificativaEntrada, JustificativaEntradaBuilder> {
  @BuiltValueField(wireName: r'chave_pendencia')
  String get chavePendencia;

  @BuiltValueField(wireName: r'codigo')
  String get codigo;

  @BuiltValueField(wireName: r'texto')
  String? get texto;

  JustificativaEntrada._();

  factory JustificativaEntrada([void updates(JustificativaEntradaBuilder b)]) = _$JustificativaEntrada;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(JustificativaEntradaBuilder b) => b
      ..texto = '';

  @BuiltValueSerializer(custom: true)
  static Serializer<JustificativaEntrada> get serializer => _$JustificativaEntradaSerializer();
}

class _$JustificativaEntradaSerializer implements PrimitiveSerializer<JustificativaEntrada> {
  @override
  final Iterable<Type> types = const [JustificativaEntrada, _$JustificativaEntrada];

  @override
  final String wireName = r'JustificativaEntrada';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    JustificativaEntrada object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'chave_pendencia';
    yield serializers.serialize(
      object.chavePendencia,
      specifiedType: const FullType(String),
    );
    yield r'codigo';
    yield serializers.serialize(
      object.codigo,
      specifiedType: const FullType(String),
    );
    if (object.texto != null) {
      yield r'texto';
      yield serializers.serialize(
        object.texto,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    JustificativaEntrada object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required JustificativaEntradaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'chave_pendencia':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.chavePendencia = valueDes;
          break;
        case r'codigo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.codigo = valueDes;
          break;
        case r'texto':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.texto = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  JustificativaEntrada deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = JustificativaEntradaBuilder();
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

