// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assistente_importacao.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AssistenteImportacao extends AssistenteImportacao {
  @override
  final BuiltList<String>? cabecalhos;
  @override
  final BuiltMap<String, AssistenteImportacaoSugestaoMapeamentoValue?>?
  sugestaoMapeamento;
  @override
  final BuiltList<String>? textos;
  @override
  final BuiltMap<String, AssistenteImportacaoSugestaoMapeamentoValue?>?
  sugestaoDePara;

  factory _$AssistenteImportacao([
    void Function(AssistenteImportacaoBuilder)? updates,
  ]) => (AssistenteImportacaoBuilder()..update(updates))._build();

  _$AssistenteImportacao._({
    this.cabecalhos,
    this.sugestaoMapeamento,
    this.textos,
    this.sugestaoDePara,
  }) : super._();
  @override
  AssistenteImportacao rebuild(
    void Function(AssistenteImportacaoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AssistenteImportacaoBuilder toBuilder() =>
      AssistenteImportacaoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AssistenteImportacao &&
        cabecalhos == other.cabecalhos &&
        sugestaoMapeamento == other.sugestaoMapeamento &&
        textos == other.textos &&
        sugestaoDePara == other.sugestaoDePara;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cabecalhos.hashCode);
    _$hash = $jc(_$hash, sugestaoMapeamento.hashCode);
    _$hash = $jc(_$hash, textos.hashCode);
    _$hash = $jc(_$hash, sugestaoDePara.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AssistenteImportacao')
          ..add('cabecalhos', cabecalhos)
          ..add('sugestaoMapeamento', sugestaoMapeamento)
          ..add('textos', textos)
          ..add('sugestaoDePara', sugestaoDePara))
        .toString();
  }
}

class AssistenteImportacaoBuilder
    implements Builder<AssistenteImportacao, AssistenteImportacaoBuilder> {
  _$AssistenteImportacao? _$v;

  ListBuilder<String>? _cabecalhos;
  ListBuilder<String> get cabecalhos =>
      _$this._cabecalhos ??= ListBuilder<String>();
  set cabecalhos(ListBuilder<String>? cabecalhos) =>
      _$this._cabecalhos = cabecalhos;

  MapBuilder<String, AssistenteImportacaoSugestaoMapeamentoValue?>?
  _sugestaoMapeamento;
  MapBuilder<String, AssistenteImportacaoSugestaoMapeamentoValue?>
  get sugestaoMapeamento => _$this._sugestaoMapeamento ??=
      MapBuilder<String, AssistenteImportacaoSugestaoMapeamentoValue?>();
  set sugestaoMapeamento(
    MapBuilder<String, AssistenteImportacaoSugestaoMapeamentoValue?>?
    sugestaoMapeamento,
  ) => _$this._sugestaoMapeamento = sugestaoMapeamento;

  ListBuilder<String>? _textos;
  ListBuilder<String> get textos => _$this._textos ??= ListBuilder<String>();
  set textos(ListBuilder<String>? textos) => _$this._textos = textos;

  MapBuilder<String, AssistenteImportacaoSugestaoMapeamentoValue?>?
  _sugestaoDePara;
  MapBuilder<String, AssistenteImportacaoSugestaoMapeamentoValue?>
  get sugestaoDePara => _$this._sugestaoDePara ??=
      MapBuilder<String, AssistenteImportacaoSugestaoMapeamentoValue?>();
  set sugestaoDePara(
    MapBuilder<String, AssistenteImportacaoSugestaoMapeamentoValue?>?
    sugestaoDePara,
  ) => _$this._sugestaoDePara = sugestaoDePara;

  AssistenteImportacaoBuilder() {
    AssistenteImportacao._defaults(this);
  }

  AssistenteImportacaoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cabecalhos = $v.cabecalhos?.toBuilder();
      _sugestaoMapeamento = $v.sugestaoMapeamento?.toBuilder();
      _textos = $v.textos?.toBuilder();
      _sugestaoDePara = $v.sugestaoDePara?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AssistenteImportacao other) {
    _$v = other as _$AssistenteImportacao;
  }

  @override
  void update(void Function(AssistenteImportacaoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AssistenteImportacao build() => _build();

  _$AssistenteImportacao _build() {
    _$AssistenteImportacao _$result;
    try {
      _$result =
          _$v ??
          _$AssistenteImportacao._(
            cabecalhos: _cabecalhos?.build(),
            sugestaoMapeamento: _sugestaoMapeamento?.build(),
            textos: _textos?.build(),
            sugestaoDePara: _sugestaoDePara?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'cabecalhos';
        _cabecalhos?.build();
        _$failedField = 'sugestaoMapeamento';
        _sugestaoMapeamento?.build();
        _$failedField = 'textos';
        _textos?.build();
        _$failedField = 'sugestaoDePara';
        _sugestaoDePara?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AssistenteImportacao',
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
