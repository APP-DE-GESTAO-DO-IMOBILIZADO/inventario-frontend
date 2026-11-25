//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'inventario_saida.g.dart';

/// InventarioSaida
///
/// Properties:
/// * [id] 
/// * [empresaId] 
/// * [nome] 
/// * [situacao] 
/// * [baseSha256] 
/// * [baseCongeladaEm] 
/// * [criadoEm] 
/// * [concluidoEm] 
@BuiltValue()
abstract class InventarioSaida implements Built<InventarioSaida, InventarioSaidaBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'empresa_id')
  String get empresaId;

  @BuiltValueField(wireName: r'nome')
  String get nome;

  @BuiltValueField(wireName: r'situacao')
  String get situacao;

  @BuiltValueField(wireName: r'base_sha256')
  String? get baseSha256;

  @BuiltValueField(wireName: r'base_congelada_em')
  DateTime? get baseCongeladaEm;

  @BuiltValueField(wireName: r'criado_em')
  DateTime get criadoEm;

  @BuiltValueField(wireName: r'concluido_em')
  DateTime? get concluidoEm;

  InventarioSaida._();

  factory InventarioSaida([void updates(InventarioSaidaBuilder b)]) = _$InventarioSaida;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InventarioSaidaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InventarioSaida> get serializer => _$InventarioSaidaSerializer();
}

class _$InventarioSaidaSerializer implements PrimitiveSerializer<InventarioSaida> {
  @override
  final Iterable<Type> types = const [InventarioSaida, _$InventarioSaida];

  @override
  final String wireName = r'InventarioSaida';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InventarioSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'empresa_id';
    yield serializers.serialize(
      object.empresaId,
      specifiedType: const FullType(String),
    );
    yield r'nome';
    yield serializers.serialize(
      object.nome,
      specifiedType: const FullType(String),
    );
    yield r'situacao';
    yield serializers.serialize(
      object.situacao,
      specifiedType: const FullType(String),
    );
    yield r'base_sha256';
    yield object.baseSha256 == null ? null : serializers.serialize(
      object.baseSha256,
      specifiedType: const FullType.nullable(String),
    );
    yield r'base_congelada_em';
    yield object.baseCongeladaEm == null ? null : serializers.serialize(
      object.baseCongeladaEm,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'criado_em';
    yield serializers.serialize(
      object.criadoEm,
      specifiedType: const FullType(DateTime),
    );
    yield r'concluido_em';
    yield object.concluidoEm == null ? null : serializers.serialize(
      object.concluidoEm,
      specifiedType: const FullType.nullable(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    InventarioSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required InventarioSaidaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'empresa_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.empresaId = valueDes;
          break;
        case r'nome':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.nome = valueDes;
          break;
        case r'situacao':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.situacao = valueDes;
          break;
        case r'base_sha256':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.baseSha256 = valueDes;
          break;
        case r'base_congelada_em':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.baseCongeladaEm = valueDes;
          break;
        case r'criado_em':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.criadoEm = valueDes;
          break;
        case r'concluido_em':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.concluidoEm = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  InventarioSaida deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InventarioSaidaBuilder();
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

