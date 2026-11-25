// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contagem_vigente.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ContagemVigenteOrigemEnum _$contagemVigenteOrigemEnum_manual =
    const ContagemVigenteOrigemEnum._('manual');
const ContagemVigenteOrigemEnum _$contagemVigenteOrigemEnum_ia =
    const ContagemVigenteOrigemEnum._('ia');

ContagemVigenteOrigemEnum _$contagemVigenteOrigemEnumValueOf(String name) {
  switch (name) {
    case 'manual':
      return _$contagemVigenteOrigemEnum_manual;
    case 'ia':
      return _$contagemVigenteOrigemEnum_ia;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ContagemVigenteOrigemEnum> _$contagemVigenteOrigemEnumValues =
    BuiltSet<ContagemVigenteOrigemEnum>(const <ContagemVigenteOrigemEnum>[
      _$contagemVigenteOrigemEnum_manual,
      _$contagemVigenteOrigemEnum_ia,
    ]);

Serializer<ContagemVigenteOrigemEnum> _$contagemVigenteOrigemEnumSerializer =
    _$ContagemVigenteOrigemEnumSerializer();

class _$ContagemVigenteOrigemEnumSerializer
    implements PrimitiveSerializer<ContagemVigenteOrigemEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'manual': 'manual',
    'ia': 'ia',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'manual': 'manual',
    'ia': 'ia',
  };

  @override
  final Iterable<Type> types = const <Type>[ContagemVigenteOrigemEnum];
  @override
  final String wireName = 'ContagemVigenteOrigemEnum';

  @override
  Object serialize(
    Serializers serializers,
    ContagemVigenteOrigemEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ContagemVigenteOrigemEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ContagemVigenteOrigemEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ContagemVigente extends ContagemVigente {
  @override
  final int versao;
  @override
  final ContagemVigenteOrigemEnum origem;
  @override
  final BuiltMap<String, int> sugestaoIa;
  @override
  final BuiltMap<String, int> contagem;
  @override
  final BuiltList<String> confirmadas;
  @override
  final BuiltList<AjusteHistorico> historico;

  factory _$ContagemVigente([void Function(ContagemVigenteBuilder)? updates]) =>
      (ContagemVigenteBuilder()..update(updates))._build();

  _$ContagemVigente._({
    required this.versao,
    required this.origem,
    required this.sugestaoIa,
    required this.contagem,
    required this.confirmadas,
    required this.historico,
  }) : super._();
  @override
  ContagemVigente rebuild(void Function(ContagemVigenteBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ContagemVigenteBuilder toBuilder() => ContagemVigenteBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ContagemVigente &&
        versao == other.versao &&
        origem == other.origem &&
        sugestaoIa == other.sugestaoIa &&
        contagem == other.contagem &&
        confirmadas == other.confirmadas &&
        historico == other.historico;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, versao.hashCode);
    _$hash = $jc(_$hash, origem.hashCode);
    _$hash = $jc(_$hash, sugestaoIa.hashCode);
    _$hash = $jc(_$hash, contagem.hashCode);
    _$hash = $jc(_$hash, confirmadas.hashCode);
    _$hash = $jc(_$hash, historico.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ContagemVigente')
          ..add('versao', versao)
          ..add('origem', origem)
          ..add('sugestaoIa', sugestaoIa)
          ..add('contagem', contagem)
          ..add('confirmadas', confirmadas)
          ..add('historico', historico))
        .toString();
  }
}

class ContagemVigenteBuilder
    implements Builder<ContagemVigente, ContagemVigenteBuilder> {
  _$ContagemVigente? _$v;

  int? _versao;
  int? get versao => _$this._versao;
  set versao(int? versao) => _$this._versao = versao;

  ContagemVigenteOrigemEnum? _origem;
  ContagemVigenteOrigemEnum? get origem => _$this._origem;
  set origem(ContagemVigenteOrigemEnum? origem) => _$this._origem = origem;

  MapBuilder<String, int>? _sugestaoIa;
  MapBuilder<String, int> get sugestaoIa =>
      _$this._sugestaoIa ??= MapBuilder<String, int>();
  set sugestaoIa(MapBuilder<String, int>? sugestaoIa) =>
      _$this._sugestaoIa = sugestaoIa;

  MapBuilder<String, int>? _contagem;
  MapBuilder<String, int> get contagem =>
      _$this._contagem ??= MapBuilder<String, int>();
  set contagem(MapBuilder<String, int>? contagem) =>
      _$this._contagem = contagem;

  ListBuilder<String>? _confirmadas;
  ListBuilder<String> get confirmadas =>
      _$this._confirmadas ??= ListBuilder<String>();
  set confirmadas(ListBuilder<String>? confirmadas) =>
      _$this._confirmadas = confirmadas;

  ListBuilder<AjusteHistorico>? _historico;
  ListBuilder<AjusteHistorico> get historico =>
      _$this._historico ??= ListBuilder<AjusteHistorico>();
  set historico(ListBuilder<AjusteHistorico>? historico) =>
      _$this._historico = historico;

  ContagemVigenteBuilder() {
    ContagemVigente._defaults(this);
  }

  ContagemVigenteBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _versao = $v.versao;
      _origem = $v.origem;
      _sugestaoIa = $v.sugestaoIa.toBuilder();
      _contagem = $v.contagem.toBuilder();
      _confirmadas = $v.confirmadas.toBuilder();
      _historico = $v.historico.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ContagemVigente other) {
    _$v = other as _$ContagemVigente;
  }

  @override
  void update(void Function(ContagemVigenteBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ContagemVigente build() => _build();

  _$ContagemVigente _build() {
    _$ContagemVigente _$result;
    try {
      _$result =
          _$v ??
          _$ContagemVigente._(
            versao: BuiltValueNullFieldError.checkNotNull(
              versao,
              r'ContagemVigente',
              'versao',
            ),
            origem: BuiltValueNullFieldError.checkNotNull(
              origem,
              r'ContagemVigente',
              'origem',
            ),
            sugestaoIa: sugestaoIa.build(),
            contagem: contagem.build(),
            confirmadas: confirmadas.build(),
            historico: historico.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'sugestaoIa';
        sugestaoIa.build();
        _$failedField = 'contagem';
        contagem.build();
        _$failedField = 'confirmadas';
        confirmadas.build();
        _$failedField = 'historico';
        historico.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ContagemVigente',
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
