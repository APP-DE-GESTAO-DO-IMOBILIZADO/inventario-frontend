//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'base_importada.g.dart';

/// BaseImportada
///
/// Properties:
/// * [bens] 
/// * [sha256] 
@BuiltValue()
abstract class BaseImportada implements Built<BaseImportada, BaseImportadaBuilder> {
  @BuiltValueField(wireName: r'bens')
  int get bens;

  @BuiltValueField(wireName: r'sha256')
  String get sha256;

  BaseImportada._();

  factory BaseImportada([void updates(BaseImportadaBuilder b)]) = _$BaseImportada;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BaseImportadaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BaseImportada> get serializer => _$BaseImportadaSerializer();
}

class _$BaseImportadaSerializer implements PrimitiveSerializer<BaseImportada> {
  @override
  final Iterable<Type> types = const [BaseImportada, _$BaseImportada];

  @override
  final String wireName = r'BaseImportada';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BaseImportada object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'bens';
    yield serializers.serialize(
      object.bens,
      specifiedType: const FullType(int),
    );
    yield r'sha256';
    yield serializers.serialize(
      object.sha256,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BaseImportada object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BaseImportadaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'bens':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.bens = valueDes;
          break;
        case r'sha256':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sha256 = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BaseImportada deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BaseImportadaBuilder();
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

