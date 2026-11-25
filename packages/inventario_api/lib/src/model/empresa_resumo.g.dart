// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'empresa_resumo.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$EmpresaResumo extends EmpresaResumo {
  @override
  final String id;
  @override
  final String nome;

  factory _$EmpresaResumo([void Function(EmpresaResumoBuilder)? updates]) =>
      (EmpresaResumoBuilder()..update(updates))._build();

  _$EmpresaResumo._({required this.id, required this.nome}) : super._();
  @override
  EmpresaResumo rebuild(void Function(EmpresaResumoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  EmpresaResumoBuilder toBuilder() => EmpresaResumoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is EmpresaResumo && id == other.id && nome == other.nome;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'EmpresaResumo')
          ..add('id', id)
          ..add('nome', nome))
        .toString();
  }
}

class EmpresaResumoBuilder
    implements Builder<EmpresaResumo, EmpresaResumoBuilder> {
  _$EmpresaResumo? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  EmpresaResumoBuilder() {
    EmpresaResumo._defaults(this);
  }

  EmpresaResumoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _nome = $v.nome;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(EmpresaResumo other) {
    _$v = other as _$EmpresaResumo;
  }

  @override
  void update(void Function(EmpresaResumoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  EmpresaResumo build() => _build();

  _$EmpresaResumo _build() {
    final _$result =
        _$v ??
        _$EmpresaResumo._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'EmpresaResumo', 'id'),
          nome: BuiltValueNullFieldError.checkNotNull(
            nome,
            r'EmpresaResumo',
            'nome',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
