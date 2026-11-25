// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usuario_novo.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UsuarioNovo extends UsuarioNovo {
  @override
  final String email;
  @override
  final String nome;
  @override
  final Perfil perfil;
  @override
  final BuiltList<String>? empresas;

  factory _$UsuarioNovo([void Function(UsuarioNovoBuilder)? updates]) =>
      (UsuarioNovoBuilder()..update(updates))._build();

  _$UsuarioNovo._({
    required this.email,
    required this.nome,
    required this.perfil,
    this.empresas,
  }) : super._();
  @override
  UsuarioNovo rebuild(void Function(UsuarioNovoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UsuarioNovoBuilder toBuilder() => UsuarioNovoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UsuarioNovo &&
        email == other.email &&
        nome == other.nome &&
        perfil == other.perfil &&
        empresas == other.empresas;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jc(_$hash, perfil.hashCode);
    _$hash = $jc(_$hash, empresas.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UsuarioNovo')
          ..add('email', email)
          ..add('nome', nome)
          ..add('perfil', perfil)
          ..add('empresas', empresas))
        .toString();
  }
}

class UsuarioNovoBuilder implements Builder<UsuarioNovo, UsuarioNovoBuilder> {
  _$UsuarioNovo? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  Perfil? _perfil;
  Perfil? get perfil => _$this._perfil;
  set perfil(Perfil? perfil) => _$this._perfil = perfil;

  ListBuilder<String>? _empresas;
  ListBuilder<String> get empresas =>
      _$this._empresas ??= ListBuilder<String>();
  set empresas(ListBuilder<String>? empresas) => _$this._empresas = empresas;

  UsuarioNovoBuilder() {
    UsuarioNovo._defaults(this);
  }

  UsuarioNovoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _nome = $v.nome;
      _perfil = $v.perfil;
      _empresas = $v.empresas?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UsuarioNovo other) {
    _$v = other as _$UsuarioNovo;
  }

  @override
  void update(void Function(UsuarioNovoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UsuarioNovo build() => _build();

  _$UsuarioNovo _build() {
    _$UsuarioNovo _$result;
    try {
      _$result =
          _$v ??
          _$UsuarioNovo._(
            email: BuiltValueNullFieldError.checkNotNull(
              email,
              r'UsuarioNovo',
              'email',
            ),
            nome: BuiltValueNullFieldError.checkNotNull(
              nome,
              r'UsuarioNovo',
              'nome',
            ),
            perfil: BuiltValueNullFieldError.checkNotNull(
              perfil,
              r'UsuarioNovo',
              'perfil',
            ),
            empresas: _empresas?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'empresas';
        _empresas?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'UsuarioNovo',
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
