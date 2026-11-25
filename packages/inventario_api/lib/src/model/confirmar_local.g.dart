// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'confirmar_local.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConfirmarLocal extends ConfirmarLocal {
  @override
  final String codigo;

  factory _$ConfirmarLocal([void Function(ConfirmarLocalBuilder)? updates]) =>
      (ConfirmarLocalBuilder()..update(updates))._build();

  _$ConfirmarLocal._({required this.codigo}) : super._();
  @override
  ConfirmarLocal rebuild(void Function(ConfirmarLocalBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ConfirmarLocalBuilder toBuilder() => ConfirmarLocalBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConfirmarLocal && codigo == other.codigo;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, codigo.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ConfirmarLocal',
    )..add('codigo', codigo)).toString();
  }
}

class ConfirmarLocalBuilder
    implements Builder<ConfirmarLocal, ConfirmarLocalBuilder> {
  _$ConfirmarLocal? _$v;

  String? _codigo;
  String? get codigo => _$this._codigo;
  set codigo(String? codigo) => _$this._codigo = codigo;

  ConfirmarLocalBuilder() {
    ConfirmarLocal._defaults(this);
  }

  ConfirmarLocalBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _codigo = $v.codigo;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConfirmarLocal other) {
    _$v = other as _$ConfirmarLocal;
  }

  @override
  void update(void Function(ConfirmarLocalBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConfirmarLocal build() => _build();

  _$ConfirmarLocal _build() {
    final _$result =
        _$v ??
        _$ConfirmarLocal._(
          codigo: BuiltValueNullFieldError.checkNotNull(
            codigo,
            r'ConfirmarLocal',
            'codigo',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
