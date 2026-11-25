// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leitura_saida.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LeituraSaida extends LeituraSaida {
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

  factory _$LeituraSaida([void Function(LeituraSaidaBuilder)? updates]) =>
      (LeituraSaidaBuilder()..update(updates))._build();

  _$LeituraSaida._({
    required this.id,
    required this.categoria,
    this.codigo,
    required this.propriedade,
    this.estado,
    this.descricao,
    this.fotoId,
    required this.registradoEm,
  }) : super._();
  @override
  LeituraSaida rebuild(void Function(LeituraSaidaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LeituraSaidaBuilder toBuilder() => LeituraSaidaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LeituraSaida &&
        id == other.id &&
        categoria == other.categoria &&
        codigo == other.codigo &&
        propriedade == other.propriedade &&
        estado == other.estado &&
        descricao == other.descricao &&
        fotoId == other.fotoId &&
        registradoEm == other.registradoEm;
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
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LeituraSaida')
          ..add('id', id)
          ..add('categoria', categoria)
          ..add('codigo', codigo)
          ..add('propriedade', propriedade)
          ..add('estado', estado)
          ..add('descricao', descricao)
          ..add('fotoId', fotoId)
          ..add('registradoEm', registradoEm))
        .toString();
  }
}

class LeituraSaidaBuilder
    implements Builder<LeituraSaida, LeituraSaidaBuilder> {
  _$LeituraSaida? _$v;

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

  LeituraSaidaBuilder() {
    LeituraSaida._defaults(this);
  }

  LeituraSaidaBuilder get _$this {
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
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LeituraSaida other) {
    _$v = other as _$LeituraSaida;
  }

  @override
  void update(void Function(LeituraSaidaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LeituraSaida build() => _build();

  _$LeituraSaida _build() {
    final _$result =
        _$v ??
        _$LeituraSaida._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'LeituraSaida', 'id'),
          categoria: BuiltValueNullFieldError.checkNotNull(
            categoria,
            r'LeituraSaida',
            'categoria',
          ),
          codigo: codigo,
          propriedade: BuiltValueNullFieldError.checkNotNull(
            propriedade,
            r'LeituraSaida',
            'propriedade',
          ),
          estado: estado,
          descricao: descricao,
          fotoId: fotoId,
          registradoEm: BuiltValueNullFieldError.checkNotNull(
            registradoEm,
            r'LeituraSaida',
            'registradoEm',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
