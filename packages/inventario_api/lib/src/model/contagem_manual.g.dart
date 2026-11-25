// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contagem_manual.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ContagemManual extends ContagemManual {
  @override
  final BuiltMap<String, int> contagem;

  factory _$ContagemManual([void Function(ContagemManualBuilder)? updates]) =>
      (ContagemManualBuilder()..update(updates))._build();

  _$ContagemManual._({required this.contagem}) : super._();
  @override
  ContagemManual rebuild(void Function(ContagemManualBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ContagemManualBuilder toBuilder() => ContagemManualBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ContagemManual && contagem == other.contagem;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, contagem.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ContagemManual',
    )..add('contagem', contagem)).toString();
  }
}

class ContagemManualBuilder
    implements Builder<ContagemManual, ContagemManualBuilder> {
  _$ContagemManual? _$v;

  MapBuilder<String, int>? _contagem;
  MapBuilder<String, int> get contagem =>
      _$this._contagem ??= MapBuilder<String, int>();
  set contagem(MapBuilder<String, int>? contagem) =>
      _$this._contagem = contagem;

  ContagemManualBuilder() {
    ContagemManual._defaults(this);
  }

  ContagemManualBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _contagem = $v.contagem.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ContagemManual other) {
    _$v = other as _$ContagemManual;
  }

  @override
  void update(void Function(ContagemManualBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ContagemManual build() => _build();

  _$ContagemManual _build() {
    _$ContagemManual _$result;
    try {
      _$result = _$v ?? _$ContagemManual._(contagem: contagem.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'contagem';
        contagem.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ContagemManual',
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
