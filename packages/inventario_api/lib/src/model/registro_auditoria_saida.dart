//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'registro_auditoria_saida.g.dart';

/// RegistroAuditoriaSaida
///
/// Properties:
/// * [quando] 
/// * [usuarioId] 
/// * [usuarioNome] 
/// * [empresaId] 
/// * [empresaNome] 
/// * [salaId] 
/// * [salaNome] 
/// * [acao] 
/// * [recurso] 
/// * [recursoId] 
/// * [detalhes] 
/// * [ip] 
@BuiltValue()
abstract class RegistroAuditoriaSaida implements Built<RegistroAuditoriaSaida, RegistroAuditoriaSaidaBuilder> {
  @BuiltValueField(wireName: r'quando')
  DateTime get quando;

  @BuiltValueField(wireName: r'usuario_id')
  String? get usuarioId;

  @BuiltValueField(wireName: r'usuario_nome')
  String? get usuarioNome;

  @BuiltValueField(wireName: r'empresa_id')
  String? get empresaId;

  @BuiltValueField(wireName: r'empresa_nome')
  String? get empresaNome;

  @BuiltValueField(wireName: r'sala_id')
  String? get salaId;

  @BuiltValueField(wireName: r'sala_nome')
  String? get salaNome;

  @BuiltValueField(wireName: r'acao')
  String get acao;

  @BuiltValueField(wireName: r'recurso')
  String? get recurso;

  @BuiltValueField(wireName: r'recurso_id')
  String? get recursoId;

  @BuiltValueField(wireName: r'detalhes')
  JsonObject? get detalhes;

  @BuiltValueField(wireName: r'ip')
  String? get ip;

  RegistroAuditoriaSaida._();

  factory RegistroAuditoriaSaida([void updates(RegistroAuditoriaSaidaBuilder b)]) = _$RegistroAuditoriaSaida;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RegistroAuditoriaSaidaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RegistroAuditoriaSaida> get serializer => _$RegistroAuditoriaSaidaSerializer();
}

class _$RegistroAuditoriaSaidaSerializer implements PrimitiveSerializer<RegistroAuditoriaSaida> {
  @override
  final Iterable<Type> types = const [RegistroAuditoriaSaida, _$RegistroAuditoriaSaida];

  @override
  final String wireName = r'RegistroAuditoriaSaida';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RegistroAuditoriaSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'quando';
    yield serializers.serialize(
      object.quando,
      specifiedType: const FullType(DateTime),
    );
    yield r'usuario_id';
    yield object.usuarioId == null ? null : serializers.serialize(
      object.usuarioId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'usuario_nome';
    yield object.usuarioNome == null ? null : serializers.serialize(
      object.usuarioNome,
      specifiedType: const FullType.nullable(String),
    );
    yield r'empresa_id';
    yield object.empresaId == null ? null : serializers.serialize(
      object.empresaId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'empresa_nome';
    yield object.empresaNome == null ? null : serializers.serialize(
      object.empresaNome,
      specifiedType: const FullType.nullable(String),
    );
    yield r'sala_id';
    yield object.salaId == null ? null : serializers.serialize(
      object.salaId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'sala_nome';
    yield object.salaNome == null ? null : serializers.serialize(
      object.salaNome,
      specifiedType: const FullType.nullable(String),
    );
    yield r'acao';
    yield serializers.serialize(
      object.acao,
      specifiedType: const FullType(String),
    );
    yield r'recurso';
    yield object.recurso == null ? null : serializers.serialize(
      object.recurso,
      specifiedType: const FullType.nullable(String),
    );
    yield r'recurso_id';
    yield object.recursoId == null ? null : serializers.serialize(
      object.recursoId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'detalhes';
    yield object.detalhes == null ? null : serializers.serialize(
      object.detalhes,
      specifiedType: const FullType.nullable(JsonObject),
    );
    yield r'ip';
    yield object.ip == null ? null : serializers.serialize(
      object.ip,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RegistroAuditoriaSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RegistroAuditoriaSaidaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'quando':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.quando = valueDes;
          break;
        case r'usuario_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.usuarioId = valueDes;
          break;
        case r'usuario_nome':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.usuarioNome = valueDes;
          break;
        case r'empresa_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.empresaId = valueDes;
          break;
        case r'empresa_nome':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.empresaNome = valueDes;
          break;
        case r'sala_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.salaId = valueDes;
          break;
        case r'sala_nome':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.salaNome = valueDes;
          break;
        case r'acao':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.acao = valueDes;
          break;
        case r'recurso':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.recurso = valueDes;
          break;
        case r'recurso_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.recursoId = valueDes;
          break;
        case r'detalhes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.detalhes = valueDes;
          break;
        case r'ip':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.ip = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RegistroAuditoriaSaida deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RegistroAuditoriaSaidaBuilder();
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

