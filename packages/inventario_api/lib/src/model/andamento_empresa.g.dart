// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'andamento_empresa.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AndamentoEmpresa extends AndamentoEmpresa {
  @override
  final String empresaId;
  @override
  final int inventarios;
  @override
  final int salas;
  @override
  final int fechadas;

  factory _$AndamentoEmpresa([
    void Function(AndamentoEmpresaBuilder)? updates,
  ]) => (AndamentoEmpresaBuilder()..update(updates))._build();

  _$AndamentoEmpresa._({
    required this.empresaId,
    required this.inventarios,
    required this.salas,
    required this.fechadas,
  }) : super._();
  @override
  AndamentoEmpresa rebuild(void Function(AndamentoEmpresaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AndamentoEmpresaBuilder toBuilder() =>
      AndamentoEmpresaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AndamentoEmpresa &&
        empresaId == other.empresaId &&
        inventarios == other.inventarios &&
        salas == other.salas &&
        fechadas == other.fechadas;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, empresaId.hashCode);
    _$hash = $jc(_$hash, inventarios.hashCode);
    _$hash = $jc(_$hash, salas.hashCode);
    _$hash = $jc(_$hash, fechadas.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AndamentoEmpresa')
          ..add('empresaId', empresaId)
          ..add('inventarios', inventarios)
          ..add('salas', salas)
          ..add('fechadas', fechadas))
        .toString();
  }
}

class AndamentoEmpresaBuilder
    implements Builder<AndamentoEmpresa, AndamentoEmpresaBuilder> {
  _$AndamentoEmpresa? _$v;

  String? _empresaId;
  String? get empresaId => _$this._empresaId;
  set empresaId(String? empresaId) => _$this._empresaId = empresaId;

  int? _inventarios;
  int? get inventarios => _$this._inventarios;
  set inventarios(int? inventarios) => _$this._inventarios = inventarios;

  int? _salas;
  int? get salas => _$this._salas;
  set salas(int? salas) => _$this._salas = salas;

  int? _fechadas;
  int? get fechadas => _$this._fechadas;
  set fechadas(int? fechadas) => _$this._fechadas = fechadas;

  AndamentoEmpresaBuilder() {
    AndamentoEmpresa._defaults(this);
  }

  AndamentoEmpresaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _empresaId = $v.empresaId;
      _inventarios = $v.inventarios;
      _salas = $v.salas;
      _fechadas = $v.fechadas;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AndamentoEmpresa other) {
    _$v = other as _$AndamentoEmpresa;
  }

  @override
  void update(void Function(AndamentoEmpresaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AndamentoEmpresa build() => _build();

  _$AndamentoEmpresa _build() {
    final _$result =
        _$v ??
        _$AndamentoEmpresa._(
          empresaId: BuiltValueNullFieldError.checkNotNull(
            empresaId,
            r'AndamentoEmpresa',
            'empresaId',
          ),
          inventarios: BuiltValueNullFieldError.checkNotNull(
            inventarios,
            r'AndamentoEmpresa',
            'inventarios',
          ),
          salas: BuiltValueNullFieldError.checkNotNull(
            salas,
            r'AndamentoEmpresa',
            'salas',
          ),
          fechadas: BuiltValueNullFieldError.checkNotNull(
            fechadas,
            r'AndamentoEmpresa',
            'fechadas',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
