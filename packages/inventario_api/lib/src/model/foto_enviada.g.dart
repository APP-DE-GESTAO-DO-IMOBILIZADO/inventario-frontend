// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'foto_enviada.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FotoEnviada extends FotoEnviada {
  @override
  final String id;
  @override
  final String sha256;
  @override
  final String chave;
  @override
  final bool gpsRemovido;

  factory _$FotoEnviada([void Function(FotoEnviadaBuilder)? updates]) =>
      (FotoEnviadaBuilder()..update(updates))._build();

  _$FotoEnviada._({
    required this.id,
    required this.sha256,
    required this.chave,
    required this.gpsRemovido,
  }) : super._();
  @override
  FotoEnviada rebuild(void Function(FotoEnviadaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FotoEnviadaBuilder toBuilder() => FotoEnviadaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FotoEnviada &&
        id == other.id &&
        sha256 == other.sha256 &&
        chave == other.chave &&
        gpsRemovido == other.gpsRemovido;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, sha256.hashCode);
    _$hash = $jc(_$hash, chave.hashCode);
    _$hash = $jc(_$hash, gpsRemovido.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FotoEnviada')
          ..add('id', id)
          ..add('sha256', sha256)
          ..add('chave', chave)
          ..add('gpsRemovido', gpsRemovido))
        .toString();
  }
}

class FotoEnviadaBuilder implements Builder<FotoEnviada, FotoEnviadaBuilder> {
  _$FotoEnviada? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _sha256;
  String? get sha256 => _$this._sha256;
  set sha256(String? sha256) => _$this._sha256 = sha256;

  String? _chave;
  String? get chave => _$this._chave;
  set chave(String? chave) => _$this._chave = chave;

  bool? _gpsRemovido;
  bool? get gpsRemovido => _$this._gpsRemovido;
  set gpsRemovido(bool? gpsRemovido) => _$this._gpsRemovido = gpsRemovido;

  FotoEnviadaBuilder() {
    FotoEnviada._defaults(this);
  }

  FotoEnviadaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _sha256 = $v.sha256;
      _chave = $v.chave;
      _gpsRemovido = $v.gpsRemovido;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FotoEnviada other) {
    _$v = other as _$FotoEnviada;
  }

  @override
  void update(void Function(FotoEnviadaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FotoEnviada build() => _build();

  _$FotoEnviada _build() {
    final _$result =
        _$v ??
        _$FotoEnviada._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'FotoEnviada', 'id'),
          sha256: BuiltValueNullFieldError.checkNotNull(
            sha256,
            r'FotoEnviada',
            'sha256',
          ),
          chave: BuiltValueNullFieldError.checkNotNull(
            chave,
            r'FotoEnviada',
            'chave',
          ),
          gpsRemovido: BuiltValueNullFieldError.checkNotNull(
            gpsRemovido,
            r'FotoEnviada',
            'gpsRemovido',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
