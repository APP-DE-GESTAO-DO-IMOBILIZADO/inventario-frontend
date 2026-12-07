//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:inventario_api/src/model/perfil.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'usuario_novo.g.dart';

/// UsuarioNovo
///
/// Properties:
/// * [email] 
/// * [nome] 
/// * [perfil] 
/// * [empresas] 
@BuiltValue()
abstract class UsuarioNovo implements Built<UsuarioNovo, UsuarioNovoBuilder> {
  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'nome')
  String get nome;

  @BuiltValueField(wireName: r'perfil')
  Perfil get perfil;
  // enum perfilEnum {  admin,  gestor,  inventariante,  fiscal,  };

  @BuiltValueField(wireName: r'empresas')
  BuiltList<String>? get empresas;

  UsuarioNovo._();

  factory UsuarioNovo([void updates(UsuarioNovoBuilder b)]) = _$UsuarioNovo;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UsuarioNovoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UsuarioNovo> get serializer => _$UsuarioNovoSerializer();
}

class _$UsuarioNovoSerializer implements PrimitiveSerializer<UsuarioNovo> {
  @override
  final Iterable<Type> types = const [UsuarioNovo, _$UsuarioNovo];

  @override
  final String wireName = r'UsuarioNovo';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UsuarioNovo object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'email';
    yield serializers.serialize(
      object.email,
      specifiedType: const FullType(String),
    );
    yield r'nome';
    yield serializers.serialize(
      object.nome,
      specifiedType: const FullType(String),
    );
    yield r'perfil';
    yield serializers.serialize(
      object.perfil,
      specifiedType: const FullType(Perfil),
    );
    if (object.empresas != null) {
      yield r'empresas';
      yield serializers.serialize(
        object.empresas,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    UsuarioNovo object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UsuarioNovoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.email = valueDes;
          break;
        case r'nome':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.nome = valueDes;
          break;
        case r'perfil':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Perfil),
          ) as Perfil;
          result.perfil = valueDes;
          break;
        case r'empresas':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.empresas.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UsuarioNovo deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UsuarioNovoBuilder();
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

