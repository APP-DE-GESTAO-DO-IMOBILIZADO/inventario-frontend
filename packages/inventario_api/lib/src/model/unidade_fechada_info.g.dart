// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unidade_fechada_info.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UnidadeFechadaInfo extends UnidadeFechadaInfo {
  @override
  final String unidadeId;
  @override
  final DateTime assinadoEm;
  @override
  final String sha256;

  factory _$UnidadeFechadaInfo([
    void Function(UnidadeFechadaInfoBuilder)? updates,
  ]) => (UnidadeFechadaInfoBuilder()..update(updates))._build();

  _$UnidadeFechadaInfo._({
    required this.unidadeId,
    required this.assinadoEm,
    required this.sha256,
  }) : super._();
  @override
  UnidadeFechadaInfo rebuild(
    void Function(UnidadeFechadaInfoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  UnidadeFechadaInfoBuilder toBuilder() =>
      UnidadeFechadaInfoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UnidadeFechadaInfo &&
        unidadeId == other.unidadeId &&
        assinadoEm == other.assinadoEm &&
        sha256 == other.sha256;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, unidadeId.hashCode);
    _$hash = $jc(_$hash, assinadoEm.hashCode);
    _$hash = $jc(_$hash, sha256.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UnidadeFechadaInfo')
          ..add('unidadeId', unidadeId)
          ..add('assinadoEm', assinadoEm)
          ..add('sha256', sha256))
        .toString();
  }
}

class UnidadeFechadaInfoBuilder
    implements Builder<UnidadeFechadaInfo, UnidadeFechadaInfoBuilder> {
  _$UnidadeFechadaInfo? _$v;

  String? _unidadeId;
  String? get unidadeId => _$this._unidadeId;
  set unidadeId(String? unidadeId) => _$this._unidadeId = unidadeId;

  DateTime? _assinadoEm;
  DateTime? get assinadoEm => _$this._assinadoEm;
  set assinadoEm(DateTime? assinadoEm) => _$this._assinadoEm = assinadoEm;

  String? _sha256;
  String? get sha256 => _$this._sha256;
  set sha256(String? sha256) => _$this._sha256 = sha256;

  UnidadeFechadaInfoBuilder() {
    UnidadeFechadaInfo._defaults(this);
  }

  UnidadeFechadaInfoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _unidadeId = $v.unidadeId;
      _assinadoEm = $v.assinadoEm;
      _sha256 = $v.sha256;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UnidadeFechadaInfo other) {
    _$v = other as _$UnidadeFechadaInfo;
  }

  @override
  void update(void Function(UnidadeFechadaInfoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UnidadeFechadaInfo build() => _build();

  _$UnidadeFechadaInfo _build() {
    final _$result =
        _$v ??
        _$UnidadeFechadaInfo._(
          unidadeId: BuiltValueNullFieldError.checkNotNull(
            unidadeId,
            r'UnidadeFechadaInfo',
            'unidadeId',
          ),
          assinadoEm: BuiltValueNullFieldError.checkNotNull(
            assinadoEm,
            r'UnidadeFechadaInfo',
            'assinadoEm',
          ),
          sha256: BuiltValueNullFieldError.checkNotNull(
            sha256,
            r'UnidadeFechadaInfo',
            'sha256',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
