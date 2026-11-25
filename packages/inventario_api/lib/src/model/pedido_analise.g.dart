// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pedido_analise.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PedidoAnalise extends PedidoAnalise {
  @override
  final PadraoCaptura padraoCaptura;
  @override
  final BuiltList<FotoAnalise> fotos;

  factory _$PedidoAnalise([void Function(PedidoAnaliseBuilder)? updates]) =>
      (PedidoAnaliseBuilder()..update(updates))._build();

  _$PedidoAnalise._({required this.padraoCaptura, required this.fotos})
    : super._();
  @override
  PedidoAnalise rebuild(void Function(PedidoAnaliseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PedidoAnaliseBuilder toBuilder() => PedidoAnaliseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PedidoAnalise &&
        padraoCaptura == other.padraoCaptura &&
        fotos == other.fotos;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, padraoCaptura.hashCode);
    _$hash = $jc(_$hash, fotos.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PedidoAnalise')
          ..add('padraoCaptura', padraoCaptura)
          ..add('fotos', fotos))
        .toString();
  }
}

class PedidoAnaliseBuilder
    implements Builder<PedidoAnalise, PedidoAnaliseBuilder> {
  _$PedidoAnalise? _$v;

  PadraoCaptura? _padraoCaptura;
  PadraoCaptura? get padraoCaptura => _$this._padraoCaptura;
  set padraoCaptura(PadraoCaptura? padraoCaptura) =>
      _$this._padraoCaptura = padraoCaptura;

  ListBuilder<FotoAnalise>? _fotos;
  ListBuilder<FotoAnalise> get fotos =>
      _$this._fotos ??= ListBuilder<FotoAnalise>();
  set fotos(ListBuilder<FotoAnalise>? fotos) => _$this._fotos = fotos;

  PedidoAnaliseBuilder() {
    PedidoAnalise._defaults(this);
  }

  PedidoAnaliseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _padraoCaptura = $v.padraoCaptura;
      _fotos = $v.fotos.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PedidoAnalise other) {
    _$v = other as _$PedidoAnalise;
  }

  @override
  void update(void Function(PedidoAnaliseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PedidoAnalise build() => _build();

  _$PedidoAnalise _build() {
    _$PedidoAnalise _$result;
    try {
      _$result =
          _$v ??
          _$PedidoAnalise._(
            padraoCaptura: BuiltValueNullFieldError.checkNotNull(
              padraoCaptura,
              r'PedidoAnalise',
              'padraoCaptura',
            ),
            fotos: fotos.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'fotos';
        fotos.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PedidoAnalise',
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
