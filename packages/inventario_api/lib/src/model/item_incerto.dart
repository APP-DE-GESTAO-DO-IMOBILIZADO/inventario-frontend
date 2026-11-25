//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'item_incerto.g.dart';

/// ItemIncerto
///
/// Properties:
/// * [categoria] 
/// * [setor] 
/// * [motivo] 
@BuiltValue()
abstract class ItemIncerto implements Built<ItemIncerto, ItemIncertoBuilder> {
  @BuiltValueField(wireName: r'categoria')
  String get categoria;

  @BuiltValueField(wireName: r'setor')
  String? get setor;

  @BuiltValueField(wireName: r'motivo')
  String get motivo;

  ItemIncerto._();

  factory ItemIncerto([void updates(ItemIncertoBuilder b)]) = _$ItemIncerto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ItemIncertoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ItemIncerto> get serializer => _$ItemIncertoSerializer();
}

class _$ItemIncertoSerializer implements PrimitiveSerializer<ItemIncerto> {
  @override
  final Iterable<Type> types = const [ItemIncerto, _$ItemIncerto];

  @override
  final String wireName = r'ItemIncerto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ItemIncerto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'categoria';
    yield serializers.serialize(
      object.categoria,
      specifiedType: const FullType(String),
    );
    if (object.setor != null) {
      yield r'setor';
      yield serializers.serialize(
        object.setor,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'motivo';
    yield serializers.serialize(
      object.motivo,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ItemIncerto object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ItemIncertoBuilder result,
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
        case r'setor':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.setor = valueDes;
          break;
        case r'motivo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.motivo = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ItemIncerto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ItemIncertoBuilder();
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

