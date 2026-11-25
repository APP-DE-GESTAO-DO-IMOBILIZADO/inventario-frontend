// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lote_leituras.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LoteLeituras extends LoteLeituras {
  @override
  final String? aparelho;
  @override
  final BuiltList<LeituraEntrada> leituras;

  factory _$LoteLeituras([void Function(LoteLeiturasBuilder)? updates]) =>
      (LoteLeiturasBuilder()..update(updates))._build();

  _$LoteLeituras._({this.aparelho, required this.leituras}) : super._();
  @override
  LoteLeituras rebuild(void Function(LoteLeiturasBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LoteLeiturasBuilder toBuilder() => LoteLeiturasBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LoteLeituras &&
        aparelho == other.aparelho &&
        leituras == other.leituras;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, aparelho.hashCode);
    _$hash = $jc(_$hash, leituras.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LoteLeituras')
          ..add('aparelho', aparelho)
          ..add('leituras', leituras))
        .toString();
  }
}

class LoteLeiturasBuilder
    implements Builder<LoteLeituras, LoteLeiturasBuilder> {
  _$LoteLeituras? _$v;

  String? _aparelho;
  String? get aparelho => _$this._aparelho;
  set aparelho(String? aparelho) => _$this._aparelho = aparelho;

  ListBuilder<LeituraEntrada>? _leituras;
  ListBuilder<LeituraEntrada> get leituras =>
      _$this._leituras ??= ListBuilder<LeituraEntrada>();
  set leituras(ListBuilder<LeituraEntrada>? leituras) =>
      _$this._leituras = leituras;

  LoteLeiturasBuilder() {
    LoteLeituras._defaults(this);
  }

  LoteLeiturasBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _aparelho = $v.aparelho;
      _leituras = $v.leituras.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LoteLeituras other) {
    _$v = other as _$LoteLeituras;
  }

  @override
  void update(void Function(LoteLeiturasBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LoteLeituras build() => _build();

  _$LoteLeituras _build() {
    _$LoteLeituras _$result;
    try {
      _$result =
          _$v ??
          _$LoteLeituras._(aparelho: aparelho, leituras: leituras.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'leituras';
        leituras.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'LoteLeituras',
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
