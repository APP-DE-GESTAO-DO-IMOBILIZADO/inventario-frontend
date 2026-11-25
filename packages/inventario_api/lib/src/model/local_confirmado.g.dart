// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_confirmado.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LocalConfirmado extends LocalConfirmado {
  @override
  final String codigo;
  @override
  final int leiturasMovidas;

  factory _$LocalConfirmado([void Function(LocalConfirmadoBuilder)? updates]) =>
      (LocalConfirmadoBuilder()..update(updates))._build();

  _$LocalConfirmado._({required this.codigo, required this.leiturasMovidas})
    : super._();
  @override
  LocalConfirmado rebuild(void Function(LocalConfirmadoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LocalConfirmadoBuilder toBuilder() => LocalConfirmadoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LocalConfirmado &&
        codigo == other.codigo &&
        leiturasMovidas == other.leiturasMovidas;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, codigo.hashCode);
    _$hash = $jc(_$hash, leiturasMovidas.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LocalConfirmado')
          ..add('codigo', codigo)
          ..add('leiturasMovidas', leiturasMovidas))
        .toString();
  }
}

class LocalConfirmadoBuilder
    implements Builder<LocalConfirmado, LocalConfirmadoBuilder> {
  _$LocalConfirmado? _$v;

  String? _codigo;
  String? get codigo => _$this._codigo;
  set codigo(String? codigo) => _$this._codigo = codigo;

  int? _leiturasMovidas;
  int? get leiturasMovidas => _$this._leiturasMovidas;
  set leiturasMovidas(int? leiturasMovidas) =>
      _$this._leiturasMovidas = leiturasMovidas;

  LocalConfirmadoBuilder() {
    LocalConfirmado._defaults(this);
  }

  LocalConfirmadoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _codigo = $v.codigo;
      _leiturasMovidas = $v.leiturasMovidas;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LocalConfirmado other) {
    _$v = other as _$LocalConfirmado;
  }

  @override
  void update(void Function(LocalConfirmadoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LocalConfirmado build() => _build();

  _$LocalConfirmado _build() {
    final _$result =
        _$v ??
        _$LocalConfirmado._(
          codigo: BuiltValueNullFieldError.checkNotNull(
            codigo,
            r'LocalConfirmado',
            'codigo',
          ),
          leiturasMovidas: BuiltValueNullFieldError.checkNotNull(
            leiturasMovidas,
            r'LocalConfirmado',
            'leiturasMovidas',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
