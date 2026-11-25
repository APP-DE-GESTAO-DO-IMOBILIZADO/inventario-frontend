// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sala_painel.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SalaPainelSituacaoEnum _$salaPainelSituacaoEnum_naoIniciada =
    const SalaPainelSituacaoEnum._('naoIniciada');
const SalaPainelSituacaoEnum _$salaPainelSituacaoEnum_emAndamento =
    const SalaPainelSituacaoEnum._('emAndamento');
const SalaPainelSituacaoEnum _$salaPainelSituacaoEnum_fechada =
    const SalaPainelSituacaoEnum._('fechada');

SalaPainelSituacaoEnum _$salaPainelSituacaoEnumValueOf(String name) {
  switch (name) {
    case 'naoIniciada':
      return _$salaPainelSituacaoEnum_naoIniciada;
    case 'emAndamento':
      return _$salaPainelSituacaoEnum_emAndamento;
    case 'fechada':
      return _$salaPainelSituacaoEnum_fechada;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SalaPainelSituacaoEnum> _$salaPainelSituacaoEnumValues =
    BuiltSet<SalaPainelSituacaoEnum>(const <SalaPainelSituacaoEnum>[
      _$salaPainelSituacaoEnum_naoIniciada,
      _$salaPainelSituacaoEnum_emAndamento,
      _$salaPainelSituacaoEnum_fechada,
    ]);

Serializer<SalaPainelSituacaoEnum> _$salaPainelSituacaoEnumSerializer =
    _$SalaPainelSituacaoEnumSerializer();

class _$SalaPainelSituacaoEnumSerializer
    implements PrimitiveSerializer<SalaPainelSituacaoEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'naoIniciada': 'nao_iniciada',
    'emAndamento': 'em_andamento',
    'fechada': 'fechada',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'nao_iniciada': 'naoIniciada',
    'em_andamento': 'emAndamento',
    'fechada': 'fechada',
  };

  @override
  final Iterable<Type> types = const <Type>[SalaPainelSituacaoEnum];
  @override
  final String wireName = 'SalaPainelSituacaoEnum';

  @override
  Object serialize(
    Serializers serializers,
    SalaPainelSituacaoEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SalaPainelSituacaoEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SalaPainelSituacaoEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SalaPainel extends SalaPainel {
  @override
  final String id;
  @override
  final String codigo;
  @override
  final String nome;
  @override
  final String unidadeId;
  @override
  final SalaPainelSituacaoEnum situacao;
  @override
  final int leituras;

  factory _$SalaPainel([void Function(SalaPainelBuilder)? updates]) =>
      (SalaPainelBuilder()..update(updates))._build();

  _$SalaPainel._({
    required this.id,
    required this.codigo,
    required this.nome,
    required this.unidadeId,
    required this.situacao,
    required this.leituras,
  }) : super._();
  @override
  SalaPainel rebuild(void Function(SalaPainelBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SalaPainelBuilder toBuilder() => SalaPainelBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SalaPainel &&
        id == other.id &&
        codigo == other.codigo &&
        nome == other.nome &&
        unidadeId == other.unidadeId &&
        situacao == other.situacao &&
        leituras == other.leituras;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, codigo.hashCode);
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jc(_$hash, unidadeId.hashCode);
    _$hash = $jc(_$hash, situacao.hashCode);
    _$hash = $jc(_$hash, leituras.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SalaPainel')
          ..add('id', id)
          ..add('codigo', codigo)
          ..add('nome', nome)
          ..add('unidadeId', unidadeId)
          ..add('situacao', situacao)
          ..add('leituras', leituras))
        .toString();
  }
}

class SalaPainelBuilder implements Builder<SalaPainel, SalaPainelBuilder> {
  _$SalaPainel? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _codigo;
  String? get codigo => _$this._codigo;
  set codigo(String? codigo) => _$this._codigo = codigo;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  String? _unidadeId;
  String? get unidadeId => _$this._unidadeId;
  set unidadeId(String? unidadeId) => _$this._unidadeId = unidadeId;

  SalaPainelSituacaoEnum? _situacao;
  SalaPainelSituacaoEnum? get situacao => _$this._situacao;
  set situacao(SalaPainelSituacaoEnum? situacao) => _$this._situacao = situacao;

  int? _leituras;
  int? get leituras => _$this._leituras;
  set leituras(int? leituras) => _$this._leituras = leituras;

  SalaPainelBuilder() {
    SalaPainel._defaults(this);
  }

  SalaPainelBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _codigo = $v.codigo;
      _nome = $v.nome;
      _unidadeId = $v.unidadeId;
      _situacao = $v.situacao;
      _leituras = $v.leituras;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SalaPainel other) {
    _$v = other as _$SalaPainel;
  }

  @override
  void update(void Function(SalaPainelBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SalaPainel build() => _build();

  _$SalaPainel _build() {
    final _$result =
        _$v ??
        _$SalaPainel._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'SalaPainel', 'id'),
          codigo: BuiltValueNullFieldError.checkNotNull(
            codigo,
            r'SalaPainel',
            'codigo',
          ),
          nome: BuiltValueNullFieldError.checkNotNull(
            nome,
            r'SalaPainel',
            'nome',
          ),
          unidadeId: BuiltValueNullFieldError.checkNotNull(
            unidadeId,
            r'SalaPainel',
            'unidadeId',
          ),
          situacao: BuiltValueNullFieldError.checkNotNull(
            situacao,
            r'SalaPainel',
            'situacao',
          ),
          leituras: BuiltValueNullFieldError.checkNotNull(
            leituras,
            r'SalaPainel',
            'leituras',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
