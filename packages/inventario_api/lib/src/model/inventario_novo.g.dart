// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventario_novo.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$InventarioNovo extends InventarioNovo {
  @override
  final String nome;

  factory _$InventarioNovo([void Function(InventarioNovoBuilder)? updates]) =>
      (InventarioNovoBuilder()..update(updates))._build();

  _$InventarioNovo._({required this.nome}) : super._();
  @override
  InventarioNovo rebuild(void Function(InventarioNovoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  InventarioNovoBuilder toBuilder() => InventarioNovoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InventarioNovo && nome == other.nome;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'InventarioNovo',
    )..add('nome', nome)).toString();
  }
}

class InventarioNovoBuilder
    implements Builder<InventarioNovo, InventarioNovoBuilder> {
  _$InventarioNovo? _$v;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  InventarioNovoBuilder() {
    InventarioNovo._defaults(this);
  }

  InventarioNovoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _nome = $v.nome;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InventarioNovo other) {
    _$v = other as _$InventarioNovo;
  }

  @override
  void update(void Function(InventarioNovoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InventarioNovo build() => _build();

  _$InventarioNovo _build() {
    final _$result =
        _$v ??
        _$InventarioNovo._(
          nome: BuiltValueNullFieldError.checkNotNull(
            nome,
            r'InventarioNovo',
            'nome',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
