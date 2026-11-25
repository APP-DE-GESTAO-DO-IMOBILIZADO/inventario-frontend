// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pendencia_saida.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PendenciaSaida extends PendenciaSaida {
  @override
  final String chave;
  @override
  final String tipo;
  @override
  final String mensagem;
  @override
  final String? categoria;
  @override
  final String? codigo;
  @override
  final int? quantidade;
  @override
  final BuiltList<JsonObject?>? justificativa;
  @override
  final bool aberta;

  factory _$PendenciaSaida([void Function(PendenciaSaidaBuilder)? updates]) =>
      (PendenciaSaidaBuilder()..update(updates))._build();

  _$PendenciaSaida._({
    required this.chave,
    required this.tipo,
    required this.mensagem,
    this.categoria,
    this.codigo,
    this.quantidade,
    this.justificativa,
    required this.aberta,
  }) : super._();
  @override
  PendenciaSaida rebuild(void Function(PendenciaSaidaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PendenciaSaidaBuilder toBuilder() => PendenciaSaidaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PendenciaSaida &&
        chave == other.chave &&
        tipo == other.tipo &&
        mensagem == other.mensagem &&
        categoria == other.categoria &&
        codigo == other.codigo &&
        quantidade == other.quantidade &&
        justificativa == other.justificativa &&
        aberta == other.aberta;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, chave.hashCode);
    _$hash = $jc(_$hash, tipo.hashCode);
    _$hash = $jc(_$hash, mensagem.hashCode);
    _$hash = $jc(_$hash, categoria.hashCode);
    _$hash = $jc(_$hash, codigo.hashCode);
    _$hash = $jc(_$hash, quantidade.hashCode);
    _$hash = $jc(_$hash, justificativa.hashCode);
    _$hash = $jc(_$hash, aberta.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PendenciaSaida')
          ..add('chave', chave)
          ..add('tipo', tipo)
          ..add('mensagem', mensagem)
          ..add('categoria', categoria)
          ..add('codigo', codigo)
          ..add('quantidade', quantidade)
          ..add('justificativa', justificativa)
          ..add('aberta', aberta))
        .toString();
  }
}

class PendenciaSaidaBuilder
    implements Builder<PendenciaSaida, PendenciaSaidaBuilder> {
  _$PendenciaSaida? _$v;

  String? _chave;
  String? get chave => _$this._chave;
  set chave(String? chave) => _$this._chave = chave;

  String? _tipo;
  String? get tipo => _$this._tipo;
  set tipo(String? tipo) => _$this._tipo = tipo;

  String? _mensagem;
  String? get mensagem => _$this._mensagem;
  set mensagem(String? mensagem) => _$this._mensagem = mensagem;

  String? _categoria;
  String? get categoria => _$this._categoria;
  set categoria(String? categoria) => _$this._categoria = categoria;

  String? _codigo;
  String? get codigo => _$this._codigo;
  set codigo(String? codigo) => _$this._codigo = codigo;

  int? _quantidade;
  int? get quantidade => _$this._quantidade;
  set quantidade(int? quantidade) => _$this._quantidade = quantidade;

  ListBuilder<JsonObject?>? _justificativa;
  ListBuilder<JsonObject?> get justificativa =>
      _$this._justificativa ??= ListBuilder<JsonObject?>();
  set justificativa(ListBuilder<JsonObject?>? justificativa) =>
      _$this._justificativa = justificativa;

  bool? _aberta;
  bool? get aberta => _$this._aberta;
  set aberta(bool? aberta) => _$this._aberta = aberta;

  PendenciaSaidaBuilder() {
    PendenciaSaida._defaults(this);
  }

  PendenciaSaidaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _chave = $v.chave;
      _tipo = $v.tipo;
      _mensagem = $v.mensagem;
      _categoria = $v.categoria;
      _codigo = $v.codigo;
      _quantidade = $v.quantidade;
      _justificativa = $v.justificativa?.toBuilder();
      _aberta = $v.aberta;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PendenciaSaida other) {
    _$v = other as _$PendenciaSaida;
  }

  @override
  void update(void Function(PendenciaSaidaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PendenciaSaida build() => _build();

  _$PendenciaSaida _build() {
    _$PendenciaSaida _$result;
    try {
      _$result =
          _$v ??
          _$PendenciaSaida._(
            chave: BuiltValueNullFieldError.checkNotNull(
              chave,
              r'PendenciaSaida',
              'chave',
            ),
            tipo: BuiltValueNullFieldError.checkNotNull(
              tipo,
              r'PendenciaSaida',
              'tipo',
            ),
            mensagem: BuiltValueNullFieldError.checkNotNull(
              mensagem,
              r'PendenciaSaida',
              'mensagem',
            ),
            categoria: categoria,
            codigo: codigo,
            quantidade: quantidade,
            justificativa: _justificativa?.build(),
            aberta: BuiltValueNullFieldError.checkNotNull(
              aberta,
              r'PendenciaSaida',
              'aberta',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'justificativa';
        _justificativa?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PendenciaSaida',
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
