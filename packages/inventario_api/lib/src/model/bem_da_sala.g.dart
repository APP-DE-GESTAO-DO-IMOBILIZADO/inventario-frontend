// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bem_da_sala.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BemDaSala extends BemDaSala {
  @override
  final String id;
  @override
  final String categoria;
  @override
  final String? codigo;
  @override
  final String propriedade;
  @override
  final String? estado;
  @override
  final String? descricao;
  @override
  final String? fotoId;
  @override
  final DateTime registradoEm;
  @override
  final String salaId;
  @override
  final String salaCodigo;
  @override
  final String salaNome;
  @override
  final bool salaFechada;

  factory _$BemDaSala([void Function(BemDaSalaBuilder)? updates]) =>
      (BemDaSalaBuilder()..update(updates))._build();

  _$BemDaSala._({
    required this.id,
    required this.categoria,
    this.codigo,
    required this.propriedade,
    this.estado,
    this.descricao,
    this.fotoId,
    required this.registradoEm,
    required this.salaId,
    required this.salaCodigo,
    required this.salaNome,
    required this.salaFechada,
  }) : super._();
  @override
  BemDaSala rebuild(void Function(BemDaSalaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BemDaSalaBuilder toBuilder() => BemDaSalaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BemDaSala &&
        id == other.id &&
        categoria == other.categoria &&
        codigo == other.codigo &&
        propriedade == other.propriedade &&
        estado == other.estado &&
        descricao == other.descricao &&
        fotoId == other.fotoId &&
        registradoEm == other.registradoEm &&
        salaId == other.salaId &&
        salaCodigo == other.salaCodigo &&
        salaNome == other.salaNome &&
        salaFechada == other.salaFechada;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, categoria.hashCode);
    _$hash = $jc(_$hash, codigo.hashCode);
    _$hash = $jc(_$hash, propriedade.hashCode);
    _$hash = $jc(_$hash, estado.hashCode);
    _$hash = $jc(_$hash, descricao.hashCode);
    _$hash = $jc(_$hash, fotoId.hashCode);
    _$hash = $jc(_$hash, registradoEm.hashCode);
    _$hash = $jc(_$hash, salaId.hashCode);
    _$hash = $jc(_$hash, salaCodigo.hashCode);
    _$hash = $jc(_$hash, salaNome.hashCode);
    _$hash = $jc(_$hash, salaFechada.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BemDaSala')
          ..add('id', id)
          ..add('categoria', categoria)
          ..add('codigo', codigo)
          ..add('propriedade', propriedade)
          ..add('estado', estado)
          ..add('descricao', descricao)
          ..add('fotoId', fotoId)
          ..add('registradoEm', registradoEm)
          ..add('salaId', salaId)
          ..add('salaCodigo', salaCodigo)
          ..add('salaNome', salaNome)
          ..add('salaFechada', salaFechada))
        .toString();
  }
}

class BemDaSalaBuilder implements Builder<BemDaSala, BemDaSalaBuilder> {
  _$BemDaSala? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _categoria;
  String? get categoria => _$this._categoria;
  set categoria(String? categoria) => _$this._categoria = categoria;

  String? _codigo;
  String? get codigo => _$this._codigo;
  set codigo(String? codigo) => _$this._codigo = codigo;

  String? _propriedade;
  String? get propriedade => _$this._propriedade;
  set propriedade(String? propriedade) => _$this._propriedade = propriedade;

  String? _estado;
  String? get estado => _$this._estado;
  set estado(String? estado) => _$this._estado = estado;

  String? _descricao;
  String? get descricao => _$this._descricao;
  set descricao(String? descricao) => _$this._descricao = descricao;

  String? _fotoId;
  String? get fotoId => _$this._fotoId;
  set fotoId(String? fotoId) => _$this._fotoId = fotoId;

  DateTime? _registradoEm;
  DateTime? get registradoEm => _$this._registradoEm;
  set registradoEm(DateTime? registradoEm) =>
      _$this._registradoEm = registradoEm;

  String? _salaId;
  String? get salaId => _$this._salaId;
  set salaId(String? salaId) => _$this._salaId = salaId;

  String? _salaCodigo;
  String? get salaCodigo => _$this._salaCodigo;
  set salaCodigo(String? salaCodigo) => _$this._salaCodigo = salaCodigo;

  String? _salaNome;
  String? get salaNome => _$this._salaNome;
  set salaNome(String? salaNome) => _$this._salaNome = salaNome;

  bool? _salaFechada;
  bool? get salaFechada => _$this._salaFechada;
  set salaFechada(bool? salaFechada) => _$this._salaFechada = salaFechada;

  BemDaSalaBuilder() {
    BemDaSala._defaults(this);
  }

  BemDaSalaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _categoria = $v.categoria;
      _codigo = $v.codigo;
      _propriedade = $v.propriedade;
      _estado = $v.estado;
      _descricao = $v.descricao;
      _fotoId = $v.fotoId;
      _registradoEm = $v.registradoEm;
      _salaId = $v.salaId;
      _salaCodigo = $v.salaCodigo;
      _salaNome = $v.salaNome;
      _salaFechada = $v.salaFechada;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BemDaSala other) {
    _$v = other as _$BemDaSala;
  }

  @override
  void update(void Function(BemDaSalaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BemDaSala build() => _build();

  _$BemDaSala _build() {
    final _$result =
        _$v ??
        _$BemDaSala._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'BemDaSala', 'id'),
          categoria: BuiltValueNullFieldError.checkNotNull(
            categoria,
            r'BemDaSala',
            'categoria',
          ),
          codigo: codigo,
          propriedade: BuiltValueNullFieldError.checkNotNull(
            propriedade,
            r'BemDaSala',
            'propriedade',
          ),
          estado: estado,
          descricao: descricao,
          fotoId: fotoId,
          registradoEm: BuiltValueNullFieldError.checkNotNull(
            registradoEm,
            r'BemDaSala',
            'registradoEm',
          ),
          salaId: BuiltValueNullFieldError.checkNotNull(
            salaId,
            r'BemDaSala',
            'salaId',
          ),
          salaCodigo: BuiltValueNullFieldError.checkNotNull(
            salaCodigo,
            r'BemDaSala',
            'salaCodigo',
          ),
          salaNome: BuiltValueNullFieldError.checkNotNull(
            salaNome,
            r'BemDaSala',
            'salaNome',
          ),
          salaFechada: BuiltValueNullFieldError.checkNotNull(
            salaFechada,
            r'BemDaSala',
            'salaFechada',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
