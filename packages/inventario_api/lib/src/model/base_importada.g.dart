// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_importada.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BaseImportada extends BaseImportada {
  @override
  final int bens;
  @override
  final String sha256;

  factory _$BaseImportada([void Function(BaseImportadaBuilder)? updates]) =>
      (BaseImportadaBuilder()..update(updates))._build();

  _$BaseImportada._({required this.bens, required this.sha256}) : super._();
  @override
  BaseImportada rebuild(void Function(BaseImportadaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BaseImportadaBuilder toBuilder() => BaseImportadaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BaseImportada &&
        bens == other.bens &&
        sha256 == other.sha256;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, bens.hashCode);
    _$hash = $jc(_$hash, sha256.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BaseImportada')
          ..add('bens', bens)
          ..add('sha256', sha256))
        .toString();
  }
}

class BaseImportadaBuilder
    implements Builder<BaseImportada, BaseImportadaBuilder> {
  _$BaseImportada? _$v;

  int? _bens;
  int? get bens => _$this._bens;
  set bens(int? bens) => _$this._bens = bens;

  String? _sha256;
  String? get sha256 => _$this._sha256;
  set sha256(String? sha256) => _$this._sha256 = sha256;

  BaseImportadaBuilder() {
    BaseImportada._defaults(this);
  }

  BaseImportadaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _bens = $v.bens;
      _sha256 = $v.sha256;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BaseImportada other) {
    _$v = other as _$BaseImportada;
  }

  @override
  void update(void Function(BaseImportadaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BaseImportada build() => _build();

  _$BaseImportada _build() {
    final _$result =
        _$v ??
        _$BaseImportada._(
          bens: BuiltValueNullFieldError.checkNotNull(
            bens,
            r'BaseImportada',
            'bens',
          ),
          sha256: BuiltValueNullFieldError.checkNotNull(
            sha256,
            r'BaseImportada',
            'sha256',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
