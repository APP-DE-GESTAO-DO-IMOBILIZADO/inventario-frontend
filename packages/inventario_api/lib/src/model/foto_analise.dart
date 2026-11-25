//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'foto_analise.g.dart';

/// FotoAnalise
///
/// Properties:
/// * [fotoId] 
/// * [setor] 
@BuiltValue()
abstract class FotoAnalise implements Built<FotoAnalise, FotoAnaliseBuilder> {
  @BuiltValueField(wireName: r'foto_id')
  String get fotoId;

  @BuiltValueField(wireName: r'setor')
  String? get setor;

  FotoAnalise._();

  factory FotoAnalise([void updates(FotoAnaliseBuilder b)]) = _$FotoAnalise;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FotoAnaliseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FotoAnalise> get serializer => _$FotoAnaliseSerializer();
}

class _$FotoAnaliseSerializer implements PrimitiveSerializer<FotoAnalise> {
  @override
  final Iterable<Type> types = const [FotoAnalise, _$FotoAnalise];

  @override
  final String wireName = r'FotoAnalise';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FotoAnalise object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'foto_id';
    yield serializers.serialize(
      object.fotoId,
      specifiedType: const FullType(String),
    );
    if (object.setor != null) {
      yield r'setor';
      yield serializers.serialize(
        object.setor,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    FotoAnalise object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FotoAnaliseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'foto_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.fotoId = valueDes;
          break;
        case r'setor':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.setor = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FotoAnalise deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FotoAnaliseBuilder();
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

