// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_entrada.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LoginEntrada extends LoginEntrada {
  @override
  final String email;
  @override
  final String senha;
  @override
  final String? aparelho;

  factory _$LoginEntrada([void Function(LoginEntradaBuilder)? updates]) =>
      (LoginEntradaBuilder()..update(updates))._build();

  _$LoginEntrada._({required this.email, required this.senha, this.aparelho})
    : super._();
  @override
  LoginEntrada rebuild(void Function(LoginEntradaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LoginEntradaBuilder toBuilder() => LoginEntradaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LoginEntrada &&
        email == other.email &&
        senha == other.senha &&
        aparelho == other.aparelho;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, senha.hashCode);
    _$hash = $jc(_$hash, aparelho.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LoginEntrada')
          ..add('email', email)
          ..add('senha', senha)
          ..add('aparelho', aparelho))
        .toString();
  }
}

class LoginEntradaBuilder
    implements Builder<LoginEntrada, LoginEntradaBuilder> {
  _$LoginEntrada? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _senha;
  String? get senha => _$this._senha;
  set senha(String? senha) => _$this._senha = senha;

  String? _aparelho;
  String? get aparelho => _$this._aparelho;
  set aparelho(String? aparelho) => _$this._aparelho = aparelho;

  LoginEntradaBuilder() {
    LoginEntrada._defaults(this);
  }

  LoginEntradaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _senha = $v.senha;
      _aparelho = $v.aparelho;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LoginEntrada other) {
    _$v = other as _$LoginEntrada;
  }

  @override
  void update(void Function(LoginEntradaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LoginEntrada build() => _build();

  _$LoginEntrada _build() {
    final _$result =
        _$v ??
        _$LoginEntrada._(
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'LoginEntrada',
            'email',
          ),
          senha: BuiltValueNullFieldError.checkNotNull(
            senha,
            r'LoginEntrada',
            'senha',
          ),
          aparelho: aparelho,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
