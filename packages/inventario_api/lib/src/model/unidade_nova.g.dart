// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unidade_nova.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UnidadeNova extends UnidadeNova {
  @override
  final String codigo;
  @override
  final String nome;

  factory _$UnidadeNova([void Function(UnidadeNovaBuilder)? updates]) =>
      (UnidadeNovaBuilder()..update(updates))._build();

  _$UnidadeNova._({required this.codigo, required this.nome}) : super._();
  @override
  UnidadeNova rebuild(void Function(UnidadeNovaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UnidadeNovaBuilder toBuilder() => UnidadeNovaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UnidadeNova && codigo == other.codigo && nome == other.nome;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, codigo.hashCode);
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UnidadeNova')
          ..add('codigo', codigo)
          ..add('nome', nome))
        .toString();
  }
}

class UnidadeNovaBuilder implements Builder<UnidadeNova, UnidadeNovaBuilder> {
  _$UnidadeNova? _$v;

  String? _codigo;
  String? get codigo => _$this._codigo;
  set codigo(String? codigo) => _$this._codigo = codigo;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  UnidadeNovaBuilder() {
    UnidadeNova._defaults(this);
  }

  UnidadeNovaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _codigo = $v.codigo;
      _nome = $v.nome;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UnidadeNova other) {
    _$v = other as _$UnidadeNova;
  }

  @override
  void update(void Function(UnidadeNovaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UnidadeNova build() => _build();

  _$UnidadeNova _build() {
    final _$result =
        _$v ??
        _$UnidadeNova._(
          codigo: BuiltValueNullFieldError.checkNotNull(
            codigo,
            r'UnidadeNova',
            'codigo',
          ),
          nome: BuiltValueNullFieldError.checkNotNull(
            nome,
            r'UnidadeNova',
            'nome',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
