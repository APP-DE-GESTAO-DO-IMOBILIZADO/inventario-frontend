// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bem_sugerido.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BemSugeridoConfiancaEnum _$bemSugeridoConfiancaEnum_alta =
    const BemSugeridoConfiancaEnum._('alta');
const BemSugeridoConfiancaEnum _$bemSugeridoConfiancaEnum_media =
    const BemSugeridoConfiancaEnum._('media');
const BemSugeridoConfiancaEnum _$bemSugeridoConfiancaEnum_baixa =
    const BemSugeridoConfiancaEnum._('baixa');

BemSugeridoConfiancaEnum _$bemSugeridoConfiancaEnumValueOf(String name) {
  switch (name) {
    case 'alta':
      return _$bemSugeridoConfiancaEnum_alta;
    case 'media':
      return _$bemSugeridoConfiancaEnum_media;
    case 'baixa':
      return _$bemSugeridoConfiancaEnum_baixa;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BemSugeridoConfiancaEnum> _$bemSugeridoConfiancaEnumValues =
    BuiltSet<BemSugeridoConfiancaEnum>(const <BemSugeridoConfiancaEnum>[
      _$bemSugeridoConfiancaEnum_alta,
      _$bemSugeridoConfiancaEnum_media,
      _$bemSugeridoConfiancaEnum_baixa,
    ]);

Serializer<BemSugeridoConfiancaEnum> _$bemSugeridoConfiancaEnumSerializer =
    _$BemSugeridoConfiancaEnumSerializer();

class _$BemSugeridoConfiancaEnumSerializer
    implements PrimitiveSerializer<BemSugeridoConfiancaEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'alta': 'alta',
    'media': 'media',
    'baixa': 'baixa',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'alta': 'alta',
    'media': 'media',
    'baixa': 'baixa',
  };

  @override
  final Iterable<Type> types = const <Type>[BemSugeridoConfiancaEnum];
  @override
  final String wireName = 'BemSugeridoConfiancaEnum';

  @override
  Object serialize(
    Serializers serializers,
    BemSugeridoConfiancaEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  BemSugeridoConfiancaEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => BemSugeridoConfiancaEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$BemSugerido extends BemSugerido {
  @override
  final String categoria;
  @override
  final int quantidade;
  @override
  final BemSugeridoConfiancaEnum confianca;
  @override
  final JsonObject? porSetor;
  @override
  final String? descricao;

  factory _$BemSugerido([void Function(BemSugeridoBuilder)? updates]) =>
      (BemSugeridoBuilder()..update(updates))._build();

  _$BemSugerido._({
    required this.categoria,
    required this.quantidade,
    required this.confianca,
    this.porSetor,
    this.descricao,
  }) : super._();
  @override
  BemSugerido rebuild(void Function(BemSugeridoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BemSugeridoBuilder toBuilder() => BemSugeridoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BemSugerido &&
        categoria == other.categoria &&
        quantidade == other.quantidade &&
        confianca == other.confianca &&
        porSetor == other.porSetor &&
        descricao == other.descricao;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, categoria.hashCode);
    _$hash = $jc(_$hash, quantidade.hashCode);
    _$hash = $jc(_$hash, confianca.hashCode);
    _$hash = $jc(_$hash, porSetor.hashCode);
    _$hash = $jc(_$hash, descricao.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BemSugerido')
          ..add('categoria', categoria)
          ..add('quantidade', quantidade)
          ..add('confianca', confianca)
          ..add('porSetor', porSetor)
          ..add('descricao', descricao))
        .toString();
  }
}

class BemSugeridoBuilder implements Builder<BemSugerido, BemSugeridoBuilder> {
  _$BemSugerido? _$v;

  String? _categoria;
  String? get categoria => _$this._categoria;
  set categoria(String? categoria) => _$this._categoria = categoria;

  int? _quantidade;
  int? get quantidade => _$this._quantidade;
  set quantidade(int? quantidade) => _$this._quantidade = quantidade;

  BemSugeridoConfiancaEnum? _confianca;
  BemSugeridoConfiancaEnum? get confianca => _$this._confianca;
  set confianca(BemSugeridoConfiancaEnum? confianca) =>
      _$this._confianca = confianca;

  JsonObject? _porSetor;
  JsonObject? get porSetor => _$this._porSetor;
  set porSetor(JsonObject? porSetor) => _$this._porSetor = porSetor;

  String? _descricao;
  String? get descricao => _$this._descricao;
  set descricao(String? descricao) => _$this._descricao = descricao;

  BemSugeridoBuilder() {
    BemSugerido._defaults(this);
  }

  BemSugeridoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _categoria = $v.categoria;
      _quantidade = $v.quantidade;
      _confianca = $v.confianca;
      _porSetor = $v.porSetor;
      _descricao = $v.descricao;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BemSugerido other) {
    _$v = other as _$BemSugerido;
  }

  @override
  void update(void Function(BemSugeridoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BemSugerido build() => _build();

  _$BemSugerido _build() {
    final _$result =
        _$v ??
        _$BemSugerido._(
          categoria: BuiltValueNullFieldError.checkNotNull(
            categoria,
            r'BemSugerido',
            'categoria',
          ),
          quantidade: BuiltValueNullFieldError.checkNotNull(
            quantidade,
            r'BemSugerido',
            'quantidade',
          ),
          confianca: BuiltValueNullFieldError.checkNotNull(
            confianca,
            r'BemSugerido',
            'confianca',
          ),
          porSetor: porSetor,
          descricao: descricao,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
