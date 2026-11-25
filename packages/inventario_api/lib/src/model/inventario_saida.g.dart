// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventario_saida.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$InventarioSaida extends InventarioSaida {
  @override
  final String id;
  @override
  final String empresaId;
  @override
  final String nome;
  @override
  final String situacao;
  @override
  final String? baseSha256;
  @override
  final DateTime? baseCongeladaEm;
  @override
  final DateTime criadoEm;
  @override
  final DateTime? concluidoEm;

  factory _$InventarioSaida([void Function(InventarioSaidaBuilder)? updates]) =>
      (InventarioSaidaBuilder()..update(updates))._build();

  _$InventarioSaida._({
    required this.id,
    required this.empresaId,
    required this.nome,
    required this.situacao,
    this.baseSha256,
    this.baseCongeladaEm,
    required this.criadoEm,
    this.concluidoEm,
  }) : super._();
  @override
  InventarioSaida rebuild(void Function(InventarioSaidaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  InventarioSaidaBuilder toBuilder() => InventarioSaidaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InventarioSaida &&
        id == other.id &&
        empresaId == other.empresaId &&
        nome == other.nome &&
        situacao == other.situacao &&
        baseSha256 == other.baseSha256 &&
        baseCongeladaEm == other.baseCongeladaEm &&
        criadoEm == other.criadoEm &&
        concluidoEm == other.concluidoEm;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, empresaId.hashCode);
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jc(_$hash, situacao.hashCode);
    _$hash = $jc(_$hash, baseSha256.hashCode);
    _$hash = $jc(_$hash, baseCongeladaEm.hashCode);
    _$hash = $jc(_$hash, criadoEm.hashCode);
    _$hash = $jc(_$hash, concluidoEm.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'InventarioSaida')
          ..add('id', id)
          ..add('empresaId', empresaId)
          ..add('nome', nome)
          ..add('situacao', situacao)
          ..add('baseSha256', baseSha256)
          ..add('baseCongeladaEm', baseCongeladaEm)
          ..add('criadoEm', criadoEm)
          ..add('concluidoEm', concluidoEm))
        .toString();
  }
}

class InventarioSaidaBuilder
    implements Builder<InventarioSaida, InventarioSaidaBuilder> {
  _$InventarioSaida? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _empresaId;
  String? get empresaId => _$this._empresaId;
  set empresaId(String? empresaId) => _$this._empresaId = empresaId;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  String? _situacao;
  String? get situacao => _$this._situacao;
  set situacao(String? situacao) => _$this._situacao = situacao;

  String? _baseSha256;
  String? get baseSha256 => _$this._baseSha256;
  set baseSha256(String? baseSha256) => _$this._baseSha256 = baseSha256;

  DateTime? _baseCongeladaEm;
  DateTime? get baseCongeladaEm => _$this._baseCongeladaEm;
  set baseCongeladaEm(DateTime? baseCongeladaEm) =>
      _$this._baseCongeladaEm = baseCongeladaEm;

  DateTime? _criadoEm;
  DateTime? get criadoEm => _$this._criadoEm;
  set criadoEm(DateTime? criadoEm) => _$this._criadoEm = criadoEm;

  DateTime? _concluidoEm;
  DateTime? get concluidoEm => _$this._concluidoEm;
  set concluidoEm(DateTime? concluidoEm) => _$this._concluidoEm = concluidoEm;

  InventarioSaidaBuilder() {
    InventarioSaida._defaults(this);
  }

  InventarioSaidaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _empresaId = $v.empresaId;
      _nome = $v.nome;
      _situacao = $v.situacao;
      _baseSha256 = $v.baseSha256;
      _baseCongeladaEm = $v.baseCongeladaEm;
      _criadoEm = $v.criadoEm;
      _concluidoEm = $v.concluidoEm;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InventarioSaida other) {
    _$v = other as _$InventarioSaida;
  }

  @override
  void update(void Function(InventarioSaidaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InventarioSaida build() => _build();

  _$InventarioSaida _build() {
    final _$result =
        _$v ??
        _$InventarioSaida._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'InventarioSaida',
            'id',
          ),
          empresaId: BuiltValueNullFieldError.checkNotNull(
            empresaId,
            r'InventarioSaida',
            'empresaId',
          ),
          nome: BuiltValueNullFieldError.checkNotNull(
            nome,
            r'InventarioSaida',
            'nome',
          ),
          situacao: BuiltValueNullFieldError.checkNotNull(
            situacao,
            r'InventarioSaida',
            'situacao',
          ),
          baseSha256: baseSha256,
          baseCongeladaEm: baseCongeladaEm,
          criadoEm: BuiltValueNullFieldError.checkNotNull(
            criadoEm,
            r'InventarioSaida',
            'criadoEm',
          ),
          concluidoEm: concluidoEm,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
