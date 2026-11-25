// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trocar_senha_entrada.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TrocarSenhaEntrada extends TrocarSenhaEntrada {
  @override
  final String senhaAtual;
  @override
  final String senhaNova;

  factory _$TrocarSenhaEntrada([
    void Function(TrocarSenhaEntradaBuilder)? updates,
  ]) => (TrocarSenhaEntradaBuilder()..update(updates))._build();

  _$TrocarSenhaEntrada._({required this.senhaAtual, required this.senhaNova})
    : super._();
  @override
  TrocarSenhaEntrada rebuild(
    void Function(TrocarSenhaEntradaBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  TrocarSenhaEntradaBuilder toBuilder() =>
      TrocarSenhaEntradaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TrocarSenhaEntrada &&
        senhaAtual == other.senhaAtual &&
        senhaNova == other.senhaNova;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, senhaAtual.hashCode);
    _$hash = $jc(_$hash, senhaNova.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TrocarSenhaEntrada')
          ..add('senhaAtual', senhaAtual)
          ..add('senhaNova', senhaNova))
        .toString();
  }
}

class TrocarSenhaEntradaBuilder
    implements Builder<TrocarSenhaEntrada, TrocarSenhaEntradaBuilder> {
  _$TrocarSenhaEntrada? _$v;

  String? _senhaAtual;
  String? get senhaAtual => _$this._senhaAtual;
  set senhaAtual(String? senhaAtual) => _$this._senhaAtual = senhaAtual;

  String? _senhaNova;
  String? get senhaNova => _$this._senhaNova;
  set senhaNova(String? senhaNova) => _$this._senhaNova = senhaNova;

  TrocarSenhaEntradaBuilder() {
    TrocarSenhaEntrada._defaults(this);
  }

  TrocarSenhaEntradaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _senhaAtual = $v.senhaAtual;
      _senhaNova = $v.senhaNova;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TrocarSenhaEntrada other) {
    _$v = other as _$TrocarSenhaEntrada;
  }

  @override
  void update(void Function(TrocarSenhaEntradaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TrocarSenhaEntrada build() => _build();

  _$TrocarSenhaEntrada _build() {
    final _$result =
        _$v ??
        _$TrocarSenhaEntrada._(
          senhaAtual: BuiltValueNullFieldError.checkNotNull(
            senhaAtual,
            r'TrocarSenhaEntrada',
            'senhaAtual',
          ),
          senhaNova: BuiltValueNullFieldError.checkNotNull(
            senhaNova,
            r'TrocarSenhaEntrada',
            'senhaNova',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
