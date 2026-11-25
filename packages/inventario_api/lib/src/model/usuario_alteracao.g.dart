// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usuario_alteracao.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UsuarioAlteracao extends UsuarioAlteracao {
  @override
  final String? nome;
  @override
  final Perfil? perfil;
  @override
  final bool? ativo;
  @override
  final BuiltList<String>? empresas;

  factory _$UsuarioAlteracao([
    void Function(UsuarioAlteracaoBuilder)? updates,
  ]) => (UsuarioAlteracaoBuilder()..update(updates))._build();

  _$UsuarioAlteracao._({this.nome, this.perfil, this.ativo, this.empresas})
    : super._();
  @override
  UsuarioAlteracao rebuild(void Function(UsuarioAlteracaoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UsuarioAlteracaoBuilder toBuilder() =>
      UsuarioAlteracaoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UsuarioAlteracao &&
        nome == other.nome &&
        perfil == other.perfil &&
        ativo == other.ativo &&
        empresas == other.empresas;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jc(_$hash, perfil.hashCode);
    _$hash = $jc(_$hash, ativo.hashCode);
    _$hash = $jc(_$hash, empresas.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UsuarioAlteracao')
          ..add('nome', nome)
          ..add('perfil', perfil)
          ..add('ativo', ativo)
          ..add('empresas', empresas))
        .toString();
  }
}

class UsuarioAlteracaoBuilder
    implements Builder<UsuarioAlteracao, UsuarioAlteracaoBuilder> {
  _$UsuarioAlteracao? _$v;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  Perfil? _perfil;
  Perfil? get perfil => _$this._perfil;
  set perfil(Perfil? perfil) => _$this._perfil = perfil;

  bool? _ativo;
  bool? get ativo => _$this._ativo;
  set ativo(bool? ativo) => _$this._ativo = ativo;

  ListBuilder<String>? _empresas;
  ListBuilder<String> get empresas =>
      _$this._empresas ??= ListBuilder<String>();
  set empresas(ListBuilder<String>? empresas) => _$this._empresas = empresas;

  UsuarioAlteracaoBuilder() {
    UsuarioAlteracao._defaults(this);
  }

  UsuarioAlteracaoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _nome = $v.nome;
      _perfil = $v.perfil;
      _ativo = $v.ativo;
      _empresas = $v.empresas?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UsuarioAlteracao other) {
    _$v = other as _$UsuarioAlteracao;
  }

  @override
  void update(void Function(UsuarioAlteracaoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UsuarioAlteracao build() => _build();

  _$UsuarioAlteracao _build() {
    _$UsuarioAlteracao _$result;
    try {
      _$result =
          _$v ??
          _$UsuarioAlteracao._(
            nome: nome,
            perfil: perfil,
            ativo: ativo,
            empresas: _empresas?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'empresas';
        _empresas?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'UsuarioAlteracao',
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
