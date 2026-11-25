//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'local_confirmado.g.dart';

/// LocalConfirmado
///
/// Properties:
/// * [codigo] 
/// * [leiturasMovidas] 
@BuiltValue()
abstract class LocalConfirmado implements Built<LocalConfirmado, LocalConfirmadoBuilder> {
  @BuiltValueField(wireName: r'codigo')
  String get codigo;

  @BuiltValueField(wireName: r'leituras_movidas')
  int get leiturasMovidas;

  LocalConfirmado._();

  factory LocalConfirmado([void updates(LocalConfirmadoBuilder b)]) = _$LocalConfirmado;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LocalConfirmadoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LocalConfirmado> get serializer => _$LocalConfirmadoSerializer();
}

class _$LocalConfirmadoSerializer implements PrimitiveSerializer<LocalConfirmado> {
  @override
  final Iterable<Type> types = const [LocalConfirmado, _$LocalConfirmado];

  @override
  final String wireName = r'LocalConfirmado';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LocalConfirmado object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'codigo';
    yield serializers.serialize(
      object.codigo,
      specifiedType: const FullType(String),
    );
    yield r'leituras_movidas';
    yield serializers.serialize(
      object.leiturasMovidas,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LocalConfirmado object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LocalConfirmadoBuilder result,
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
        case r'leituras_movidas':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.leiturasMovidas = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LocalConfirmado deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LocalConfirmadoBuilder();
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

