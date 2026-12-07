//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:inventario_api/src/model/empresa_resumo.dart';
import 'package:built_collection/built_collection.dart';
import 'package:inventario_api/src/model/perfil.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'usuario_saida.g.dart';

/// UsuarioSaida
///
/// Properties:
/// * [id] 
/// * [email] 
/// * [nome] 
/// * [perfil] 
/// * [ativo] 
/// * [trocarSenha] 
/// * [senhaProvisoriaVenceEm] 
/// * [empresas] 
@BuiltValue()
abstract class UsuarioSaida implements Built<UsuarioSaida, UsuarioSaidaBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'nome')
  String get nome;

  @BuiltValueField(wireName: r'perfil')
  Perfil get perfil;
  // enum perfilEnum {  admin,  gestor,  inventariante,  fiscal,  };

  @BuiltValueField(wireName: r'ativo')
  bool get ativo;

  @BuiltValueField(wireName: r'trocar_senha')
  bool get trocarSenha;

  @BuiltValueField(wireName: r'senha_provisoria_vence_em')
  DateTime? get senhaProvisoriaVenceEm;

  @BuiltValueField(wireName: r'empresas')
  BuiltList<EmpresaResumo> get empresas;

  UsuarioSaida._();

  factory UsuarioSaida([void updates(UsuarioSaidaBuilder b)]) = _$UsuarioSaida;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UsuarioSaidaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UsuarioSaida> get serializer => _$UsuarioSaidaSerializer();
}

class _$UsuarioSaidaSerializer implements PrimitiveSerializer<UsuarioSaida> {
  @override
  final Iterable<Type> types = const [UsuarioSaida, _$UsuarioSaida];

  @override
  final String wireName = r'UsuarioSaida';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UsuarioSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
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
    yield r'ativo';
    yield serializers.serialize(
      object.ativo,
      specifiedType: const FullType(bool),
    );
    yield r'trocar_senha';
    yield serializers.serialize(
      object.trocarSenha,
      specifiedType: const FullType(bool),
    );
    yield r'senha_provisoria_vence_em';
    yield object.senhaProvisoriaVenceEm == null ? null : serializers.serialize(
      object.senhaProvisoriaVenceEm,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'empresas';
    yield serializers.serialize(
      object.empresas,
      specifiedType: const FullType(BuiltList, [FullType(EmpresaResumo)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UsuarioSaida object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UsuarioSaidaBuilder result,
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
        case r'ativo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.ativo = valueDes;
          break;
        case r'trocar_senha':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.trocarSenha = valueDes;
          break;
        case r'senha_provisoria_vence_em':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.senhaProvisoriaVenceEm = valueDes;
          break;
        case r'empresas':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(EmpresaResumo)]),
          ) as BuiltList<EmpresaResumo>;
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
  UsuarioSaida deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UsuarioSaidaBuilder();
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

