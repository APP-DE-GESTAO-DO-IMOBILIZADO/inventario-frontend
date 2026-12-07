// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sala_nova.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SalaNovaUsoEnum _$salaNovaUsoEnum_diario = const SalaNovaUsoEnum._(
  'diario',
);
const SalaNovaUsoEnum _$salaNovaUsoEnum_eventual = const SalaNovaUsoEnum._(
  'eventual',
);

SalaNovaUsoEnum _$salaNovaUsoEnumValueOf(String name) {
  switch (name) {
    case 'diario':
      return _$salaNovaUsoEnum_diario;
    case 'eventual':
      return _$salaNovaUsoEnum_eventual;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SalaNovaUsoEnum> _$salaNovaUsoEnumValues =
    BuiltSet<SalaNovaUsoEnum>(const <SalaNovaUsoEnum>[
      _$salaNovaUsoEnum_diario,
      _$salaNovaUsoEnum_eventual,
    ]);

Serializer<SalaNovaUsoEnum> _$salaNovaUsoEnumSerializer =
    _$SalaNovaUsoEnumSerializer();

class _$SalaNovaUsoEnumSerializer
    implements PrimitiveSerializer<SalaNovaUsoEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'diario': 'diario',
    'eventual': 'eventual',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'diario': 'diario',
    'eventual': 'eventual',
  };

  @override
  final Iterable<Type> types = const <Type>[SalaNovaUsoEnum];
  @override
  final String wireName = 'SalaNovaUsoEnum';

  @override
  Object serialize(
    Serializers serializers,
    SalaNovaUsoEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SalaNovaUsoEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SalaNovaUsoEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SalaNova extends SalaNova {
  @override
  final String unidadeId;
  @override
  final String codigo;
  @override
  final String nome;
  @override
  final SalaNovaUsoEnum? uso;

  factory _$SalaNova([void Function(SalaNovaBuilder)? updates]) =>
      (SalaNovaBuilder()..update(updates))._build();

  _$SalaNova._({
    required this.unidadeId,
    required this.codigo,
    required this.nome,
    this.uso,
  }) : super._();
  @override
  SalaNova rebuild(void Function(SalaNovaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SalaNovaBuilder toBuilder() => SalaNovaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SalaNova &&
        unidadeId == other.unidadeId &&
        codigo == other.codigo &&
        nome == other.nome &&
        uso == other.uso;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, unidadeId.hashCode);
    _$hash = $jc(_$hash, codigo.hashCode);
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jc(_$hash, uso.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SalaNova')
          ..add('unidadeId', unidadeId)
          ..add('codigo', codigo)
          ..add('nome', nome)
          ..add('uso', uso))
        .toString();
  }
}

class SalaNovaBuilder implements Builder<SalaNova, SalaNovaBuilder> {
  _$SalaNova? _$v;

  String? _unidadeId;
  String? get unidadeId => _$this._unidadeId;
  set unidadeId(String? unidadeId) => _$this._unidadeId = unidadeId;

  String? _codigo;
  String? get codigo => _$this._codigo;
  set codigo(String? codigo) => _$this._codigo = codigo;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  SalaNovaUsoEnum? _uso;
  SalaNovaUsoEnum? get uso => _$this._uso;
  set uso(SalaNovaUsoEnum? uso) => _$this._uso = uso;

  SalaNovaBuilder() {
    SalaNova._defaults(this);
  }

  SalaNovaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _unidadeId = $v.unidadeId;
      _codigo = $v.codigo;
      _nome = $v.nome;
      _uso = $v.uso;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SalaNova other) {
    _$v = other as _$SalaNova;
  }

  @override
  void update(void Function(SalaNovaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SalaNova build() => _build();

  _$SalaNova _build() {
    final _$result =
        _$v ??
        _$SalaNova._(
          unidadeId: BuiltValueNullFieldError.checkNotNull(
            unidadeId,
            r'SalaNova',
            'unidadeId',
          ),
          codigo: BuiltValueNullFieldError.checkNotNull(
            codigo,
            r'SalaNova',
            'codigo',
          ),
          nome: BuiltValueNullFieldError.checkNotNull(
            nome,
            r'SalaNova',
            'nome',
          ),
          uso: uso,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
