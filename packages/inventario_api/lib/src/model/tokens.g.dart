// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tokens.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TokensTipoEnum _$tokensTipoEnum_bearer = const TokensTipoEnum._('bearer');

TokensTipoEnum _$tokensTipoEnumValueOf(String name) {
  switch (name) {
    case 'bearer':
      return _$tokensTipoEnum_bearer;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TokensTipoEnum> _$tokensTipoEnumValues =
    BuiltSet<TokensTipoEnum>(const <TokensTipoEnum>[_$tokensTipoEnum_bearer]);

Serializer<TokensTipoEnum> _$tokensTipoEnumSerializer =
    _$TokensTipoEnumSerializer();

class _$TokensTipoEnumSerializer
    implements PrimitiveSerializer<TokensTipoEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'bearer': 'bearer',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'bearer': 'bearer',
  };

  @override
  final Iterable<Type> types = const <Type>[TokensTipoEnum];
  @override
  final String wireName = 'TokensTipoEnum';

  @override
  Object serialize(
    Serializers serializers,
    TokensTipoEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  TokensTipoEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => TokensTipoEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$Tokens extends Tokens {
  @override
  final String tokenAcesso;
  @override
  final String tokenRenovacao;
  @override
  final TokensTipoEnum? tipo;
  @override
  final DateTime acessoExpiraEm;
  @override
  final DateTime renovacaoExpiraEm;
  @override
  final bool trocarSenha;
  @override
  final UsuarioSaida usuario;

  factory _$Tokens([void Function(TokensBuilder)? updates]) =>
      (TokensBuilder()..update(updates))._build();

  _$Tokens._({
    required this.tokenAcesso,
    required this.tokenRenovacao,
    this.tipo,
    required this.acessoExpiraEm,
    required this.renovacaoExpiraEm,
    required this.trocarSenha,
    required this.usuario,
  }) : super._();
  @override
  Tokens rebuild(void Function(TokensBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TokensBuilder toBuilder() => TokensBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Tokens &&
        tokenAcesso == other.tokenAcesso &&
        tokenRenovacao == other.tokenRenovacao &&
        tipo == other.tipo &&
        acessoExpiraEm == other.acessoExpiraEm &&
        renovacaoExpiraEm == other.renovacaoExpiraEm &&
        trocarSenha == other.trocarSenha &&
        usuario == other.usuario;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tokenAcesso.hashCode);
    _$hash = $jc(_$hash, tokenRenovacao.hashCode);
    _$hash = $jc(_$hash, tipo.hashCode);
    _$hash = $jc(_$hash, acessoExpiraEm.hashCode);
    _$hash = $jc(_$hash, renovacaoExpiraEm.hashCode);
    _$hash = $jc(_$hash, trocarSenha.hashCode);
    _$hash = $jc(_$hash, usuario.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Tokens')
          ..add('tokenAcesso', tokenAcesso)
          ..add('tokenRenovacao', tokenRenovacao)
          ..add('tipo', tipo)
          ..add('acessoExpiraEm', acessoExpiraEm)
          ..add('renovacaoExpiraEm', renovacaoExpiraEm)
          ..add('trocarSenha', trocarSenha)
          ..add('usuario', usuario))
        .toString();
  }
}

class TokensBuilder implements Builder<Tokens, TokensBuilder> {
  _$Tokens? _$v;

  String? _tokenAcesso;
  String? get tokenAcesso => _$this._tokenAcesso;
  set tokenAcesso(String? tokenAcesso) => _$this._tokenAcesso = tokenAcesso;

  String? _tokenRenovacao;
  String? get tokenRenovacao => _$this._tokenRenovacao;
  set tokenRenovacao(String? tokenRenovacao) =>
      _$this._tokenRenovacao = tokenRenovacao;

  TokensTipoEnum? _tipo;
  TokensTipoEnum? get tipo => _$this._tipo;
  set tipo(TokensTipoEnum? tipo) => _$this._tipo = tipo;

  DateTime? _acessoExpiraEm;
  DateTime? get acessoExpiraEm => _$this._acessoExpiraEm;
  set acessoExpiraEm(DateTime? acessoExpiraEm) =>
      _$this._acessoExpiraEm = acessoExpiraEm;

  DateTime? _renovacaoExpiraEm;
  DateTime? get renovacaoExpiraEm => _$this._renovacaoExpiraEm;
  set renovacaoExpiraEm(DateTime? renovacaoExpiraEm) =>
      _$this._renovacaoExpiraEm = renovacaoExpiraEm;

  bool? _trocarSenha;
  bool? get trocarSenha => _$this._trocarSenha;
  set trocarSenha(bool? trocarSenha) => _$this._trocarSenha = trocarSenha;

  UsuarioSaidaBuilder? _usuario;
  UsuarioSaidaBuilder get usuario => _$this._usuario ??= UsuarioSaidaBuilder();
  set usuario(UsuarioSaidaBuilder? usuario) => _$this._usuario = usuario;

  TokensBuilder() {
    Tokens._defaults(this);
  }

  TokensBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tokenAcesso = $v.tokenAcesso;
      _tokenRenovacao = $v.tokenRenovacao;
      _tipo = $v.tipo;
      _acessoExpiraEm = $v.acessoExpiraEm;
      _renovacaoExpiraEm = $v.renovacaoExpiraEm;
      _trocarSenha = $v.trocarSenha;
      _usuario = $v.usuario.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Tokens other) {
    _$v = other as _$Tokens;
  }

  @override
  void update(void Function(TokensBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Tokens build() => _build();

  _$Tokens _build() {
    _$Tokens _$result;
    try {
      _$result =
          _$v ??
          _$Tokens._(
            tokenAcesso: BuiltValueNullFieldError.checkNotNull(
              tokenAcesso,
              r'Tokens',
              'tokenAcesso',
            ),
            tokenRenovacao: BuiltValueNullFieldError.checkNotNull(
              tokenRenovacao,
              r'Tokens',
              'tokenRenovacao',
            ),
            tipo: tipo,
            acessoExpiraEm: BuiltValueNullFieldError.checkNotNull(
              acessoExpiraEm,
              r'Tokens',
              'acessoExpiraEm',
            ),
            renovacaoExpiraEm: BuiltValueNullFieldError.checkNotNull(
              renovacaoExpiraEm,
              r'Tokens',
              'renovacaoExpiraEm',
            ),
            trocarSenha: BuiltValueNullFieldError.checkNotNull(
              trocarSenha,
              r'Tokens',
              'trocarSenha',
            ),
            usuario: usuario.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'usuario';
        usuario.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'Tokens',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
