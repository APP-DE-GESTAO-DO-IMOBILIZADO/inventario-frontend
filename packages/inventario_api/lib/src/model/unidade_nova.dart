//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'unidade_nova.g.dart';

/// UnidadeNova
///
/// Properties:
/// * [codigo] 
/// * [nome] 
@BuiltValue()
abstract class UnidadeNova implements Built<UnidadeNova, UnidadeNovaBuilder> {
  @BuiltValueField(wireName: r'codigo')
  String get codigo;

  @BuiltValueField(wireName: r'nome')
  String get nome;

  UnidadeNova._();

  factory UnidadeNova([void updates(UnidadeNovaBuilder b)]) = _$UnidadeNova;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UnidadeNovaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UnidadeNova> get serializer => _$UnidadeNovaSerializer();
}

class _$UnidadeNovaSerializer implements PrimitiveSerializer<UnidadeNova> {
  @override
  final Iterable<Type> types = const [UnidadeNova, _$UnidadeNova];

  @override
  final String wireName = r'UnidadeNova';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UnidadeNova object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'codigo';
    yield serializers.serialize(
      object.codigo,
      specifiedType: const FullType(String),
    );
    yield r'nome';
    yield serializers.serialize(
      object.nome,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UnidadeNova object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UnidadeNovaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'codigo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.codigo = valueDes;
          break;
        case r'nome':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.nome = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UnidadeNova deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UnidadeNovaBuilder();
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

