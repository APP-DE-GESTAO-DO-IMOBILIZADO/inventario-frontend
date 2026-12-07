//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'unidade_fechada_info.g.dart';

/// UnidadeFechadaInfo
///
/// Properties:
/// * [unidadeId] 
/// * [assinadoEm] 
/// * [sha256] 
@BuiltValue()
abstract class UnidadeFechadaInfo implements Built<UnidadeFechadaInfo, UnidadeFechadaInfoBuilder> {
  @BuiltValueField(wireName: r'unidade_id')
  String get unidadeId;

  @BuiltValueField(wireName: r'assinado_em')
  DateTime get assinadoEm;

  @BuiltValueField(wireName: r'sha256')
  String get sha256;

  UnidadeFechadaInfo._();

  factory UnidadeFechadaInfo([void updates(UnidadeFechadaInfoBuilder b)]) = _$UnidadeFechadaInfo;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UnidadeFechadaInfoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UnidadeFechadaInfo> get serializer => _$UnidadeFechadaInfoSerializer();
}

class _$UnidadeFechadaInfoSerializer implements PrimitiveSerializer<UnidadeFechadaInfo> {
  @override
  final Iterable<Type> types = const [UnidadeFechadaInfo, _$UnidadeFechadaInfo];

  @override
  final String wireName = r'UnidadeFechadaInfo';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UnidadeFechadaInfo object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'unidade_id';
    yield serializers.serialize(
      object.unidadeId,
      specifiedType: const FullType(String),
    );
    yield r'assinado_em';
    yield serializers.serialize(
      object.assinadoEm,
      specifiedType: const FullType(DateTime),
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
    UnidadeFechadaInfo object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UnidadeFechadaInfoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'unidade_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.unidadeId = valueDes;
          break;
        case r'assinado_em':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.assinadoEm = valueDes;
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
  UnidadeFechadaInfo deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UnidadeFechadaInfoBuilder();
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

