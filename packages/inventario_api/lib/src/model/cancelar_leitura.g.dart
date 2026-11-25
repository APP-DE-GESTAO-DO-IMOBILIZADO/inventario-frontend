// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancelar_leitura.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CancelarLeitura extends CancelarLeitura {
  @override
  final String motivo;

  factory _$CancelarLeitura([void Function(CancelarLeituraBuilder)? updates]) =>
      (CancelarLeituraBuilder()..update(updates))._build();

  _$CancelarLeitura._({required this.motivo}) : super._();
  @override
  CancelarLeitura rebuild(void Function(CancelarLeituraBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CancelarLeituraBuilder toBuilder() => CancelarLeituraBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CancelarLeitura && motivo == other.motivo;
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
      r'CancelarLeitura',
    )..add('motivo', motivo)).toString();
  }
}

class CancelarLeituraBuilder
    implements Builder<CancelarLeitura, CancelarLeituraBuilder> {
  _$CancelarLeitura? _$v;

  String? _motivo;
  String? get motivo => _$this._motivo;
  set motivo(String? motivo) => _$this._motivo = motivo;

  CancelarLeituraBuilder() {
    CancelarLeitura._defaults(this);
  }

  CancelarLeituraBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _motivo = $v.motivo;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CancelarLeitura other) {
    _$v = other as _$CancelarLeitura;
  }

  @override
  void update(void Function(CancelarLeituraBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CancelarLeitura build() => _build();

  _$CancelarLeitura _build() {
    final _$result =
        _$v ??
        _$CancelarLeitura._(
          motivo: BuiltValueNullFieldError.checkNotNull(
            motivo,
            r'CancelarLeitura',
            'motivo',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
