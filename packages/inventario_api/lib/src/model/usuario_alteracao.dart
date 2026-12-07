//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:inventario_api/src/model/perfil.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'usuario_alteracao.g.dart';

/// UsuarioAlteracao
///
/// Properties:
/// * [nome] 
/// * [perfil] 
/// * [ativo] 
/// * [empresas] 
@BuiltValue()
abstract class UsuarioAlteracao implements Built<UsuarioAlteracao, UsuarioAlteracaoBuilder> {
  @BuiltValueField(wireName: r'nome')
  String? get nome;

  @BuiltValueField(wireName: r'perfil')
  Perfil? get perfil;
  // enum perfilEnum {  admin,  gestor,  inventariante,  fiscal,  };

  @BuiltValueField(wireName: r'ativo')
  bool? get ativo;

  @BuiltValueField(wireName: r'empresas')
  BuiltList<String>? get empresas;

  UsuarioAlteracao._();

  factory UsuarioAlteracao([void updates(UsuarioAlteracaoBuilder b)]) = _$UsuarioAlteracao;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UsuarioAlteracaoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UsuarioAlteracao> get serializer => _$UsuarioAlteracaoSerializer();
}

class _$UsuarioAlteracaoSerializer implements PrimitiveSerializer<UsuarioAlteracao> {
  @override
  final Iterable<Type> types = const [UsuarioAlteracao, _$UsuarioAlteracao];

  @override
  final String wireName = r'UsuarioAlteracao';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UsuarioAlteracao object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.nome != null) {
      yield r'nome';
      yield serializers.serialize(
        object.nome,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.perfil != null) {
      yield r'perfil';
      yield serializers.serialize(
        object.perfil,
        specifiedType: const FullType.nullable(Perfil),
      );
    }
    if (object.ativo != null) {
      yield r'ativo';
      yield serializers.serialize(
        object.ativo,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.empresas != null) {
      yield r'empresas';
      yield serializers.serialize(
        object.empresas,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    UsuarioAlteracao object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UsuarioAlteracaoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'nome':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.nome = valueDes;
          break;
        case r'perfil':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Perfil),
          ) as Perfil?;
          if (valueDes == null) continue;
          result.perfil = valueDes;
          break;
        case r'ativo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.ativo = valueDes;
          break;
        case r'empresas':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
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
  UsuarioAlteracao deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UsuarioAlteracaoBuilder();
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

