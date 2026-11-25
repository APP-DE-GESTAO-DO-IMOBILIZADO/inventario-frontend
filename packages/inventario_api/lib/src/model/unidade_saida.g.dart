// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unidade_saida.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UnidadeSaida extends UnidadeSaida {
  @override
  final String id;
  @override
  final String empresaId;
  @override
  final String codigo;
  @override
  final String nome;

  factory _$UnidadeSaida([void Function(UnidadeSaidaBuilder)? updates]) =>
      (UnidadeSaidaBuilder()..update(updates))._build();

  _$UnidadeSaida._({
    required this.id,
    required this.empresaId,
    required this.codigo,
    required this.nome,
  }) : super._();
  @override
  UnidadeSaida rebuild(void Function(UnidadeSaidaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UnidadeSaidaBuilder toBuilder() => UnidadeSaidaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UnidadeSaida &&
        id == other.id &&
        empresaId == other.empresaId &&
        codigo == other.codigo &&
        nome == other.nome;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, empresaId.hashCode);
    _$hash = $jc(_$hash, codigo.hashCode);
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UnidadeSaida')
          ..add('id', id)
          ..add('empresaId', empresaId)
          ..add('codigo', codigo)
          ..add('nome', nome))
        .toString();
  }
}

class UnidadeSaidaBuilder
    implements Builder<UnidadeSaida, UnidadeSaidaBuilder> {
  _$UnidadeSaida? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _empresaId;
  String? get empresaId => _$this._empresaId;
  set empresaId(String? empresaId) => _$this._empresaId = empresaId;

  String? _codigo;
  String? get codigo => _$this._codigo;
  set codigo(String? codigo) => _$this._codigo = codigo;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  UnidadeSaidaBuilder() {
    UnidadeSaida._defaults(this);
  }

  UnidadeSaidaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _empresaId = $v.empresaId;
      _codigo = $v.codigo;
      _nome = $v.nome;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UnidadeSaida other) {
    _$v = other as _$UnidadeSaida;
  }

  @override
  void update(void Function(UnidadeSaidaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UnidadeSaida build() => _build();

  _$UnidadeSaida _build() {
    final _$result =
        _$v ??
        _$UnidadeSaida._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'UnidadeSaida', 'id'),
          empresaId: BuiltValueNullFieldError.checkNotNull(
            empresaId,
            r'UnidadeSaida',
            'empresaId',
          ),
          codigo: BuiltValueNullFieldError.checkNotNull(
            codigo,
            r'UnidadeSaida',
            'codigo',
          ),
          nome: BuiltValueNullFieldError.checkNotNull(
            nome,
            r'UnidadeSaida',
            'nome',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
