// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sala_alteracao.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SalaAlteracao extends SalaAlteracao {
  @override
  final String? nome;
  @override
  final bool? ativo;

  factory _$SalaAlteracao([void Function(SalaAlteracaoBuilder)? updates]) =>
      (SalaAlteracaoBuilder()..update(updates))._build();

  _$SalaAlteracao._({this.nome, this.ativo}) : super._();
  @override
  SalaAlteracao rebuild(void Function(SalaAlteracaoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SalaAlteracaoBuilder toBuilder() => SalaAlteracaoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SalaAlteracao && nome == other.nome && ativo == other.ativo;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jc(_$hash, ativo.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SalaAlteracao')
          ..add('nome', nome)
          ..add('ativo', ativo))
        .toString();
  }
}

class SalaAlteracaoBuilder
    implements Builder<SalaAlteracao, SalaAlteracaoBuilder> {
  _$SalaAlteracao? _$v;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  bool? _ativo;
  bool? get ativo => _$this._ativo;
  set ativo(bool? ativo) => _$this._ativo = ativo;

  SalaAlteracaoBuilder() {
    SalaAlteracao._defaults(this);
  }

  SalaAlteracaoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _nome = $v.nome;
      _ativo = $v.ativo;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SalaAlteracao other) {
    _$v = other as _$SalaAlteracao;
  }

  @override
  void update(void Function(SalaAlteracaoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SalaAlteracao build() => _build();

  _$SalaAlteracao _build() {
    final _$result = _$v ?? _$SalaAlteracao._(nome: nome, ativo: ativo);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
