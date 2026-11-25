//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:inventario_api/src/model/usuario_saida.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tokens.g.dart';

/// Tokens
///
/// Properties:
/// * [tokenAcesso] 
/// * [tokenRenovacao] 
/// * [tipo] 
/// * [acessoExpiraEm] 
/// * [renovacaoExpiraEm] 
/// * [trocarSenha] 
/// * [usuario] 
@BuiltValue()
abstract class Tokens implements Built<Tokens, TokensBuilder> {
  @BuiltValueField(wireName: r'token_acesso')
  String get tokenAcesso;

  @BuiltValueField(wireName: r'token_renovacao')
  String get tokenRenovacao;

  @BuiltValueField(wireName: r'tipo')
  TokensTipoEnum? get tipo;
  // enum tipoEnum {  bearer,  };

  @BuiltValueField(wireName: r'acesso_expira_em')
  DateTime get acessoExpiraEm;

  @BuiltValueField(wireName: r'renovacao_expira_em')
  DateTime get renovacaoExpiraEm;

  @BuiltValueField(wireName: r'trocar_senha')
  bool get trocarSenha;

  @BuiltValueField(wireName: r'usuario')
  UsuarioSaida get usuario;

  Tokens._();

  factory Tokens([void updates(TokensBuilder b)]) = _$Tokens;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TokensBuilder b) => b
      ..tipo = const TokensTipoEnum._('bearer');

  @BuiltValueSerializer(custom: true)
  static Serializer<Tokens> get serializer => _$TokensSerializer();
}

class _$TokensSerializer implements PrimitiveSerializer<Tokens> {
  @override
  final Iterable<Type> types = const [Tokens, _$Tokens];

  @override
  final String wireName = r'Tokens';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Tokens object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'token_acesso';
    yield serializers.serialize(
      object.tokenAcesso,
      specifiedType: const FullType(String),
    );
    yield r'token_renovacao';
    yield serializers.serialize(
      object.tokenRenovacao,
      specifiedType: const FullType(String),
    );
    if (object.tipo != null) {
      yield r'tipo';
      yield serializers.serialize(
        object.tipo,
        specifiedType: const FullType(TokensTipoEnum),
      );
    }
    yield r'acesso_expira_em';
    yield serializers.serialize(
      object.acessoExpiraEm,
      specifiedType: const FullType(DateTime),
    );
    yield r'renovacao_expira_em';
    yield serializers.serialize(
      object.renovacaoExpiraEm,
      specifiedType: const FullType(DateTime),
    );
    yield r'trocar_senha';
    yield serializers.serialize(
      object.trocarSenha,
      specifiedType: const FullType(bool),
    );
    yield r'usuario';
    yield serializers.serialize(
      object.usuario,
      specifiedType: const FullType(UsuarioSaida),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Tokens object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TokensBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'token_acesso':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tokenAcesso = valueDes;
          break;
        case r'token_renovacao':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tokenRenovacao = valueDes;
          break;
        case r'tipo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TokensTipoEnum),
          ) as TokensTipoEnum;
          result.tipo = valueDes;
          break;
        case r'acesso_expira_em':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.acessoExpiraEm = valueDes;
          break;
        case r'renovacao_expira_em':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.renovacaoExpiraEm = valueDes;
          break;
        case r'trocar_senha':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.trocarSenha = valueDes;
          break;
        case r'usuario':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UsuarioSaida),
          ) as UsuarioSaida;
          result.usuario.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Tokens deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TokensBuilder();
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

class TokensTipoEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'bearer')
  static const TokensTipoEnum bearer = _$tokensTipoEnum_bearer;

  static Serializer<TokensTipoEnum> get serializer => _$tokensTipoEnumSerializer;

  const TokensTipoEnum._(String name): super(name);

  static BuiltSet<TokensTipoEnum> get values => _$tokensTipoEnumValues;
  static TokensTipoEnum valueOf(String name) => _$tokensTipoEnumValueOf(name);
}

