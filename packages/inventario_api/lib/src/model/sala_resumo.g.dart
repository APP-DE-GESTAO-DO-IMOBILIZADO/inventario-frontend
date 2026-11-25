// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sala_resumo.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SalaResumo extends SalaResumo {
  @override
  final String id;
  @override
  final String codigo;
  @override
  final String nome;

  factory _$SalaResumo([void Function(SalaResumoBuilder)? updates]) =>
      (SalaResumoBuilder()..update(updates))._build();

  _$SalaResumo._({required this.id, required this.codigo, required this.nome})
    : super._();
  @override
  SalaResumo rebuild(void Function(SalaResumoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SalaResumoBuilder toBuilder() => SalaResumoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SalaResumo &&
        id == other.id &&
        codigo == other.codigo &&
        nome == other.nome;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, codigo.hashCode);
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SalaResumo')
          ..add('id', id)
          ..add('codigo', codigo)
          ..add('nome', nome))
        .toString();
  }
}

class SalaResumoBuilder implements Builder<SalaResumo, SalaResumoBuilder> {
  _$SalaResumo? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _codigo;
  String? get codigo => _$this._codigo;
  set codigo(String? codigo) => _$this._codigo = codigo;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  SalaResumoBuilder() {
    SalaResumo._defaults(this);
  }

  SalaResumoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _codigo = $v.codigo;
      _nome = $v.nome;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SalaResumo other) {
    _$v = other as _$SalaResumo;
  }

  @override
  void update(void Function(SalaResumoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SalaResumo build() => _build();

  _$SalaResumo _build() {
    final _$result =
        _$v ??
        _$SalaResumo._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'SalaResumo', 'id'),
          codigo: BuiltValueNullFieldError.checkNotNull(
            codigo,
            r'SalaResumo',
            'codigo',
          ),
          nome: BuiltValueNullFieldError.checkNotNull(
            nome,
            r'SalaResumo',
            'nome',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
