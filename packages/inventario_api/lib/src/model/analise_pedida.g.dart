// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analise_pedida.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AnalisePedidaSituacaoEnum _$analisePedidaSituacaoEnum_pendente =
    const AnalisePedidaSituacaoEnum._('pendente');

AnalisePedidaSituacaoEnum _$analisePedidaSituacaoEnumValueOf(String name) {
  switch (name) {
    case 'pendente':
      return _$analisePedidaSituacaoEnum_pendente;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AnalisePedidaSituacaoEnum> _$analisePedidaSituacaoEnumValues =
    BuiltSet<AnalisePedidaSituacaoEnum>(const <AnalisePedidaSituacaoEnum>[
      _$analisePedidaSituacaoEnum_pendente,
    ]);

Serializer<AnalisePedidaSituacaoEnum> _$analisePedidaSituacaoEnumSerializer =
    _$AnalisePedidaSituacaoEnumSerializer();

class _$AnalisePedidaSituacaoEnumSerializer
    implements PrimitiveSerializer<AnalisePedidaSituacaoEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'pendente': 'pendente',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'pendente': 'pendente',
  };

  @override
  final Iterable<Type> types = const <Type>[AnalisePedidaSituacaoEnum];
  @override
  final String wireName = 'AnalisePedidaSituacaoEnum';

  @override
  Object serialize(
    Serializers serializers,
    AnalisePedidaSituacaoEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  AnalisePedidaSituacaoEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => AnalisePedidaSituacaoEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$AnalisePedida extends AnalisePedida {
  @override
  final String id;
  @override
  final AnalisePedidaSituacaoEnum situacao;
  @override
  final String modelo;

  factory _$AnalisePedida([void Function(AnalisePedidaBuilder)? updates]) =>
      (AnalisePedidaBuilder()..update(updates))._build();

  _$AnalisePedida._({
    required this.id,
    required this.situacao,
    required this.modelo,
  }) : super._();
  @override
  AnalisePedida rebuild(void Function(AnalisePedidaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AnalisePedidaBuilder toBuilder() => AnalisePedidaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AnalisePedida &&
        id == other.id &&
        situacao == other.situacao &&
        modelo == other.modelo;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, situacao.hashCode);
    _$hash = $jc(_$hash, modelo.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AnalisePedida')
          ..add('id', id)
          ..add('situacao', situacao)
          ..add('modelo', modelo))
        .toString();
  }
}

class AnalisePedidaBuilder
    implements Builder<AnalisePedida, AnalisePedidaBuilder> {
  _$AnalisePedida? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  AnalisePedidaSituacaoEnum? _situacao;
  AnalisePedidaSituacaoEnum? get situacao => _$this._situacao;
  set situacao(AnalisePedidaSituacaoEnum? situacao) =>
      _$this._situacao = situacao;

  String? _modelo;
  String? get modelo => _$this._modelo;
  set modelo(String? modelo) => _$this._modelo = modelo;

  AnalisePedidaBuilder() {
    AnalisePedida._defaults(this);
  }

  AnalisePedidaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _situacao = $v.situacao;
      _modelo = $v.modelo;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AnalisePedida other) {
    _$v = other as _$AnalisePedida;
  }

  @override
  void update(void Function(AnalisePedidaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AnalisePedida build() => _build();

  _$AnalisePedida _build() {
    final _$result =
        _$v ??
        _$AnalisePedida._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'AnalisePedida', 'id'),
          situacao: BuiltValueNullFieldError.checkNotNull(
            situacao,
            r'AnalisePedida',
            'situacao',
          ),
          modelo: BuiltValueNullFieldError.checkNotNull(
            modelo,
            r'AnalisePedida',
            'modelo',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
