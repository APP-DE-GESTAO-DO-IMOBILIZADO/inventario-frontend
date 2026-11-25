// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contagem_registrada.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ContagemRegistrada extends ContagemRegistrada {
  @override
  final int versao;
  @override
  final BuiltMap<String, int> contagem;

  factory _$ContagemRegistrada([
    void Function(ContagemRegistradaBuilder)? updates,
  ]) => (ContagemRegistradaBuilder()..update(updates))._build();

  _$ContagemRegistrada._({required this.versao, required this.contagem})
    : super._();
  @override
  ContagemRegistrada rebuild(
    void Function(ContagemRegistradaBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ContagemRegistradaBuilder toBuilder() =>
      ContagemRegistradaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ContagemRegistrada &&
        versao == other.versao &&
        contagem == other.contagem;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, versao.hashCode);
    _$hash = $jc(_$hash, contagem.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ContagemRegistrada')
          ..add('versao', versao)
          ..add('contagem', contagem))
        .toString();
  }
}

class ContagemRegistradaBuilder
    implements Builder<ContagemRegistrada, ContagemRegistradaBuilder> {
  _$ContagemRegistrada? _$v;

  int? _versao;
  int? get versao => _$this._versao;
  set versao(int? versao) => _$this._versao = versao;

  MapBuilder<String, int>? _contagem;
  MapBuilder<String, int> get contagem =>
      _$this._contagem ??= MapBuilder<String, int>();
  set contagem(MapBuilder<String, int>? contagem) =>
      _$this._contagem = contagem;

  ContagemRegistradaBuilder() {
    ContagemRegistrada._defaults(this);
  }

  ContagemRegistradaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _versao = $v.versao;
      _contagem = $v.contagem.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ContagemRegistrada other) {
    _$v = other as _$ContagemRegistrada;
  }

  @override
  void update(void Function(ContagemRegistradaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ContagemRegistrada build() => _build();

  _$ContagemRegistrada _build() {
    _$ContagemRegistrada _$result;
    try {
      _$result =
          _$v ??
          _$ContagemRegistrada._(
            versao: BuiltValueNullFieldError.checkNotNull(
              versao,
              r'ContagemRegistrada',
              'versao',
            ),
            contagem: contagem.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'contagem';
        contagem.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ContagemRegistrada',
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
