// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'renovar_entrada.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RenovarEntrada extends RenovarEntrada {
  @override
  final String tokenRenovacao;

  factory _$RenovarEntrada([void Function(RenovarEntradaBuilder)? updates]) =>
      (RenovarEntradaBuilder()..update(updates))._build();

  _$RenovarEntrada._({required this.tokenRenovacao}) : super._();
  @override
  RenovarEntrada rebuild(void Function(RenovarEntradaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RenovarEntradaBuilder toBuilder() => RenovarEntradaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RenovarEntrada && tokenRenovacao == other.tokenRenovacao;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tokenRenovacao.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'RenovarEntrada',
    )..add('tokenRenovacao', tokenRenovacao)).toString();
  }
}

class RenovarEntradaBuilder
    implements Builder<RenovarEntrada, RenovarEntradaBuilder> {
  _$RenovarEntrada? _$v;

  String? _tokenRenovacao;
  String? get tokenRenovacao => _$this._tokenRenovacao;
  set tokenRenovacao(String? tokenRenovacao) =>
      _$this._tokenRenovacao = tokenRenovacao;

  RenovarEntradaBuilder() {
    RenovarEntrada._defaults(this);
  }

  RenovarEntradaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tokenRenovacao = $v.tokenRenovacao;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RenovarEntrada other) {
    _$v = other as _$RenovarEntrada;
  }

  @override
  void update(void Function(RenovarEntradaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RenovarEntrada build() => _build();

  _$RenovarEntrada _build() {
    final _$result =
        _$v ??
        _$RenovarEntrada._(
          tokenRenovacao: BuiltValueNullFieldError.checkNotNull(
            tokenRenovacao,
            r'RenovarEntrada',
            'tokenRenovacao',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
