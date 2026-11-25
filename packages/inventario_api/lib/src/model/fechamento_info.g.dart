// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fechamento_info.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FechamentoInfo extends FechamentoInfo {
  @override
  final String sha256;
  @override
  final DateTime assinadoEm;
  @override
  final String responsavelId;

  factory _$FechamentoInfo([void Function(FechamentoInfoBuilder)? updates]) =>
      (FechamentoInfoBuilder()..update(updates))._build();

  _$FechamentoInfo._({
    required this.sha256,
    required this.assinadoEm,
    required this.responsavelId,
  }) : super._();
  @override
  FechamentoInfo rebuild(void Function(FechamentoInfoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FechamentoInfoBuilder toBuilder() => FechamentoInfoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FechamentoInfo &&
        sha256 == other.sha256 &&
        assinadoEm == other.assinadoEm &&
        responsavelId == other.responsavelId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sha256.hashCode);
    _$hash = $jc(_$hash, assinadoEm.hashCode);
    _$hash = $jc(_$hash, responsavelId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FechamentoInfo')
          ..add('sha256', sha256)
          ..add('assinadoEm', assinadoEm)
          ..add('responsavelId', responsavelId))
        .toString();
  }
}

class FechamentoInfoBuilder
    implements Builder<FechamentoInfo, FechamentoInfoBuilder> {
  _$FechamentoInfo? _$v;

  String? _sha256;
  String? get sha256 => _$this._sha256;
  set sha256(String? sha256) => _$this._sha256 = sha256;

  DateTime? _assinadoEm;
  DateTime? get assinadoEm => _$this._assinadoEm;
  set assinadoEm(DateTime? assinadoEm) => _$this._assinadoEm = assinadoEm;

  String? _responsavelId;
  String? get responsavelId => _$this._responsavelId;
  set responsavelId(String? responsavelId) =>
      _$this._responsavelId = responsavelId;

  FechamentoInfoBuilder() {
    FechamentoInfo._defaults(this);
  }

  FechamentoInfoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sha256 = $v.sha256;
      _assinadoEm = $v.assinadoEm;
      _responsavelId = $v.responsavelId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FechamentoInfo other) {
    _$v = other as _$FechamentoInfo;
  }

  @override
  void update(void Function(FechamentoInfoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FechamentoInfo build() => _build();

  _$FechamentoInfo _build() {
    final _$result =
        _$v ??
        _$FechamentoInfo._(
          sha256: BuiltValueNullFieldError.checkNotNull(
            sha256,
            r'FechamentoInfo',
            'sha256',
          ),
          assinadoEm: BuiltValueNullFieldError.checkNotNull(
            assinadoEm,
            r'FechamentoInfo',
            'assinadoEm',
          ),
          responsavelId: BuiltValueNullFieldError.checkNotNull(
            responsavelId,
            r'FechamentoInfo',
            'responsavelId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
