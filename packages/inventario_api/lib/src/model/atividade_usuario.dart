//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'atividade_usuario.g.dart';

/// AtividadeUsuario
///
/// Properties:
/// * [usuarioId] 
/// * [usuarioNome] 
/// * [registros] 
@BuiltValue()
abstract class AtividadeUsuario implements Built<AtividadeUsuario, AtividadeUsuarioBuilder> {
  @BuiltValueField(wireName: r'usuario_id')
  String? get usuarioId;

  @BuiltValueField(wireName: r'usuario_nome')
  String? get usuarioNome;

  @BuiltValueField(wireName: r'registros')
  int get registros;

  AtividadeUsuario._();

  factory AtividadeUsuario([void updates(AtividadeUsuarioBuilder b)]) = _$AtividadeUsuario;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AtividadeUsuarioBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AtividadeUsuario> get serializer => _$AtividadeUsuarioSerializer();
}

class _$AtividadeUsuarioSerializer implements PrimitiveSerializer<AtividadeUsuario> {
  @override
  final Iterable<Type> types = const [AtividadeUsuario, _$AtividadeUsuario];

  @override
  final String wireName = r'AtividadeUsuario';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AtividadeUsuario object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    yield r'registros';
    yield serializers.serialize(
      object.registros,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AtividadeUsuario object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AtividadeUsuarioBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'registros':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.registros = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AtividadeUsuario deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AtividadeUsuarioBuilder();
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

