//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'inventario_novo.g.dart';

/// InventarioNovo
///
/// Properties:
/// * [nome] 
@BuiltValue()
abstract class InventarioNovo implements Built<InventarioNovo, InventarioNovoBuilder> {
  @BuiltValueField(wireName: r'nome')
  String get nome;

  InventarioNovo._();

  factory InventarioNovo([void updates(InventarioNovoBuilder b)]) = _$InventarioNovo;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InventarioNovoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InventarioNovo> get serializer => _$InventarioNovoSerializer();
}

class _$InventarioNovoSerializer implements PrimitiveSerializer<InventarioNovo> {
  @override
  final Iterable<Type> types = const [InventarioNovo, _$InventarioNovo];

  @override
  final String wireName = r'InventarioNovo';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InventarioNovo object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'nome';
    yield serializers.serialize(
      object.nome,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    InventarioNovo object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required InventarioNovoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
  InventarioNovo deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InventarioNovoBuilder();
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

