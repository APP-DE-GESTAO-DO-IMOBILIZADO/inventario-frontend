// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'foto_analise.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FotoAnalise extends FotoAnalise {
  @override
  final String fotoId;
  @override
  final String? setor;

  factory _$FotoAnalise([void Function(FotoAnaliseBuilder)? updates]) =>
      (FotoAnaliseBuilder()..update(updates))._build();

  _$FotoAnalise._({required this.fotoId, this.setor}) : super._();
  @override
  FotoAnalise rebuild(void Function(FotoAnaliseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FotoAnaliseBuilder toBuilder() => FotoAnaliseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FotoAnalise &&
        fotoId == other.fotoId &&
        setor == other.setor;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fotoId.hashCode);
    _$hash = $jc(_$hash, setor.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FotoAnalise')
          ..add('fotoId', fotoId)
          ..add('setor', setor))
        .toString();
  }
}

class FotoAnaliseBuilder implements Builder<FotoAnalise, FotoAnaliseBuilder> {
  _$FotoAnalise? _$v;

  String? _fotoId;
  String? get fotoId => _$this._fotoId;
  set fotoId(String? fotoId) => _$this._fotoId = fotoId;

  String? _setor;
  String? get setor => _$this._setor;
  set setor(String? setor) => _$this._setor = setor;

  FotoAnaliseBuilder() {
    FotoAnalise._defaults(this);
  }

  FotoAnaliseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fotoId = $v.fotoId;
      _setor = $v.setor;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FotoAnalise other) {
    _$v = other as _$FotoAnalise;
  }

  @override
  void update(void Function(FotoAnaliseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FotoAnalise build() => _build();

  _$FotoAnalise _build() {
    final _$result =
        _$v ??
        _$FotoAnalise._(
          fotoId: BuiltValueNullFieldError.checkNotNull(
            fotoId,
            r'FotoAnalise',
            'fotoId',
          ),
          setor: setor,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
