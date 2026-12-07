// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sala_saida.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SalaSaidaUsoEnum _$salaSaidaUsoEnum_diario = const SalaSaidaUsoEnum._(
  'diario',
);
const SalaSaidaUsoEnum _$salaSaidaUsoEnum_eventual = const SalaSaidaUsoEnum._(
  'eventual',
);

SalaSaidaUsoEnum _$salaSaidaUsoEnumValueOf(String name) {
  switch (name) {
    case 'diario':
      return _$salaSaidaUsoEnum_diario;
    case 'eventual':
      return _$salaSaidaUsoEnum_eventual;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SalaSaidaUsoEnum> _$salaSaidaUsoEnumValues =
    BuiltSet<SalaSaidaUsoEnum>(const <SalaSaidaUsoEnum>[
      _$salaSaidaUsoEnum_diario,
      _$salaSaidaUsoEnum_eventual,
    ]);

Serializer<SalaSaidaUsoEnum> _$salaSaidaUsoEnumSerializer =
    _$SalaSaidaUsoEnumSerializer();

class _$SalaSaidaUsoEnumSerializer
    implements PrimitiveSerializer<SalaSaidaUsoEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'diario': 'diario',
    'eventual': 'eventual',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'diario': 'diario',
    'eventual': 'eventual',
  };

  @override
  final Iterable<Type> types = const <Type>[SalaSaidaUsoEnum];
  @override
  final String wireName = 'SalaSaidaUsoEnum';

  @override
  Object serialize(
    Serializers serializers,
    SalaSaidaUsoEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SalaSaidaUsoEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SalaSaidaUsoEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SalaSaida extends SalaSaida {
  @override
  final String id;
  @override
  final String empresaId;
  @override
  final String unidadeId;
  @override
  final String codigo;
  @override
  final String nome;
  @override
  final SalaSaidaUsoEnum uso;
  @override
  final bool ativo;

  factory _$SalaSaida([void Function(SalaSaidaBuilder)? updates]) =>
      (SalaSaidaBuilder()..update(updates))._build();

  _$SalaSaida._({
    required this.id,
    required this.empresaId,
    required this.unidadeId,
    required this.codigo,
    required this.nome,
    required this.uso,
    required this.ativo,
  }) : super._();
  @override
  SalaSaida rebuild(void Function(SalaSaidaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SalaSaidaBuilder toBuilder() => SalaSaidaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SalaSaida &&
        id == other.id &&
        empresaId == other.empresaId &&
        unidadeId == other.unidadeId &&
        codigo == other.codigo &&
        nome == other.nome &&
        uso == other.uso &&
        ativo == other.ativo;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, empresaId.hashCode);
    _$hash = $jc(_$hash, unidadeId.hashCode);
    _$hash = $jc(_$hash, codigo.hashCode);
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jc(_$hash, uso.hashCode);
    _$hash = $jc(_$hash, ativo.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SalaSaida')
          ..add('id', id)
          ..add('empresaId', empresaId)
          ..add('unidadeId', unidadeId)
          ..add('codigo', codigo)
          ..add('nome', nome)
          ..add('uso', uso)
          ..add('ativo', ativo))
        .toString();
  }
}

class SalaSaidaBuilder implements Builder<SalaSaida, SalaSaidaBuilder> {
  _$SalaSaida? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _empresaId;
  String? get empresaId => _$this._empresaId;
  set empresaId(String? empresaId) => _$this._empresaId = empresaId;

  String? _unidadeId;
  String? get unidadeId => _$this._unidadeId;
  set unidadeId(String? unidadeId) => _$this._unidadeId = unidadeId;

  String? _codigo;
  String? get codigo => _$this._codigo;
  set codigo(String? codigo) => _$this._codigo = codigo;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  SalaSaidaUsoEnum? _uso;
  SalaSaidaUsoEnum? get uso => _$this._uso;
  set uso(SalaSaidaUsoEnum? uso) => _$this._uso = uso;

  bool? _ativo;
  bool? get ativo => _$this._ativo;
  set ativo(bool? ativo) => _$this._ativo = ativo;

  SalaSaidaBuilder() {
    SalaSaida._defaults(this);
  }

  SalaSaidaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _empresaId = $v.empresaId;
      _unidadeId = $v.unidadeId;
      _codigo = $v.codigo;
      _nome = $v.nome;
      _uso = $v.uso;
      _ativo = $v.ativo;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SalaSaida other) {
    _$v = other as _$SalaSaida;
  }

  @override
  void update(void Function(SalaSaidaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SalaSaida build() => _build();

  _$SalaSaida _build() {
    final _$result =
        _$v ??
        _$SalaSaida._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'SalaSaida', 'id'),
          empresaId: BuiltValueNullFieldError.checkNotNull(
            empresaId,
            r'SalaSaida',
            'empresaId',
          ),
          unidadeId: BuiltValueNullFieldError.checkNotNull(
            unidadeId,
            r'SalaSaida',
            'unidadeId',
          ),
          codigo: BuiltValueNullFieldError.checkNotNull(
            codigo,
            r'SalaSaida',
            'codigo',
          ),
          nome: BuiltValueNullFieldError.checkNotNull(
            nome,
            r'SalaSaida',
            'nome',
          ),
          uso: BuiltValueNullFieldError.checkNotNull(uso, r'SalaSaida', 'uso'),
          ativo: BuiltValueNullFieldError.checkNotNull(
            ativo,
            r'SalaSaida',
            'ativo',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
