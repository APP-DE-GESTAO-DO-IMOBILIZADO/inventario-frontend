// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usuario_saida.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UsuarioSaida extends UsuarioSaida {
  @override
  final String id;
  @override
  final String email;
  @override
  final String nome;
  @override
  final Perfil perfil;
  @override
  final bool ativo;
  @override
  final bool trocarSenha;
  @override
  final DateTime? senhaProvisoriaVenceEm;
  @override
  final BuiltList<EmpresaResumo> empresas;

  factory _$UsuarioSaida([void Function(UsuarioSaidaBuilder)? updates]) =>
      (UsuarioSaidaBuilder()..update(updates))._build();

  _$UsuarioSaida._({
    required this.id,
    required this.email,
    required this.nome,
    required this.perfil,
    required this.ativo,
    required this.trocarSenha,
    this.senhaProvisoriaVenceEm,
    required this.empresas,
  }) : super._();
  @override
  UsuarioSaida rebuild(void Function(UsuarioSaidaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UsuarioSaidaBuilder toBuilder() => UsuarioSaidaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UsuarioSaida &&
        id == other.id &&
        email == other.email &&
        nome == other.nome &&
        perfil == other.perfil &&
        ativo == other.ativo &&
        trocarSenha == other.trocarSenha &&
        senhaProvisoriaVenceEm == other.senhaProvisoriaVenceEm &&
        empresas == other.empresas;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jc(_$hash, perfil.hashCode);
    _$hash = $jc(_$hash, ativo.hashCode);
    _$hash = $jc(_$hash, trocarSenha.hashCode);
    _$hash = $jc(_$hash, senhaProvisoriaVenceEm.hashCode);
    _$hash = $jc(_$hash, empresas.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UsuarioSaida')
          ..add('id', id)
          ..add('email', email)
          ..add('nome', nome)
          ..add('perfil', perfil)
          ..add('ativo', ativo)
          ..add('trocarSenha', trocarSenha)
          ..add('senhaProvisoriaVenceEm', senhaProvisoriaVenceEm)
          ..add('empresas', empresas))
        .toString();
  }
}

class UsuarioSaidaBuilder
    implements Builder<UsuarioSaida, UsuarioSaidaBuilder> {
  _$UsuarioSaida? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  Perfil? _perfil;
  Perfil? get perfil => _$this._perfil;
  set perfil(Perfil? perfil) => _$this._perfil = perfil;

  bool? _ativo;
  bool? get ativo => _$this._ativo;
  set ativo(bool? ativo) => _$this._ativo = ativo;

  bool? _trocarSenha;
  bool? get trocarSenha => _$this._trocarSenha;
  set trocarSenha(bool? trocarSenha) => _$this._trocarSenha = trocarSenha;

  DateTime? _senhaProvisoriaVenceEm;
  DateTime? get senhaProvisoriaVenceEm => _$this._senhaProvisoriaVenceEm;
  set senhaProvisoriaVenceEm(DateTime? senhaProvisoriaVenceEm) =>
      _$this._senhaProvisoriaVenceEm = senhaProvisoriaVenceEm;

  ListBuilder<EmpresaResumo>? _empresas;
  ListBuilder<EmpresaResumo> get empresas =>
      _$this._empresas ??= ListBuilder<EmpresaResumo>();
  set empresas(ListBuilder<EmpresaResumo>? empresas) =>
      _$this._empresas = empresas;

  UsuarioSaidaBuilder() {
    UsuarioSaida._defaults(this);
  }

  UsuarioSaidaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _email = $v.email;
      _nome = $v.nome;
      _perfil = $v.perfil;
      _ativo = $v.ativo;
      _trocarSenha = $v.trocarSenha;
      _senhaProvisoriaVenceEm = $v.senhaProvisoriaVenceEm;
      _empresas = $v.empresas.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UsuarioSaida other) {
    _$v = other as _$UsuarioSaida;
  }

  @override
  void update(void Function(UsuarioSaidaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UsuarioSaida build() => _build();

  _$UsuarioSaida _build() {
    _$UsuarioSaida _$result;
    try {
      _$result =
          _$v ??
          _$UsuarioSaida._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'UsuarioSaida',
              'id',
            ),
            email: BuiltValueNullFieldError.checkNotNull(
              email,
              r'UsuarioSaida',
              'email',
            ),
            nome: BuiltValueNullFieldError.checkNotNull(
              nome,
              r'UsuarioSaida',
              'nome',
            ),
            perfil: BuiltValueNullFieldError.checkNotNull(
              perfil,
              r'UsuarioSaida',
              'perfil',
            ),
            ativo: BuiltValueNullFieldError.checkNotNull(
              ativo,
              r'UsuarioSaida',
              'ativo',
            ),
            trocarSenha: BuiltValueNullFieldError.checkNotNull(
              trocarSenha,
              r'UsuarioSaida',
              'trocarSenha',
            ),
            senhaProvisoriaVenceEm: senhaProvisoriaVenceEm,
            empresas: empresas.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'empresas';
        empresas.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'UsuarioSaida',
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
