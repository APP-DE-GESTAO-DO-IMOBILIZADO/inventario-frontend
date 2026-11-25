// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usuario_criado.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UsuarioCriado extends UsuarioCriado {
  @override
  final UsuarioSaida usuario;
  @override
  final String senhaProvisoria;

  factory _$UsuarioCriado([void Function(UsuarioCriadoBuilder)? updates]) =>
      (UsuarioCriadoBuilder()..update(updates))._build();

  _$UsuarioCriado._({required this.usuario, required this.senhaProvisoria})
    : super._();
  @override
  UsuarioCriado rebuild(void Function(UsuarioCriadoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UsuarioCriadoBuilder toBuilder() => UsuarioCriadoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UsuarioCriado &&
        usuario == other.usuario &&
        senhaProvisoria == other.senhaProvisoria;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, usuario.hashCode);
    _$hash = $jc(_$hash, senhaProvisoria.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UsuarioCriado')
          ..add('usuario', usuario)
          ..add('senhaProvisoria', senhaProvisoria))
        .toString();
  }
}

class UsuarioCriadoBuilder
    implements Builder<UsuarioCriado, UsuarioCriadoBuilder> {
  _$UsuarioCriado? _$v;

  UsuarioSaidaBuilder? _usuario;
  UsuarioSaidaBuilder get usuario => _$this._usuario ??= UsuarioSaidaBuilder();
  set usuario(UsuarioSaidaBuilder? usuario) => _$this._usuario = usuario;

  String? _senhaProvisoria;
  String? get senhaProvisoria => _$this._senhaProvisoria;
  set senhaProvisoria(String? senhaProvisoria) =>
      _$this._senhaProvisoria = senhaProvisoria;

  UsuarioCriadoBuilder() {
    UsuarioCriado._defaults(this);
  }

  UsuarioCriadoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _usuario = $v.usuario.toBuilder();
      _senhaProvisoria = $v.senhaProvisoria;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UsuarioCriado other) {
    _$v = other as _$UsuarioCriado;
  }

  @override
  void update(void Function(UsuarioCriadoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UsuarioCriado build() => _build();

  _$UsuarioCriado _build() {
    _$UsuarioCriado _$result;
    try {
      _$result =
          _$v ??
          _$UsuarioCriado._(
            usuario: usuario.build(),
            senhaProvisoria: BuiltValueNullFieldError.checkNotNull(
              senhaProvisoria,
              r'UsuarioCriado',
              'senhaProvisoria',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'usuario';
        usuario.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'UsuarioCriado',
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
