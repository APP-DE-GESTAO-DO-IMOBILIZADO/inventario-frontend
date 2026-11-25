//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'fechamento_info.g.dart';

/// FechamentoInfo
///
/// Properties:
/// * [sha256] 
/// * [assinadoEm] 
/// * [responsavelId] 
@BuiltValue()
abstract class FechamentoInfo implements Built<FechamentoInfo, FechamentoInfoBuilder> {
  @BuiltValueField(wireName: r'sha256')
  String get sha256;

  @BuiltValueField(wireName: r'assinado_em')
  DateTime get assinadoEm;

  @BuiltValueField(wireName: r'responsavel_id')
  String get responsavelId;

  FechamentoInfo._();

  factory FechamentoInfo([void updates(FechamentoInfoBuilder b)]) = _$FechamentoInfo;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FechamentoInfoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FechamentoInfo> get serializer => _$FechamentoInfoSerializer();
}

class _$FechamentoInfoSerializer implements PrimitiveSerializer<FechamentoInfo> {
  @override
  final Iterable<Type> types = const [FechamentoInfo, _$FechamentoInfo];

  @override
  final String wireName = r'FechamentoInfo';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FechamentoInfo object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'sha256';
    yield serializers.serialize(
      object.sha256,
      specifiedType: const FullType(String),
    );
    yield r'assinado_em';
    yield serializers.serialize(
      object.assinadoEm,
      specifiedType: const FullType(DateTime),
    );
    yield r'responsavel_id';
    yield serializers.serialize(
      object.responsavelId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    FechamentoInfo object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FechamentoInfoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'sha256':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sha256 = valueDes;
          break;
        case r'assinado_em':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.assinadoEm = valueDes;
          break;
        case r'responsavel_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.responsavelId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FechamentoInfo deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FechamentoInfoBuilder();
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

