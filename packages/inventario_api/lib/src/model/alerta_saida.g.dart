// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alerta_saida.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AlertaSaida extends AlertaSaida {
  @override
  final String tipo;
  @override
  final String mensagem;
  @override
  final String? codigo;
  @override
  final String? sala;

  factory _$AlertaSaida([void Function(AlertaSaidaBuilder)? updates]) =>
      (AlertaSaidaBuilder()..update(updates))._build();

  _$AlertaSaida._({
    required this.tipo,
    required this.mensagem,
    this.codigo,
    this.sala,
  }) : super._();
  @override
  AlertaSaida rebuild(void Function(AlertaSaidaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AlertaSaidaBuilder toBuilder() => AlertaSaidaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AlertaSaida &&
        tipo == other.tipo &&
        mensagem == other.mensagem &&
        codigo == other.codigo &&
        sala == other.sala;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tipo.hashCode);
    _$hash = $jc(_$hash, mensagem.hashCode);
    _$hash = $jc(_$hash, codigo.hashCode);
    _$hash = $jc(_$hash, sala.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AlertaSaida')
          ..add('tipo', tipo)
          ..add('mensagem', mensagem)
          ..add('codigo', codigo)
          ..add('sala', sala))
        .toString();
  }
}

class AlertaSaidaBuilder implements Builder<AlertaSaida, AlertaSaidaBuilder> {
  _$AlertaSaida? _$v;

  String? _tipo;
  String? get tipo => _$this._tipo;
  set tipo(String? tipo) => _$this._tipo = tipo;

  String? _mensagem;
  String? get mensagem => _$this._mensagem;
  set mensagem(String? mensagem) => _$this._mensagem = mensagem;

  String? _codigo;
  String? get codigo => _$this._codigo;
  set codigo(String? codigo) => _$this._codigo = codigo;

  String? _sala;
  String? get sala => _$this._sala;
  set sala(String? sala) => _$this._sala = sala;

  AlertaSaidaBuilder() {
    AlertaSaida._defaults(this);
  }

  AlertaSaidaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tipo = $v.tipo;
      _mensagem = $v.mensagem;
      _codigo = $v.codigo;
      _sala = $v.sala;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AlertaSaida other) {
    _$v = other as _$AlertaSaida;
  }

  @override
  void update(void Function(AlertaSaidaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AlertaSaida build() => _build();

  _$AlertaSaida _build() {
    final _$result =
        _$v ??
        _$AlertaSaida._(
          tipo: BuiltValueNullFieldError.checkNotNull(
            tipo,
            r'AlertaSaida',
            'tipo',
          ),
          mensagem: BuiltValueNullFieldError.checkNotNull(
            mensagem,
            r'AlertaSaida',
            'mensagem',
          ),
          codigo: codigo,
          sala: sala,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
