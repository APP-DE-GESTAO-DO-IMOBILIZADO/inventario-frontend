// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sala_alteracao.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SalaAlteracaoUsoEnum _$salaAlteracaoUsoEnum_diario =
    const SalaAlteracaoUsoEnum._('diario');
const SalaAlteracaoUsoEnum _$salaAlteracaoUsoEnum_eventual =
    const SalaAlteracaoUsoEnum._('eventual');

SalaAlteracaoUsoEnum _$salaAlteracaoUsoEnumValueOf(String name) {
  switch (name) {
    case 'diario':
      return _$salaAlteracaoUsoEnum_diario;
    case 'eventual':
      return _$salaAlteracaoUsoEnum_eventual;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SalaAlteracaoUsoEnum> _$salaAlteracaoUsoEnumValues =
    BuiltSet<SalaAlteracaoUsoEnum>(const <SalaAlteracaoUsoEnum>[
      _$salaAlteracaoUsoEnum_diario,
      _$salaAlteracaoUsoEnum_eventual,
    ]);

Serializer<SalaAlteracaoUsoEnum> _$salaAlteracaoUsoEnumSerializer =
    _$SalaAlteracaoUsoEnumSerializer();

class _$SalaAlteracaoUsoEnumSerializer
    implements PrimitiveSerializer<SalaAlteracaoUsoEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'diario': 'diario',
    'eventual': 'eventual',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'diario': 'diario',
    'eventual': 'eventual',
  };

  @override
  final Iterable<Type> types = const <Type>[SalaAlteracaoUsoEnum];
  @override
  final String wireName = 'SalaAlteracaoUsoEnum';

  @override
  Object serialize(
    Serializers serializers,
    SalaAlteracaoUsoEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SalaAlteracaoUsoEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SalaAlteracaoUsoEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SalaAlteracao extends SalaAlteracao {
  @override
  final String? nome;
  @override
  final SalaAlteracaoUsoEnum? uso;
  @override
  final bool? ativo;

  factory _$SalaAlteracao([void Function(SalaAlteracaoBuilder)? updates]) =>
      (SalaAlteracaoBuilder()..update(updates))._build();

  _$SalaAlteracao._({this.nome, this.uso, this.ativo}) : super._();
  @override
  SalaAlteracao rebuild(void Function(SalaAlteracaoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SalaAlteracaoBuilder toBuilder() => SalaAlteracaoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SalaAlteracao &&
        nome == other.nome &&
        uso == other.uso &&
        ativo == other.ativo;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jc(_$hash, uso.hashCode);
    _$hash = $jc(_$hash, ativo.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SalaAlteracao')
          ..add('nome', nome)
          ..add('uso', uso)
          ..add('ativo', ativo))
        .toString();
  }
}

class SalaAlteracaoBuilder
    implements Builder<SalaAlteracao, SalaAlteracaoBuilder> {
  _$SalaAlteracao? _$v;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  SalaAlteracaoUsoEnum? _uso;
  SalaAlteracaoUsoEnum? get uso => _$this._uso;
  set uso(SalaAlteracaoUsoEnum? uso) => _$this._uso = uso;

  bool? _ativo;
  bool? get ativo => _$this._ativo;
  set ativo(bool? ativo) => _$this._ativo = ativo;

  SalaAlteracaoBuilder() {
    SalaAlteracao._defaults(this);
  }

  SalaAlteracaoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _nome = $v.nome;
      _uso = $v.uso;
      _ativo = $v.ativo;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SalaAlteracao other) {
    _$v = other as _$SalaAlteracao;
  }

  @override
  void update(void Function(SalaAlteracaoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SalaAlteracao build() => _build();

  _$SalaAlteracao _build() {
    final _$result =
        _$v ?? _$SalaAlteracao._(nome: nome, uso: uso, ativo: ativo);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
