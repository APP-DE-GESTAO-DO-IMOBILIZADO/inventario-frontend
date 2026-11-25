// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reabrir_sala.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReabrirSala extends ReabrirSala {
  @override
  final String motivo;

  factory _$ReabrirSala([void Function(ReabrirSalaBuilder)? updates]) =>
      (ReabrirSalaBuilder()..update(updates))._build();

  _$ReabrirSala._({required this.motivo}) : super._();
  @override
  ReabrirSala rebuild(void Function(ReabrirSalaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ReabrirSalaBuilder toBuilder() => ReabrirSalaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReabrirSala && motivo == other.motivo;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, motivo.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ReabrirSala',
    )..add('motivo', motivo)).toString();
  }
}

class ReabrirSalaBuilder implements Builder<ReabrirSala, ReabrirSalaBuilder> {
  _$ReabrirSala? _$v;

  String? _motivo;
  String? get motivo => _$this._motivo;
  set motivo(String? motivo) => _$this._motivo = motivo;

  ReabrirSalaBuilder() {
    ReabrirSala._defaults(this);
  }

  ReabrirSalaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _motivo = $v.motivo;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReabrirSala other) {
    _$v = other as _$ReabrirSala;
  }

  @override
  void update(void Function(ReabrirSalaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReabrirSala build() => _build();

  _$ReabrirSala _build() {
    final _$result =
        _$v ??
        _$ReabrirSala._(
          motivo: BuiltValueNullFieldError.checkNotNull(
            motivo,
            r'ReabrirSala',
            'motivo',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
