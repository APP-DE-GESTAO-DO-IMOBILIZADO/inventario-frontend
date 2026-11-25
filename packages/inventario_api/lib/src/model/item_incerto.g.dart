// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_incerto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ItemIncerto extends ItemIncerto {
  @override
  final String categoria;
  @override
  final String? setor;
  @override
  final String motivo;

  factory _$ItemIncerto([void Function(ItemIncertoBuilder)? updates]) =>
      (ItemIncertoBuilder()..update(updates))._build();

  _$ItemIncerto._({required this.categoria, this.setor, required this.motivo})
    : super._();
  @override
  ItemIncerto rebuild(void Function(ItemIncertoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ItemIncertoBuilder toBuilder() => ItemIncertoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ItemIncerto &&
        categoria == other.categoria &&
        setor == other.setor &&
        motivo == other.motivo;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, categoria.hashCode);
    _$hash = $jc(_$hash, setor.hashCode);
    _$hash = $jc(_$hash, motivo.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ItemIncerto')
          ..add('categoria', categoria)
          ..add('setor', setor)
          ..add('motivo', motivo))
        .toString();
  }
}

class ItemIncertoBuilder implements Builder<ItemIncerto, ItemIncertoBuilder> {
  _$ItemIncerto? _$v;

  String? _categoria;
  String? get categoria => _$this._categoria;
  set categoria(String? categoria) => _$this._categoria = categoria;

  String? _setor;
  String? get setor => _$this._setor;
  set setor(String? setor) => _$this._setor = setor;

  String? _motivo;
  String? get motivo => _$this._motivo;
  set motivo(String? motivo) => _$this._motivo = motivo;

  ItemIncertoBuilder() {
    ItemIncerto._defaults(this);
  }

  ItemIncertoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _categoria = $v.categoria;
      _setor = $v.setor;
      _motivo = $v.motivo;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ItemIncerto other) {
    _$v = other as _$ItemIncerto;
  }

  @override
  void update(void Function(ItemIncertoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ItemIncerto build() => _build();

  _$ItemIncerto _build() {
    final _$result =
        _$v ??
        _$ItemIncerto._(
          categoria: BuiltValueNullFieldError.checkNotNull(
            categoria,
            r'ItemIncerto',
            'categoria',
          ),
          setor: setor,
          motivo: BuiltValueNullFieldError.checkNotNull(
            motivo,
            r'ItemIncerto',
            'motivo',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
