// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'justificativa_entrada.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$JustificativaEntrada extends JustificativaEntrada {
  @override
  final String chavePendencia;
  @override
  final String codigo;
  @override
  final String? texto;

  factory _$JustificativaEntrada([
    void Function(JustificativaEntradaBuilder)? updates,
  ]) => (JustificativaEntradaBuilder()..update(updates))._build();

  _$JustificativaEntrada._({
    required this.chavePendencia,
    required this.codigo,
    this.texto,
  }) : super._();
  @override
  JustificativaEntrada rebuild(
    void Function(JustificativaEntradaBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  JustificativaEntradaBuilder toBuilder() =>
      JustificativaEntradaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is JustificativaEntrada &&
        chavePendencia == other.chavePendencia &&
        codigo == other.codigo &&
        texto == other.texto;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, chavePendencia.hashCode);
    _$hash = $jc(_$hash, codigo.hashCode);
    _$hash = $jc(_$hash, texto.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'JustificativaEntrada')
          ..add('chavePendencia', chavePendencia)
          ..add('codigo', codigo)
          ..add('texto', texto))
        .toString();
  }
}

class JustificativaEntradaBuilder
    implements Builder<JustificativaEntrada, JustificativaEntradaBuilder> {
  _$JustificativaEntrada? _$v;

  String? _chavePendencia;
  String? get chavePendencia => _$this._chavePendencia;
  set chavePendencia(String? chavePendencia) =>
      _$this._chavePendencia = chavePendencia;

  String? _codigo;
  String? get codigo => _$this._codigo;
  set codigo(String? codigo) => _$this._codigo = codigo;

  String? _texto;
  String? get texto => _$this._texto;
  set texto(String? texto) => _$this._texto = texto;

  JustificativaEntradaBuilder() {
    JustificativaEntrada._defaults(this);
  }

  JustificativaEntradaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _chavePendencia = $v.chavePendencia;
      _codigo = $v.codigo;
      _texto = $v.texto;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(JustificativaEntrada other) {
    _$v = other as _$JustificativaEntrada;
  }

  @override
  void update(void Function(JustificativaEntradaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  JustificativaEntrada build() => _build();

  _$JustificativaEntrada _build() {
    final _$result =
        _$v ??
        _$JustificativaEntrada._(
          chavePendencia: BuiltValueNullFieldError.checkNotNull(
            chavePendencia,
            r'JustificativaEntrada',
            'chavePendencia',
          ),
          codigo: BuiltValueNullFieldError.checkNotNull(
            codigo,
            r'JustificativaEntrada',
            'codigo',
          ),
          texto: texto,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
