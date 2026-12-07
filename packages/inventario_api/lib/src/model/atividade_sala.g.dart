// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'atividade_sala.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AtividadeSalaUsoEnum _$atividadeSalaUsoEnum_diario =
    const AtividadeSalaUsoEnum._('diario');
const AtividadeSalaUsoEnum _$atividadeSalaUsoEnum_eventual =
    const AtividadeSalaUsoEnum._('eventual');

AtividadeSalaUsoEnum _$atividadeSalaUsoEnumValueOf(String name) {
  switch (name) {
    case 'diario':
      return _$atividadeSalaUsoEnum_diario;
    case 'eventual':
      return _$atividadeSalaUsoEnum_eventual;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AtividadeSalaUsoEnum> _$atividadeSalaUsoEnumValues =
    BuiltSet<AtividadeSalaUsoEnum>(const <AtividadeSalaUsoEnum>[
      _$atividadeSalaUsoEnum_diario,
      _$atividadeSalaUsoEnum_eventual,
    ]);

Serializer<AtividadeSalaUsoEnum> _$atividadeSalaUsoEnumSerializer =
    _$AtividadeSalaUsoEnumSerializer();

class _$AtividadeSalaUsoEnumSerializer
    implements PrimitiveSerializer<AtividadeSalaUsoEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'diario': 'diario',
    'eventual': 'eventual',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'diario': 'diario',
    'eventual': 'eventual',
  };

  @override
  final Iterable<Type> types = const <Type>[AtividadeSalaUsoEnum];
  @override
  final String wireName = 'AtividadeSalaUsoEnum';

  @override
  Object serialize(
    Serializers serializers,
    AtividadeSalaUsoEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  AtividadeSalaUsoEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => AtividadeSalaUsoEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$AtividadeSala extends AtividadeSala {
  @override
  final AtividadeSalaUsoEnum uso;
  @override
  final Date inicio;
  @override
  final BuiltList<AtividadeDia> dias;

  factory _$AtividadeSala([void Function(AtividadeSalaBuilder)? updates]) =>
      (AtividadeSalaBuilder()..update(updates))._build();

  _$AtividadeSala._({
    required this.uso,
    required this.inicio,
    required this.dias,
  }) : super._();
  @override
  AtividadeSala rebuild(void Function(AtividadeSalaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AtividadeSalaBuilder toBuilder() => AtividadeSalaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AtividadeSala &&
        uso == other.uso &&
        inicio == other.inicio &&
        dias == other.dias;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, uso.hashCode);
    _$hash = $jc(_$hash, inicio.hashCode);
    _$hash = $jc(_$hash, dias.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AtividadeSala')
          ..add('uso', uso)
          ..add('inicio', inicio)
          ..add('dias', dias))
        .toString();
  }
}

class AtividadeSalaBuilder
    implements Builder<AtividadeSala, AtividadeSalaBuilder> {
  _$AtividadeSala? _$v;

  AtividadeSalaUsoEnum? _uso;
  AtividadeSalaUsoEnum? get uso => _$this._uso;
  set uso(AtividadeSalaUsoEnum? uso) => _$this._uso = uso;

  Date? _inicio;
  Date? get inicio => _$this._inicio;
  set inicio(Date? inicio) => _$this._inicio = inicio;

  ListBuilder<AtividadeDia>? _dias;
  ListBuilder<AtividadeDia> get dias =>
      _$this._dias ??= ListBuilder<AtividadeDia>();
  set dias(ListBuilder<AtividadeDia>? dias) => _$this._dias = dias;

  AtividadeSalaBuilder() {
    AtividadeSala._defaults(this);
  }

  AtividadeSalaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _uso = $v.uso;
      _inicio = $v.inicio;
      _dias = $v.dias.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AtividadeSala other) {
    _$v = other as _$AtividadeSala;
  }

  @override
  void update(void Function(AtividadeSalaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AtividadeSala build() => _build();

  _$AtividadeSala _build() {
    _$AtividadeSala _$result;
    try {
      _$result =
          _$v ??
          _$AtividadeSala._(
            uso: BuiltValueNullFieldError.checkNotNull(
              uso,
              r'AtividadeSala',
              'uso',
            ),
            inicio: BuiltValueNullFieldError.checkNotNull(
              inicio,
              r'AtividadeSala',
              'inicio',
            ),
            dias: dias.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'dias';
        dias.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AtividadeSala',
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
