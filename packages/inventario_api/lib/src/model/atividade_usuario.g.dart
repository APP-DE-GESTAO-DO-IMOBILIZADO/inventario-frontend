// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'atividade_usuario.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AtividadeUsuario extends AtividadeUsuario {
  @override
  final String? usuarioId;
  @override
  final String? usuarioNome;
  @override
  final int registros;

  factory _$AtividadeUsuario([
    void Function(AtividadeUsuarioBuilder)? updates,
  ]) => (AtividadeUsuarioBuilder()..update(updates))._build();

  _$AtividadeUsuario._({
    this.usuarioId,
    this.usuarioNome,
    required this.registros,
  }) : super._();
  @override
  AtividadeUsuario rebuild(void Function(AtividadeUsuarioBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AtividadeUsuarioBuilder toBuilder() =>
      AtividadeUsuarioBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AtividadeUsuario &&
        usuarioId == other.usuarioId &&
        usuarioNome == other.usuarioNome &&
        registros == other.registros;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, usuarioId.hashCode);
    _$hash = $jc(_$hash, usuarioNome.hashCode);
    _$hash = $jc(_$hash, registros.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AtividadeUsuario')
          ..add('usuarioId', usuarioId)
          ..add('usuarioNome', usuarioNome)
          ..add('registros', registros))
        .toString();
  }
}

class AtividadeUsuarioBuilder
    implements Builder<AtividadeUsuario, AtividadeUsuarioBuilder> {
  _$AtividadeUsuario? _$v;

  String? _usuarioId;
  String? get usuarioId => _$this._usuarioId;
  set usuarioId(String? usuarioId) => _$this._usuarioId = usuarioId;

  String? _usuarioNome;
  String? get usuarioNome => _$this._usuarioNome;
  set usuarioNome(String? usuarioNome) => _$this._usuarioNome = usuarioNome;

  int? _registros;
  int? get registros => _$this._registros;
  set registros(int? registros) => _$this._registros = registros;

  AtividadeUsuarioBuilder() {
    AtividadeUsuario._defaults(this);
  }

  AtividadeUsuarioBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _usuarioId = $v.usuarioId;
      _usuarioNome = $v.usuarioNome;
      _registros = $v.registros;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AtividadeUsuario other) {
    _$v = other as _$AtividadeUsuario;
  }

  @override
  void update(void Function(AtividadeUsuarioBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AtividadeUsuario build() => _build();

  _$AtividadeUsuario _build() {
    final _$result =
        _$v ??
        _$AtividadeUsuario._(
          usuarioId: usuarioId,
          usuarioNome: usuarioNome,
          registros: BuiltValueNullFieldError.checkNotNull(
            registros,
            r'AtividadeUsuario',
            'registros',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
