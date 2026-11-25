// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conciliacao_inventario.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConciliacaoInventario extends ConciliacaoInventario {
  @override
  final BuiltMap<String, int> resumo;
  @override
  final bool completo;
  @override
  final BuiltList<String> salasSemInventario;
  @override
  final BuiltList<AlertaSaida> alertas;

  factory _$ConciliacaoInventario([
    void Function(ConciliacaoInventarioBuilder)? updates,
  ]) => (ConciliacaoInventarioBuilder()..update(updates))._build();

  _$ConciliacaoInventario._({
    required this.resumo,
    required this.completo,
    required this.salasSemInventario,
    required this.alertas,
  }) : super._();
  @override
  ConciliacaoInventario rebuild(
    void Function(ConciliacaoInventarioBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ConciliacaoInventarioBuilder toBuilder() =>
      ConciliacaoInventarioBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConciliacaoInventario &&
        resumo == other.resumo &&
        completo == other.completo &&
        salasSemInventario == other.salasSemInventario &&
        alertas == other.alertas;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, resumo.hashCode);
    _$hash = $jc(_$hash, completo.hashCode);
    _$hash = $jc(_$hash, salasSemInventario.hashCode);
    _$hash = $jc(_$hash, alertas.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ConciliacaoInventario')
          ..add('resumo', resumo)
          ..add('completo', completo)
          ..add('salasSemInventario', salasSemInventario)
          ..add('alertas', alertas))
        .toString();
  }
}

class ConciliacaoInventarioBuilder
    implements Builder<ConciliacaoInventario, ConciliacaoInventarioBuilder> {
  _$ConciliacaoInventario? _$v;

  MapBuilder<String, int>? _resumo;
  MapBuilder<String, int> get resumo =>
      _$this._resumo ??= MapBuilder<String, int>();
  set resumo(MapBuilder<String, int>? resumo) => _$this._resumo = resumo;

  bool? _completo;
  bool? get completo => _$this._completo;
  set completo(bool? completo) => _$this._completo = completo;

  ListBuilder<String>? _salasSemInventario;
  ListBuilder<String> get salasSemInventario =>
      _$this._salasSemInventario ??= ListBuilder<String>();
  set salasSemInventario(ListBuilder<String>? salasSemInventario) =>
      _$this._salasSemInventario = salasSemInventario;

  ListBuilder<AlertaSaida>? _alertas;
  ListBuilder<AlertaSaida> get alertas =>
      _$this._alertas ??= ListBuilder<AlertaSaida>();
  set alertas(ListBuilder<AlertaSaida>? alertas) => _$this._alertas = alertas;

  ConciliacaoInventarioBuilder() {
    ConciliacaoInventario._defaults(this);
  }

  ConciliacaoInventarioBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _resumo = $v.resumo.toBuilder();
      _completo = $v.completo;
      _salasSemInventario = $v.salasSemInventario.toBuilder();
      _alertas = $v.alertas.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConciliacaoInventario other) {
    _$v = other as _$ConciliacaoInventario;
  }

  @override
  void update(void Function(ConciliacaoInventarioBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConciliacaoInventario build() => _build();

  _$ConciliacaoInventario _build() {
    _$ConciliacaoInventario _$result;
    try {
      _$result =
          _$v ??
          _$ConciliacaoInventario._(
            resumo: resumo.build(),
            completo: BuiltValueNullFieldError.checkNotNull(
              completo,
              r'ConciliacaoInventario',
              'completo',
            ),
            salasSemInventario: salasSemInventario.build(),
            alertas: alertas.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'resumo';
        resumo.build();

        _$failedField = 'salasSemInventario';
        salasSemInventario.build();
        _$failedField = 'alertas';
        alertas.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ConciliacaoInventario',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
