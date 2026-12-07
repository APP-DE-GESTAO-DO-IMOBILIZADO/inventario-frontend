// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'estado_sala.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$EstadoSala extends EstadoSala {
  @override
  final SalaResumo sala;
  @override
  final bool fechada;
  @override
  final FechamentoInfo? fechamento;
  @override
  final DateTime? abertaDesde;
  @override
  final ContagemVigente? contagem;
  @override
  final BuiltList<LeituraSaida> leituras;
  @override
  final BuiltList<LinhaConciliacaoSala> conciliacao;
  @override
  final BuiltList<PendenciaSaida> pendencias;
  @override
  final BuiltList<String> avisos;
  @override
  final bool podeFechar;

  factory _$EstadoSala([void Function(EstadoSalaBuilder)? updates]) =>
      (EstadoSalaBuilder()..update(updates))._build();

  _$EstadoSala._({
    required this.sala,
    required this.fechada,
    this.fechamento,
    this.abertaDesde,
    this.contagem,
    required this.leituras,
    required this.conciliacao,
    required this.pendencias,
    required this.avisos,
    required this.podeFechar,
  }) : super._();
  @override
  EstadoSala rebuild(void Function(EstadoSalaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  EstadoSalaBuilder toBuilder() => EstadoSalaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is EstadoSala &&
        sala == other.sala &&
        fechada == other.fechada &&
        fechamento == other.fechamento &&
        abertaDesde == other.abertaDesde &&
        contagem == other.contagem &&
        leituras == other.leituras &&
        conciliacao == other.conciliacao &&
        pendencias == other.pendencias &&
        avisos == other.avisos &&
        podeFechar == other.podeFechar;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sala.hashCode);
    _$hash = $jc(_$hash, fechada.hashCode);
    _$hash = $jc(_$hash, fechamento.hashCode);
    _$hash = $jc(_$hash, abertaDesde.hashCode);
    _$hash = $jc(_$hash, contagem.hashCode);
    _$hash = $jc(_$hash, leituras.hashCode);
    _$hash = $jc(_$hash, conciliacao.hashCode);
    _$hash = $jc(_$hash, pendencias.hashCode);
    _$hash = $jc(_$hash, avisos.hashCode);
    _$hash = $jc(_$hash, podeFechar.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'EstadoSala')
          ..add('sala', sala)
          ..add('fechada', fechada)
          ..add('fechamento', fechamento)
          ..add('abertaDesde', abertaDesde)
          ..add('contagem', contagem)
          ..add('leituras', leituras)
          ..add('conciliacao', conciliacao)
          ..add('pendencias', pendencias)
          ..add('avisos', avisos)
          ..add('podeFechar', podeFechar))
        .toString();
  }
}

class EstadoSalaBuilder implements Builder<EstadoSala, EstadoSalaBuilder> {
  _$EstadoSala? _$v;

  SalaResumoBuilder? _sala;
  SalaResumoBuilder get sala => _$this._sala ??= SalaResumoBuilder();
  set sala(SalaResumoBuilder? sala) => _$this._sala = sala;

  bool? _fechada;
  bool? get fechada => _$this._fechada;
  set fechada(bool? fechada) => _$this._fechada = fechada;

  FechamentoInfoBuilder? _fechamento;
  FechamentoInfoBuilder get fechamento =>
      _$this._fechamento ??= FechamentoInfoBuilder();
  set fechamento(FechamentoInfoBuilder? fechamento) =>
      _$this._fechamento = fechamento;

  DateTime? _abertaDesde;
  DateTime? get abertaDesde => _$this._abertaDesde;
  set abertaDesde(DateTime? abertaDesde) => _$this._abertaDesde = abertaDesde;

  ContagemVigenteBuilder? _contagem;
  ContagemVigenteBuilder get contagem =>
      _$this._contagem ??= ContagemVigenteBuilder();
  set contagem(ContagemVigenteBuilder? contagem) => _$this._contagem = contagem;

  ListBuilder<LeituraSaida>? _leituras;
  ListBuilder<LeituraSaida> get leituras =>
      _$this._leituras ??= ListBuilder<LeituraSaida>();
  set leituras(ListBuilder<LeituraSaida>? leituras) =>
      _$this._leituras = leituras;

  ListBuilder<LinhaConciliacaoSala>? _conciliacao;
  ListBuilder<LinhaConciliacaoSala> get conciliacao =>
      _$this._conciliacao ??= ListBuilder<LinhaConciliacaoSala>();
  set conciliacao(ListBuilder<LinhaConciliacaoSala>? conciliacao) =>
      _$this._conciliacao = conciliacao;

  ListBuilder<PendenciaSaida>? _pendencias;
  ListBuilder<PendenciaSaida> get pendencias =>
      _$this._pendencias ??= ListBuilder<PendenciaSaida>();
  set pendencias(ListBuilder<PendenciaSaida>? pendencias) =>
      _$this._pendencias = pendencias;

  ListBuilder<String>? _avisos;
  ListBuilder<String> get avisos => _$this._avisos ??= ListBuilder<String>();
  set avisos(ListBuilder<String>? avisos) => _$this._avisos = avisos;

  bool? _podeFechar;
  bool? get podeFechar => _$this._podeFechar;
  set podeFechar(bool? podeFechar) => _$this._podeFechar = podeFechar;

  EstadoSalaBuilder() {
    EstadoSala._defaults(this);
  }

  EstadoSalaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sala = $v.sala.toBuilder();
      _fechada = $v.fechada;
      _fechamento = $v.fechamento?.toBuilder();
      _abertaDesde = $v.abertaDesde;
      _contagem = $v.contagem?.toBuilder();
      _leituras = $v.leituras.toBuilder();
      _conciliacao = $v.conciliacao.toBuilder();
      _pendencias = $v.pendencias.toBuilder();
      _avisos = $v.avisos.toBuilder();
      _podeFechar = $v.podeFechar;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(EstadoSala other) {
    _$v = other as _$EstadoSala;
  }

  @override
  void update(void Function(EstadoSalaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  EstadoSala build() => _build();

  _$EstadoSala _build() {
    _$EstadoSala _$result;
    try {
      _$result =
          _$v ??
          _$EstadoSala._(
            sala: sala.build(),
            fechada: BuiltValueNullFieldError.checkNotNull(
              fechada,
              r'EstadoSala',
              'fechada',
            ),
            fechamento: _fechamento?.build(),
            abertaDesde: abertaDesde,
            contagem: _contagem?.build(),
            leituras: leituras.build(),
            conciliacao: conciliacao.build(),
            pendencias: pendencias.build(),
            avisos: avisos.build(),
            podeFechar: BuiltValueNullFieldError.checkNotNull(
              podeFechar,
              r'EstadoSala',
              'podeFechar',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'sala';
        sala.build();

        _$failedField = 'fechamento';
        _fechamento?.build();

        _$failedField = 'contagem';
        _contagem?.build();
        _$failedField = 'leituras';
        leituras.build();
        _$failedField = 'conciliacao';
        conciliacao.build();
        _$failedField = 'pendencias';
        pendencias.build();
        _$failedField = 'avisos';
        avisos.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'EstadoSala',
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
