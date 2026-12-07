// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'empresa_saida.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$EmpresaSaida extends EmpresaSaida {
  @override
  final String id;
  @override
  final String nome;
  @override
  final String? cnpj;
  @override
  final String? descricao;
  @override
  final BuiltList<String>? provedoresPermitidos;
  @override
  final int? retencaoDias;
  @override
  final bool ativo;

  factory _$EmpresaSaida([void Function(EmpresaSaidaBuilder)? updates]) =>
      (EmpresaSaidaBuilder()..update(updates))._build();

  _$EmpresaSaida._({
    required this.id,
    required this.nome,
    this.cnpj,
    this.descricao,
    this.provedoresPermitidos,
    this.retencaoDias,
    required this.ativo,
  }) : super._();
  @override
  EmpresaSaida rebuild(void Function(EmpresaSaidaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  EmpresaSaidaBuilder toBuilder() => EmpresaSaidaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is EmpresaSaida &&
        id == other.id &&
        nome == other.nome &&
        cnpj == other.cnpj &&
        descricao == other.descricao &&
        provedoresPermitidos == other.provedoresPermitidos &&
        retencaoDias == other.retencaoDias &&
        ativo == other.ativo;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jc(_$hash, cnpj.hashCode);
    _$hash = $jc(_$hash, descricao.hashCode);
    _$hash = $jc(_$hash, provedoresPermitidos.hashCode);
    _$hash = $jc(_$hash, retencaoDias.hashCode);
    _$hash = $jc(_$hash, ativo.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'EmpresaSaida')
          ..add('id', id)
          ..add('nome', nome)
          ..add('cnpj', cnpj)
          ..add('descricao', descricao)
          ..add('provedoresPermitidos', provedoresPermitidos)
          ..add('retencaoDias', retencaoDias)
          ..add('ativo', ativo))
        .toString();
  }
}

class EmpresaSaidaBuilder
    implements Builder<EmpresaSaida, EmpresaSaidaBuilder> {
  _$EmpresaSaida? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  String? _cnpj;
  String? get cnpj => _$this._cnpj;
  set cnpj(String? cnpj) => _$this._cnpj = cnpj;

  String? _descricao;
  String? get descricao => _$this._descricao;
  set descricao(String? descricao) => _$this._descricao = descricao;

  ListBuilder<String>? _provedoresPermitidos;
  ListBuilder<String> get provedoresPermitidos =>
      _$this._provedoresPermitidos ??= ListBuilder<String>();
  set provedoresPermitidos(ListBuilder<String>? provedoresPermitidos) =>
      _$this._provedoresPermitidos = provedoresPermitidos;

  int? _retencaoDias;
  int? get retencaoDias => _$this._retencaoDias;
  set retencaoDias(int? retencaoDias) => _$this._retencaoDias = retencaoDias;

  bool? _ativo;
  bool? get ativo => _$this._ativo;
  set ativo(bool? ativo) => _$this._ativo = ativo;

  EmpresaSaidaBuilder() {
    EmpresaSaida._defaults(this);
  }

  EmpresaSaidaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _nome = $v.nome;
      _cnpj = $v.cnpj;
      _descricao = $v.descricao;
      _provedoresPermitidos = $v.provedoresPermitidos?.toBuilder();
      _retencaoDias = $v.retencaoDias;
      _ativo = $v.ativo;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(EmpresaSaida other) {
    _$v = other as _$EmpresaSaida;
  }

  @override
  void update(void Function(EmpresaSaidaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  EmpresaSaida build() => _build();

  _$EmpresaSaida _build() {
    _$EmpresaSaida _$result;
    try {
      _$result =
          _$v ??
          _$EmpresaSaida._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'EmpresaSaida',
              'id',
            ),
            nome: BuiltValueNullFieldError.checkNotNull(
              nome,
              r'EmpresaSaida',
              'nome',
            ),
            cnpj: cnpj,
            descricao: descricao,
            provedoresPermitidos: _provedoresPermitidos?.build(),
            retencaoDias: retencaoDias,
            ativo: BuiltValueNullFieldError.checkNotNull(
              ativo,
              r'EmpresaSaida',
              'ativo',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'provedoresPermitidos';
        _provedoresPermitidos?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'EmpresaSaida',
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
