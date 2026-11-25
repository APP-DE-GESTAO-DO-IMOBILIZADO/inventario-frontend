// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sala_nova.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SalaNova extends SalaNova {
  @override
  final String unidadeId;
  @override
  final String codigo;
  @override
  final String nome;

  factory _$SalaNova([void Function(SalaNovaBuilder)? updates]) =>
      (SalaNovaBuilder()..update(updates))._build();

  _$SalaNova._({
    required this.unidadeId,
    required this.codigo,
    required this.nome,
  }) : super._();
  @override
  SalaNova rebuild(void Function(SalaNovaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SalaNovaBuilder toBuilder() => SalaNovaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SalaNova &&
        unidadeId == other.unidadeId &&
        codigo == other.codigo &&
        nome == other.nome;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, unidadeId.hashCode);
    _$hash = $jc(_$hash, codigo.hashCode);
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SalaNova')
          ..add('unidadeId', unidadeId)
          ..add('codigo', codigo)
          ..add('nome', nome))
        .toString();
  }
}

class SalaNovaBuilder implements Builder<SalaNova, SalaNovaBuilder> {
  _$SalaNova? _$v;

  String? _unidadeId;
  String? get unidadeId => _$this._unidadeId;
  set unidadeId(String? unidadeId) => _$this._unidadeId = unidadeId;

  String? _codigo;
  String? get codigo => _$this._codigo;
  set codigo(String? codigo) => _$this._codigo = codigo;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  SalaNovaBuilder() {
    SalaNova._defaults(this);
  }

  SalaNovaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _unidadeId = $v.unidadeId;
      _codigo = $v.codigo;
      _nome = $v.nome;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SalaNova other) {
    _$v = other as _$SalaNova;
  }

  @override
  void update(void Function(SalaNovaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SalaNova build() => _build();

  _$SalaNova _build() {
    final _$result =
        _$v ??
        _$SalaNova._(
          unidadeId: BuiltValueNullFieldError.checkNotNull(
            unidadeId,
            r'SalaNova',
            'unidadeId',
          ),
          codigo: BuiltValueNullFieldError.checkNotNull(
            codigo,
            r'SalaNova',
            'codigo',
          ),
          nome: BuiltValueNullFieldError.checkNotNull(
            nome,
            r'SalaNova',
            'nome',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
