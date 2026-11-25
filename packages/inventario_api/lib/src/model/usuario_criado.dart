//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:inventario_api/src/model/usuario_saida.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'usuario_criado.g.dart';

/// UsuarioCriado
///
/// Properties:
/// * [usuario] 
/// * [senhaProvisoria] - Mostrada uma única vez; troca obrigatória
@BuiltValue()
abstract class UsuarioCriado implements Built<UsuarioCriado, UsuarioCriadoBuilder> {
  @BuiltValueField(wireName: r'usuario')
  UsuarioSaida get usuario;

  /// Mostrada uma única vez; troca obrigatória
  @BuiltValueField(wireName: r'senha_provisoria')
  String get senhaProvisoria;

  UsuarioCriado._();

  factory UsuarioCriado([void updates(UsuarioCriadoBuilder b)]) = _$UsuarioCriado;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UsuarioCriadoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UsuarioCriado> get serializer => _$UsuarioCriadoSerializer();
}

class _$UsuarioCriadoSerializer implements PrimitiveSerializer<UsuarioCriado> {
  @override
  final Iterable<Type> types = const [UsuarioCriado, _$UsuarioCriado];

  @override
  final String wireName = r'UsuarioCriado';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UsuarioCriado object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'usuario';
    yield serializers.serialize(
      object.usuario,
      specifiedType: const FullType(UsuarioSaida),
    );
    yield r'senha_provisoria';
    yield serializers.serialize(
      object.senhaProvisoria,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UsuarioCriado object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UsuarioCriadoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'usuario':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UsuarioSaida),
          ) as UsuarioSaida;
          result.usuario.replace(valueDes);
          break;
        case r'senha_provisoria':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.senhaProvisoria = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UsuarioCriado deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UsuarioCriadoBuilder();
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

