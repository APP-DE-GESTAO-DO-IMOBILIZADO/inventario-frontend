// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analise_saida.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AnaliseSaidaSituacaoEnum _$analiseSaidaSituacaoEnum_pendente =
    const AnaliseSaidaSituacaoEnum._('pendente');
const AnaliseSaidaSituacaoEnum _$analiseSaidaSituacaoEnum_concluida =
    const AnaliseSaidaSituacaoEnum._('concluida');
const AnaliseSaidaSituacaoEnum _$analiseSaidaSituacaoEnum_falhou =
    const AnaliseSaidaSituacaoEnum._('falhou');

AnaliseSaidaSituacaoEnum _$analiseSaidaSituacaoEnumValueOf(String name) {
  switch (name) {
    case 'pendente':
      return _$analiseSaidaSituacaoEnum_pendente;
    case 'concluida':
      return _$analiseSaidaSituacaoEnum_concluida;
    case 'falhou':
      return _$analiseSaidaSituacaoEnum_falhou;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AnaliseSaidaSituacaoEnum> _$analiseSaidaSituacaoEnumValues =
    BuiltSet<AnaliseSaidaSituacaoEnum>(const <AnaliseSaidaSituacaoEnum>[
      _$analiseSaidaSituacaoEnum_pendente,
      _$analiseSaidaSituacaoEnum_concluida,
      _$analiseSaidaSituacaoEnum_falhou,
    ]);

Serializer<AnaliseSaidaSituacaoEnum> _$analiseSaidaSituacaoEnumSerializer =
    _$AnaliseSaidaSituacaoEnumSerializer();

class _$AnaliseSaidaSituacaoEnumSerializer
    implements PrimitiveSerializer<AnaliseSaidaSituacaoEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'pendente': 'pendente',
    'concluida': 'concluida',
    'falhou': 'falhou',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'pendente': 'pendente',
    'concluida': 'concluida',
    'falhou': 'falhou',
  };

  @override
  final Iterable<Type> types = const <Type>[AnaliseSaidaSituacaoEnum];
  @override
  final String wireName = 'AnaliseSaidaSituacaoEnum';

  @override
  Object serialize(
    Serializers serializers,
    AnaliseSaidaSituacaoEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  AnaliseSaidaSituacaoEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => AnaliseSaidaSituacaoEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$AnaliseSaida extends AnaliseSaida {
  @override
  final String id;
  @override
  final AnaliseSaidaSituacaoEnum situacao;
  @override
  final String padraoCaptura;
  @override
  final String modelo;
  @override
  final DateTime solicitadoEm;
  @override
  final DateTime? concluidoEm;
  @override
  final String? erro;
  @override
  final BuiltMap<String, int>? contagem;
  @override
  final BuiltList<BemSugerido>? bens;
  @override
  final BuiltList<ItemIncerto>? itensIncertos;
  @override
  final String? observacoes;
  @override
  final BuiltList<String>? inconsistencias;

  factory _$AnaliseSaida([void Function(AnaliseSaidaBuilder)? updates]) =>
      (AnaliseSaidaBuilder()..update(updates))._build();

  _$AnaliseSaida._({
    required this.id,
    required this.situacao,
    required this.padraoCaptura,
    required this.modelo,
    required this.solicitadoEm,
    this.concluidoEm,
    this.erro,
    this.contagem,
    this.bens,
    this.itensIncertos,
    this.observacoes,
    this.inconsistencias,
  }) : super._();
  @override
  AnaliseSaida rebuild(void Function(AnaliseSaidaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AnaliseSaidaBuilder toBuilder() => AnaliseSaidaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AnaliseSaida &&
        id == other.id &&
        situacao == other.situacao &&
        padraoCaptura == other.padraoCaptura &&
        modelo == other.modelo &&
        solicitadoEm == other.solicitadoEm &&
        concluidoEm == other.concluidoEm &&
        erro == other.erro &&
        contagem == other.contagem &&
        bens == other.bens &&
        itensIncertos == other.itensIncertos &&
        observacoes == other.observacoes &&
        inconsistencias == other.inconsistencias;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, situacao.hashCode);
    _$hash = $jc(_$hash, padraoCaptura.hashCode);
    _$hash = $jc(_$hash, modelo.hashCode);
    _$hash = $jc(_$hash, solicitadoEm.hashCode);
    _$hash = $jc(_$hash, concluidoEm.hashCode);
    _$hash = $jc(_$hash, erro.hashCode);
    _$hash = $jc(_$hash, contagem.hashCode);
    _$hash = $jc(_$hash, bens.hashCode);
    _$hash = $jc(_$hash, itensIncertos.hashCode);
    _$hash = $jc(_$hash, observacoes.hashCode);
    _$hash = $jc(_$hash, inconsistencias.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AnaliseSaida')
          ..add('id', id)
          ..add('situacao', situacao)
          ..add('padraoCaptura', padraoCaptura)
          ..add('modelo', modelo)
          ..add('solicitadoEm', solicitadoEm)
          ..add('concluidoEm', concluidoEm)
          ..add('erro', erro)
          ..add('contagem', contagem)
          ..add('bens', bens)
          ..add('itensIncertos', itensIncertos)
          ..add('observacoes', observacoes)
          ..add('inconsistencias', inconsistencias))
        .toString();
  }
}

class AnaliseSaidaBuilder
    implements Builder<AnaliseSaida, AnaliseSaidaBuilder> {
  _$AnaliseSaida? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  AnaliseSaidaSituacaoEnum? _situacao;
  AnaliseSaidaSituacaoEnum? get situacao => _$this._situacao;
  set situacao(AnaliseSaidaSituacaoEnum? situacao) =>
      _$this._situacao = situacao;

  String? _padraoCaptura;
  String? get padraoCaptura => _$this._padraoCaptura;
  set padraoCaptura(String? padraoCaptura) =>
      _$this._padraoCaptura = padraoCaptura;

  String? _modelo;
  String? get modelo => _$this._modelo;
  set modelo(String? modelo) => _$this._modelo = modelo;

  DateTime? _solicitadoEm;
  DateTime? get solicitadoEm => _$this._solicitadoEm;
  set solicitadoEm(DateTime? solicitadoEm) =>
      _$this._solicitadoEm = solicitadoEm;

  DateTime? _concluidoEm;
  DateTime? get concluidoEm => _$this._concluidoEm;
  set concluidoEm(DateTime? concluidoEm) => _$this._concluidoEm = concluidoEm;

  String? _erro;
  String? get erro => _$this._erro;
  set erro(String? erro) => _$this._erro = erro;

  MapBuilder<String, int>? _contagem;
  MapBuilder<String, int> get contagem =>
      _$this._contagem ??= MapBuilder<String, int>();
  set contagem(MapBuilder<String, int>? contagem) =>
      _$this._contagem = contagem;

  ListBuilder<BemSugerido>? _bens;
  ListBuilder<BemSugerido> get bens =>
      _$this._bens ??= ListBuilder<BemSugerido>();
  set bens(ListBuilder<BemSugerido>? bens) => _$this._bens = bens;

  ListBuilder<ItemIncerto>? _itensIncertos;
  ListBuilder<ItemIncerto> get itensIncertos =>
      _$this._itensIncertos ??= ListBuilder<ItemIncerto>();
  set itensIncertos(ListBuilder<ItemIncerto>? itensIncertos) =>
      _$this._itensIncertos = itensIncertos;

  String? _observacoes;
  String? get observacoes => _$this._observacoes;
  set observacoes(String? observacoes) => _$this._observacoes = observacoes;

  ListBuilder<String>? _inconsistencias;
  ListBuilder<String> get inconsistencias =>
      _$this._inconsistencias ??= ListBuilder<String>();
  set inconsistencias(ListBuilder<String>? inconsistencias) =>
      _$this._inconsistencias = inconsistencias;

  AnaliseSaidaBuilder() {
    AnaliseSaida._defaults(this);
  }

  AnaliseSaidaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _situacao = $v.situacao;
      _padraoCaptura = $v.padraoCaptura;
      _modelo = $v.modelo;
      _solicitadoEm = $v.solicitadoEm;
      _concluidoEm = $v.concluidoEm;
      _erro = $v.erro;
      _contagem = $v.contagem?.toBuilder();
      _bens = $v.bens?.toBuilder();
      _itensIncertos = $v.itensIncertos?.toBuilder();
      _observacoes = $v.observacoes;
      _inconsistencias = $v.inconsistencias?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AnaliseSaida other) {
    _$v = other as _$AnaliseSaida;
  }

  @override
  void update(void Function(AnaliseSaidaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AnaliseSaida build() => _build();

  _$AnaliseSaida _build() {
    _$AnaliseSaida _$result;
    try {
      _$result =
          _$v ??
          _$AnaliseSaida._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'AnaliseSaida',
              'id',
            ),
            situacao: BuiltValueNullFieldError.checkNotNull(
              situacao,
              r'AnaliseSaida',
              'situacao',
            ),
            padraoCaptura: BuiltValueNullFieldError.checkNotNull(
              padraoCaptura,
              r'AnaliseSaida',
              'padraoCaptura',
            ),
            modelo: BuiltValueNullFieldError.checkNotNull(
              modelo,
              r'AnaliseSaida',
              'modelo',
            ),
            solicitadoEm: BuiltValueNullFieldError.checkNotNull(
              solicitadoEm,
              r'AnaliseSaida',
              'solicitadoEm',
            ),
            concluidoEm: concluidoEm,
            erro: erro,
            contagem: _contagem?.build(),
            bens: _bens?.build(),
            itensIncertos: _itensIncertos?.build(),
            observacoes: observacoes,
            inconsistencias: _inconsistencias?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'contagem';
        _contagem?.build();
        _$failedField = 'bens';
        _bens?.build();
        _$failedField = 'itensIncertos';
        _itensIncertos?.build();

        _$failedField = 'inconsistencias';
        _inconsistencias?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AnaliseSaida',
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
