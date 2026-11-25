// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resultado_leitura.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ResultadoLeituraSituacaoEnum _$resultadoLeituraSituacaoEnum_aceita =
    const ResultadoLeituraSituacaoEnum._('aceita');
const ResultadoLeituraSituacaoEnum _$resultadoLeituraSituacaoEnum_jaRecebida =
    const ResultadoLeituraSituacaoEnum._('jaRecebida');
const ResultadoLeituraSituacaoEnum _$resultadoLeituraSituacaoEnum_duplicada =
    const ResultadoLeituraSituacaoEnum._('duplicada');
const ResultadoLeituraSituacaoEnum _$resultadoLeituraSituacaoEnum_conflito =
    const ResultadoLeituraSituacaoEnum._('conflito');
const ResultadoLeituraSituacaoEnum _$resultadoLeituraSituacaoEnum_salaFechada =
    const ResultadoLeituraSituacaoEnum._('salaFechada');
const ResultadoLeituraSituacaoEnum _$resultadoLeituraSituacaoEnum_invalida =
    const ResultadoLeituraSituacaoEnum._('invalida');

ResultadoLeituraSituacaoEnum _$resultadoLeituraSituacaoEnumValueOf(
  String name,
) {
  switch (name) {
    case 'aceita':
      return _$resultadoLeituraSituacaoEnum_aceita;
    case 'jaRecebida':
      return _$resultadoLeituraSituacaoEnum_jaRecebida;
    case 'duplicada':
      return _$resultadoLeituraSituacaoEnum_duplicada;
    case 'conflito':
      return _$resultadoLeituraSituacaoEnum_conflito;
    case 'salaFechada':
      return _$resultadoLeituraSituacaoEnum_salaFechada;
    case 'invalida':
      return _$resultadoLeituraSituacaoEnum_invalida;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ResultadoLeituraSituacaoEnum>
_$resultadoLeituraSituacaoEnumValues =
    BuiltSet<ResultadoLeituraSituacaoEnum>(const <ResultadoLeituraSituacaoEnum>[
      _$resultadoLeituraSituacaoEnum_aceita,
      _$resultadoLeituraSituacaoEnum_jaRecebida,
      _$resultadoLeituraSituacaoEnum_duplicada,
      _$resultadoLeituraSituacaoEnum_conflito,
      _$resultadoLeituraSituacaoEnum_salaFechada,
      _$resultadoLeituraSituacaoEnum_invalida,
    ]);

Serializer<ResultadoLeituraSituacaoEnum>
_$resultadoLeituraSituacaoEnumSerializer =
    _$ResultadoLeituraSituacaoEnumSerializer();

class _$ResultadoLeituraSituacaoEnumSerializer
    implements PrimitiveSerializer<ResultadoLeituraSituacaoEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'aceita': 'aceita',
    'jaRecebida': 'ja_recebida',
    'duplicada': 'duplicada',
    'conflito': 'conflito',
    'salaFechada': 'sala_fechada',
    'invalida': 'invalida',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'aceita': 'aceita',
    'ja_recebida': 'jaRecebida',
    'duplicada': 'duplicada',
    'conflito': 'conflito',
    'sala_fechada': 'salaFechada',
    'invalida': 'invalida',
  };

  @override
  final Iterable<Type> types = const <Type>[ResultadoLeituraSituacaoEnum];
  @override
  final String wireName = 'ResultadoLeituraSituacaoEnum';

  @override
  Object serialize(
    Serializers serializers,
    ResultadoLeituraSituacaoEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ResultadoLeituraSituacaoEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ResultadoLeituraSituacaoEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ResultadoLeitura extends ResultadoLeitura {
  @override
  final String id;
  @override
  final ResultadoLeituraSituacaoEnum situacao;
  @override
  final String? mensagem;

  factory _$ResultadoLeitura([
    void Function(ResultadoLeituraBuilder)? updates,
  ]) => (ResultadoLeituraBuilder()..update(updates))._build();

  _$ResultadoLeitura._({
    required this.id,
    required this.situacao,
    this.mensagem,
  }) : super._();
  @override
  ResultadoLeitura rebuild(void Function(ResultadoLeituraBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ResultadoLeituraBuilder toBuilder() =>
      ResultadoLeituraBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResultadoLeitura &&
        id == other.id &&
        situacao == other.situacao &&
        mensagem == other.mensagem;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, situacao.hashCode);
    _$hash = $jc(_$hash, mensagem.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResultadoLeitura')
          ..add('id', id)
          ..add('situacao', situacao)
          ..add('mensagem', mensagem))
        .toString();
  }
}

class ResultadoLeituraBuilder
    implements Builder<ResultadoLeitura, ResultadoLeituraBuilder> {
  _$ResultadoLeitura? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ResultadoLeituraSituacaoEnum? _situacao;
  ResultadoLeituraSituacaoEnum? get situacao => _$this._situacao;
  set situacao(ResultadoLeituraSituacaoEnum? situacao) =>
      _$this._situacao = situacao;

  String? _mensagem;
  String? get mensagem => _$this._mensagem;
  set mensagem(String? mensagem) => _$this._mensagem = mensagem;

  ResultadoLeituraBuilder() {
    ResultadoLeitura._defaults(this);
  }

  ResultadoLeituraBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _situacao = $v.situacao;
      _mensagem = $v.mensagem;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResultadoLeitura other) {
    _$v = other as _$ResultadoLeitura;
  }

  @override
  void update(void Function(ResultadoLeituraBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResultadoLeitura build() => _build();

  _$ResultadoLeitura _build() {
    final _$result =
        _$v ??
        _$ResultadoLeitura._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'ResultadoLeitura',
            'id',
          ),
          situacao: BuiltValueNullFieldError.checkNotNull(
            situacao,
            r'ResultadoLeitura',
            'situacao',
          ),
          mensagem: mensagem,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
