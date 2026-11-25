// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unidade_fechada.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UnidadeFechada extends UnidadeFechada {
  @override
  final String sha256;
  @override
  final int salas;

  factory _$UnidadeFechada([void Function(UnidadeFechadaBuilder)? updates]) =>
      (UnidadeFechadaBuilder()..update(updates))._build();

  _$UnidadeFechada._({required this.sha256, required this.salas}) : super._();
  @override
  UnidadeFechada rebuild(void Function(UnidadeFechadaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UnidadeFechadaBuilder toBuilder() => UnidadeFechadaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UnidadeFechada &&
        sha256 == other.sha256 &&
        salas == other.salas;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sha256.hashCode);
    _$hash = $jc(_$hash, salas.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UnidadeFechada')
          ..add('sha256', sha256)
          ..add('salas', salas))
        .toString();
  }
}

class UnidadeFechadaBuilder
    implements Builder<UnidadeFechada, UnidadeFechadaBuilder> {
  _$UnidadeFechada? _$v;

  String? _sha256;
  String? get sha256 => _$this._sha256;
  set sha256(String? sha256) => _$this._sha256 = sha256;

  int? _salas;
  int? get salas => _$this._salas;
  set salas(int? salas) => _$this._salas = salas;

  UnidadeFechadaBuilder() {
    UnidadeFechada._defaults(this);
  }

  UnidadeFechadaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sha256 = $v.sha256;
      _salas = $v.salas;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UnidadeFechada other) {
    _$v = other as _$UnidadeFechada;
  }

  @override
  void update(void Function(UnidadeFechadaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UnidadeFechada build() => _build();

  _$UnidadeFechada _build() {
    final _$result =
        _$v ??
        _$UnidadeFechada._(
          sha256: BuiltValueNullFieldError.checkNotNull(
            sha256,
            r'UnidadeFechada',
            'sha256',
          ),
          salas: BuiltValueNullFieldError.checkNotNull(
            salas,
            r'UnidadeFechada',
            'salas',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
