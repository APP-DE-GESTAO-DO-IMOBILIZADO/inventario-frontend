//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contagem_manual.g.dart';

/// Contagem digitada (sem IA): {categoria: quantidade}.
///
/// Properties:
/// * [contagem] 
@BuiltValue()
abstract class ContagemManual implements Built<ContagemManual, ContagemManualBuilder> {
  @BuiltValueField(wireName: r'contagem')
  BuiltMap<String, int> get contagem;

  ContagemManual._();

  factory ContagemManual([void updates(ContagemManualBuilder b)]) = _$ContagemManual;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContagemManualBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContagemManual> get serializer => _$ContagemManualSerializer();
}

class _$ContagemManualSerializer implements PrimitiveSerializer<ContagemManual> {
  @override
  final Iterable<Type> types = const [ContagemManual, _$ContagemManual];

  @override
  final String wireName = r'ContagemManual';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContagemManual object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'contagem';
    yield serializers.serialize(
      object.contagem,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContagemManual object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContagemManualBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'contagem':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
          ) as BuiltMap<String, int>;
          result.contagem.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContagemManual deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContagemManualBuilder();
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

