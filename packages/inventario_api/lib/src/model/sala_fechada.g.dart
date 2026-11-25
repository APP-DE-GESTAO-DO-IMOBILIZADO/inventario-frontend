// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sala_fechada.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SalaFechada extends SalaFechada {
  @override
  final String sha256;
  @override
  final int pendenciasJustificadas;

  factory _$SalaFechada([void Function(SalaFechadaBuilder)? updates]) =>
      (SalaFechadaBuilder()..update(updates))._build();

  _$SalaFechada._({required this.sha256, required this.pendenciasJustificadas})
    : super._();
  @override
  SalaFechada rebuild(void Function(SalaFechadaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SalaFechadaBuilder toBuilder() => SalaFechadaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SalaFechada &&
        sha256 == other.sha256 &&
        pendenciasJustificadas == other.pendenciasJustificadas;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sha256.hashCode);
    _$hash = $jc(_$hash, pendenciasJustificadas.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SalaFechada')
          ..add('sha256', sha256)
          ..add('pendenciasJustificadas', pendenciasJustificadas))
        .toString();
  }
}

class SalaFechadaBuilder implements Builder<SalaFechada, SalaFechadaBuilder> {
  _$SalaFechada? _$v;

  String? _sha256;
  String? get sha256 => _$this._sha256;
  set sha256(String? sha256) => _$this._sha256 = sha256;

  int? _pendenciasJustificadas;
  int? get pendenciasJustificadas => _$this._pendenciasJustificadas;
  set pendenciasJustificadas(int? pendenciasJustificadas) =>
      _$this._pendenciasJustificadas = pendenciasJustificadas;

  SalaFechadaBuilder() {
    SalaFechada._defaults(this);
  }

  SalaFechadaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sha256 = $v.sha256;
      _pendenciasJustificadas = $v.pendenciasJustificadas;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SalaFechada other) {
    _$v = other as _$SalaFechada;
  }

  @override
  void update(void Function(SalaFechadaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SalaFechada build() => _build();

  _$SalaFechada _build() {
    final _$result =
        _$v ??
        _$SalaFechada._(
          sha256: BuiltValueNullFieldError.checkNotNull(
            sha256,
            r'SalaFechada',
            'sha256',
          ),
          pendenciasJustificadas: BuiltValueNullFieldError.checkNotNull(
            pendenciasJustificadas,
            r'SalaFechada',
            'pendenciasJustificadas',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
