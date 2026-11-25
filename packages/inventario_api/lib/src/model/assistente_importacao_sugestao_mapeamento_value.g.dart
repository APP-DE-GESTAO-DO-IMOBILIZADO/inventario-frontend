// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assistente_importacao_sugestao_mapeamento_value.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AssistenteImportacaoSugestaoMapeamentoValue
    extends AssistenteImportacaoSugestaoMapeamentoValue {
  @override
  final AnyOf anyOf;

  factory _$AssistenteImportacaoSugestaoMapeamentoValue([
    void Function(AssistenteImportacaoSugestaoMapeamentoValueBuilder)? updates,
  ]) => (AssistenteImportacaoSugestaoMapeamentoValueBuilder()..update(updates))
      ._build();

  _$AssistenteImportacaoSugestaoMapeamentoValue._({required this.anyOf})
    : super._();
  @override
  AssistenteImportacaoSugestaoMapeamentoValue rebuild(
    void Function(AssistenteImportacaoSugestaoMapeamentoValueBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AssistenteImportacaoSugestaoMapeamentoValueBuilder toBuilder() =>
      AssistenteImportacaoSugestaoMapeamentoValueBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AssistenteImportacaoSugestaoMapeamentoValue &&
        anyOf == other.anyOf;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, anyOf.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'AssistenteImportacaoSugestaoMapeamentoValue',
    )..add('anyOf', anyOf)).toString();
  }
}

class AssistenteImportacaoSugestaoMapeamentoValueBuilder
    implements
        Builder<
          AssistenteImportacaoSugestaoMapeamentoValue,
          AssistenteImportacaoSugestaoMapeamentoValueBuilder
        > {
  _$AssistenteImportacaoSugestaoMapeamentoValue? _$v;

  AnyOf? _anyOf;
  AnyOf? get anyOf => _$this._anyOf;
  set anyOf(AnyOf? anyOf) => _$this._anyOf = anyOf;

  AssistenteImportacaoSugestaoMapeamentoValueBuilder() {
    AssistenteImportacaoSugestaoMapeamentoValue._defaults(this);
  }

  AssistenteImportacaoSugestaoMapeamentoValueBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _anyOf = $v.anyOf;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AssistenteImportacaoSugestaoMapeamentoValue other) {
    _$v = other as _$AssistenteImportacaoSugestaoMapeamentoValue;
  }

  @override
  void update(
    void Function(AssistenteImportacaoSugestaoMapeamentoValueBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  AssistenteImportacaoSugestaoMapeamentoValue build() => _build();

  _$AssistenteImportacaoSugestaoMapeamentoValue _build() {
    final _$result =
        _$v ??
        _$AssistenteImportacaoSugestaoMapeamentoValue._(
          anyOf: BuiltValueNullFieldError.checkNotNull(
            anyOf,
            r'AssistenteImportacaoSugestaoMapeamentoValue',
            'anyOf',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
