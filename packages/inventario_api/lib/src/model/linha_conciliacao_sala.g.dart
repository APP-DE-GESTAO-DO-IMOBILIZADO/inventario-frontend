// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'linha_conciliacao_sala.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LinhaConciliacaoSala extends LinhaConciliacaoSala {
  @override
  final String categoria;
  @override
  final int contagem;
  @override
  final int registros;
  @override
  final int comPlaqueta;
  @override
  final int semPlaqueta;
  @override
  final int terceirosOuNaoPatrimoniados;
  @override
  final int diferenca;

  factory _$LinhaConciliacaoSala([
    void Function(LinhaConciliacaoSalaBuilder)? updates,
  ]) => (LinhaConciliacaoSalaBuilder()..update(updates))._build();

  _$LinhaConciliacaoSala._({
    required this.categoria,
    required this.contagem,
    required this.registros,
    required this.comPlaqueta,
    required this.semPlaqueta,
    required this.terceirosOuNaoPatrimoniados,
    required this.diferenca,
  }) : super._();
  @override
  LinhaConciliacaoSala rebuild(
    void Function(LinhaConciliacaoSalaBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  LinhaConciliacaoSalaBuilder toBuilder() =>
      LinhaConciliacaoSalaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LinhaConciliacaoSala &&
        categoria == other.categoria &&
        contagem == other.contagem &&
        registros == other.registros &&
        comPlaqueta == other.comPlaqueta &&
        semPlaqueta == other.semPlaqueta &&
        terceirosOuNaoPatrimoniados == other.terceirosOuNaoPatrimoniados &&
        diferenca == other.diferenca;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, categoria.hashCode);
    _$hash = $jc(_$hash, contagem.hashCode);
    _$hash = $jc(_$hash, registros.hashCode);
    _$hash = $jc(_$hash, comPlaqueta.hashCode);
    _$hash = $jc(_$hash, semPlaqueta.hashCode);
    _$hash = $jc(_$hash, terceirosOuNaoPatrimoniados.hashCode);
    _$hash = $jc(_$hash, diferenca.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LinhaConciliacaoSala')
          ..add('categoria', categoria)
          ..add('contagem', contagem)
          ..add('registros', registros)
          ..add('comPlaqueta', comPlaqueta)
          ..add('semPlaqueta', semPlaqueta)
          ..add('terceirosOuNaoPatrimoniados', terceirosOuNaoPatrimoniados)
          ..add('diferenca', diferenca))
        .toString();
  }
}

class LinhaConciliacaoSalaBuilder
    implements Builder<LinhaConciliacaoSala, LinhaConciliacaoSalaBuilder> {
  _$LinhaConciliacaoSala? _$v;

  String? _categoria;
  String? get categoria => _$this._categoria;
  set categoria(String? categoria) => _$this._categoria = categoria;

  int? _contagem;
  int? get contagem => _$this._contagem;
  set contagem(int? contagem) => _$this._contagem = contagem;

  int? _registros;
  int? get registros => _$this._registros;
  set registros(int? registros) => _$this._registros = registros;

  int? _comPlaqueta;
  int? get comPlaqueta => _$this._comPlaqueta;
  set comPlaqueta(int? comPlaqueta) => _$this._comPlaqueta = comPlaqueta;

  int? _semPlaqueta;
  int? get semPlaqueta => _$this._semPlaqueta;
  set semPlaqueta(int? semPlaqueta) => _$this._semPlaqueta = semPlaqueta;

  int? _terceirosOuNaoPatrimoniados;
  int? get terceirosOuNaoPatrimoniados => _$this._terceirosOuNaoPatrimoniados;
  set terceirosOuNaoPatrimoniados(int? terceirosOuNaoPatrimoniados) =>
      _$this._terceirosOuNaoPatrimoniados = terceirosOuNaoPatrimoniados;

  int? _diferenca;
  int? get diferenca => _$this._diferenca;
  set diferenca(int? diferenca) => _$this._diferenca = diferenca;

  LinhaConciliacaoSalaBuilder() {
    LinhaConciliacaoSala._defaults(this);
  }

  LinhaConciliacaoSalaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _categoria = $v.categoria;
      _contagem = $v.contagem;
      _registros = $v.registros;
      _comPlaqueta = $v.comPlaqueta;
      _semPlaqueta = $v.semPlaqueta;
      _terceirosOuNaoPatrimoniados = $v.terceirosOuNaoPatrimoniados;
      _diferenca = $v.diferenca;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LinhaConciliacaoSala other) {
    _$v = other as _$LinhaConciliacaoSala;
  }

  @override
  void update(void Function(LinhaConciliacaoSalaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LinhaConciliacaoSala build() => _build();

  _$LinhaConciliacaoSala _build() {
    final _$result =
        _$v ??
        _$LinhaConciliacaoSala._(
          categoria: BuiltValueNullFieldError.checkNotNull(
            categoria,
            r'LinhaConciliacaoSala',
            'categoria',
          ),
          contagem: BuiltValueNullFieldError.checkNotNull(
            contagem,
            r'LinhaConciliacaoSala',
            'contagem',
          ),
          registros: BuiltValueNullFieldError.checkNotNull(
            registros,
            r'LinhaConciliacaoSala',
            'registros',
          ),
          comPlaqueta: BuiltValueNullFieldError.checkNotNull(
            comPlaqueta,
            r'LinhaConciliacaoSala',
            'comPlaqueta',
          ),
          semPlaqueta: BuiltValueNullFieldError.checkNotNull(
            semPlaqueta,
            r'LinhaConciliacaoSala',
            'semPlaqueta',
          ),
          terceirosOuNaoPatrimoniados: BuiltValueNullFieldError.checkNotNull(
            terceirosOuNaoPatrimoniados,
            r'LinhaConciliacaoSala',
            'terceirosOuNaoPatrimoniados',
          ),
          diferenca: BuiltValueNullFieldError.checkNotNull(
            diferenca,
            r'LinhaConciliacaoSala',
            'diferenca',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
