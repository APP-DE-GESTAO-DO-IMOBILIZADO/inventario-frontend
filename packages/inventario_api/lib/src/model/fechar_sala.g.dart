// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fechar_sala.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FecharSala extends FecharSala {
  @override
  final String? referenciaAssinatura;

  factory _$FecharSala([void Function(FecharSalaBuilder)? updates]) =>
      (FecharSalaBuilder()..update(updates))._build();

  _$FecharSala._({this.referenciaAssinatura}) : super._();
  @override
  FecharSala rebuild(void Function(FecharSalaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FecharSalaBuilder toBuilder() => FecharSalaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FecharSala &&
        referenciaAssinatura == other.referenciaAssinatura;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, referenciaAssinatura.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'FecharSala',
    )..add('referenciaAssinatura', referenciaAssinatura)).toString();
  }
}

class FecharSalaBuilder implements Builder<FecharSala, FecharSalaBuilder> {
  _$FecharSala? _$v;

  String? _referenciaAssinatura;
  String? get referenciaAssinatura => _$this._referenciaAssinatura;
  set referenciaAssinatura(String? referenciaAssinatura) =>
      _$this._referenciaAssinatura = referenciaAssinatura;

  FecharSalaBuilder() {
    FecharSala._defaults(this);
  }

  FecharSalaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _referenciaAssinatura = $v.referenciaAssinatura;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FecharSala other) {
    _$v = other as _$FecharSala;
  }

  @override
  void update(void Function(FecharSalaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FecharSala build() => _build();

  _$FecharSala _build() {
    final _$result =
        _$v ?? _$FecharSala._(referenciaAssinatura: referenciaAssinatura);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
