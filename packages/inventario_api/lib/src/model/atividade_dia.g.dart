// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'atividade_dia.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AtividadeDia extends AtividadeDia {
  @override
  final Date dia;
  @override
  final int registros;
  @override
  final BuiltList<AtividadeUsuario> usuarios;

  factory _$AtividadeDia([void Function(AtividadeDiaBuilder)? updates]) =>
      (AtividadeDiaBuilder()..update(updates))._build();

  _$AtividadeDia._({
    required this.dia,
    required this.registros,
    required this.usuarios,
  }) : super._();
  @override
  AtividadeDia rebuild(void Function(AtividadeDiaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AtividadeDiaBuilder toBuilder() => AtividadeDiaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AtividadeDia &&
        dia == other.dia &&
        registros == other.registros &&
        usuarios == other.usuarios;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, dia.hashCode);
    _$hash = $jc(_$hash, registros.hashCode);
    _$hash = $jc(_$hash, usuarios.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AtividadeDia')
          ..add('dia', dia)
          ..add('registros', registros)
          ..add('usuarios', usuarios))
        .toString();
  }
}

class AtividadeDiaBuilder
    implements Builder<AtividadeDia, AtividadeDiaBuilder> {
  _$AtividadeDia? _$v;

  Date? _dia;
  Date? get dia => _$this._dia;
  set dia(Date? dia) => _$this._dia = dia;

  int? _registros;
  int? get registros => _$this._registros;
  set registros(int? registros) => _$this._registros = registros;

  ListBuilder<AtividadeUsuario>? _usuarios;
  ListBuilder<AtividadeUsuario> get usuarios =>
      _$this._usuarios ??= ListBuilder<AtividadeUsuario>();
  set usuarios(ListBuilder<AtividadeUsuario>? usuarios) =>
      _$this._usuarios = usuarios;

  AtividadeDiaBuilder() {
    AtividadeDia._defaults(this);
  }

  AtividadeDiaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _dia = $v.dia;
      _registros = $v.registros;
      _usuarios = $v.usuarios.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AtividadeDia other) {
    _$v = other as _$AtividadeDia;
  }

  @override
  void update(void Function(AtividadeDiaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AtividadeDia build() => _build();

  _$AtividadeDia _build() {
    _$AtividadeDia _$result;
    try {
      _$result =
          _$v ??
          _$AtividadeDia._(
            dia: BuiltValueNullFieldError.checkNotNull(
              dia,
              r'AtividadeDia',
              'dia',
            ),
            registros: BuiltValueNullFieldError.checkNotNull(
              registros,
              r'AtividadeDia',
              'registros',
            ),
            usuarios: usuarios.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'usuarios';
        usuarios.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AtividadeDia',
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
