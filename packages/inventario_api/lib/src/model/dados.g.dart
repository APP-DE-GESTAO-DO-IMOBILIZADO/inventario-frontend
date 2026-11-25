// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dados.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const DadosConfirmadasEnum _$dadosConfirmadasEnum_cadeira =
    const DadosConfirmadasEnum._('cadeira');
const DadosConfirmadasEnum _$dadosConfirmadasEnum_mesa =
    const DadosConfirmadasEnum._('mesa');
const DadosConfirmadasEnum _$dadosConfirmadasEnum_armario =
    const DadosConfirmadasEnum._('armario');
const DadosConfirmadasEnum _$dadosConfirmadasEnum_arquivo =
    const DadosConfirmadasEnum._('arquivo');
const DadosConfirmadasEnum _$dadosConfirmadasEnum_gaveteiro =
    const DadosConfirmadasEnum._('gaveteiro');
const DadosConfirmadasEnum _$dadosConfirmadasEnum_estante =
    const DadosConfirmadasEnum._('estante');
const DadosConfirmadasEnum _$dadosConfirmadasEnum_cpu =
    const DadosConfirmadasEnum._('cpu');
const DadosConfirmadasEnum _$dadosConfirmadasEnum_monitor =
    const DadosConfirmadasEnum._('monitor');
const DadosConfirmadasEnum _$dadosConfirmadasEnum_notebook =
    const DadosConfirmadasEnum._('notebook');
const DadosConfirmadasEnum _$dadosConfirmadasEnum_impressora =
    const DadosConfirmadasEnum._('impressora');
const DadosConfirmadasEnum _$dadosConfirmadasEnum_arCondicionado =
    const DadosConfirmadasEnum._('arCondicionado');
const DadosConfirmadasEnum _$dadosConfirmadasEnum_telefone =
    const DadosConfirmadasEnum._('telefone');
const DadosConfirmadasEnum _$dadosConfirmadasEnum_projetorTv =
    const DadosConfirmadasEnum._('projetorTv');
const DadosConfirmadasEnum _$dadosConfirmadasEnum_eletrodomestico =
    const DadosConfirmadasEnum._('eletrodomestico');
const DadosConfirmadasEnum _$dadosConfirmadasEnum_outros =
    const DadosConfirmadasEnum._('outros');

DadosConfirmadasEnum _$dadosConfirmadasEnumValueOf(String name) {
  switch (name) {
    case 'cadeira':
      return _$dadosConfirmadasEnum_cadeira;
    case 'mesa':
      return _$dadosConfirmadasEnum_mesa;
    case 'armario':
      return _$dadosConfirmadasEnum_armario;
    case 'arquivo':
      return _$dadosConfirmadasEnum_arquivo;
    case 'gaveteiro':
      return _$dadosConfirmadasEnum_gaveteiro;
    case 'estante':
      return _$dadosConfirmadasEnum_estante;
    case 'cpu':
      return _$dadosConfirmadasEnum_cpu;
    case 'monitor':
      return _$dadosConfirmadasEnum_monitor;
    case 'notebook':
      return _$dadosConfirmadasEnum_notebook;
    case 'impressora':
      return _$dadosConfirmadasEnum_impressora;
    case 'arCondicionado':
      return _$dadosConfirmadasEnum_arCondicionado;
    case 'telefone':
      return _$dadosConfirmadasEnum_telefone;
    case 'projetorTv':
      return _$dadosConfirmadasEnum_projetorTv;
    case 'eletrodomestico':
      return _$dadosConfirmadasEnum_eletrodomestico;
    case 'outros':
      return _$dadosConfirmadasEnum_outros;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<DadosConfirmadasEnum> _$dadosConfirmadasEnumValues =
    BuiltSet<DadosConfirmadasEnum>(const <DadosConfirmadasEnum>[
      _$dadosConfirmadasEnum_cadeira,
      _$dadosConfirmadasEnum_mesa,
      _$dadosConfirmadasEnum_armario,
      _$dadosConfirmadasEnum_arquivo,
      _$dadosConfirmadasEnum_gaveteiro,
      _$dadosConfirmadasEnum_estante,
      _$dadosConfirmadasEnum_cpu,
      _$dadosConfirmadasEnum_monitor,
      _$dadosConfirmadasEnum_notebook,
      _$dadosConfirmadasEnum_impressora,
      _$dadosConfirmadasEnum_arCondicionado,
      _$dadosConfirmadasEnum_telefone,
      _$dadosConfirmadasEnum_projetorTv,
      _$dadosConfirmadasEnum_eletrodomestico,
      _$dadosConfirmadasEnum_outros,
    ]);

Serializer<DadosConfirmadasEnum> _$dadosConfirmadasEnumSerializer =
    _$DadosConfirmadasEnumSerializer();

class _$DadosConfirmadasEnumSerializer
    implements PrimitiveSerializer<DadosConfirmadasEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'cadeira': 'cadeira',
    'mesa': 'mesa',
    'armario': 'armario',
    'arquivo': 'arquivo',
    'gaveteiro': 'gaveteiro',
    'estante': 'estante',
    'cpu': 'cpu',
    'monitor': 'monitor',
    'notebook': 'notebook',
    'impressora': 'impressora',
    'arCondicionado': 'ar_condicionado',
    'telefone': 'telefone',
    'projetorTv': 'projetor_tv',
    'eletrodomestico': 'eletrodomestico',
    'outros': 'outros',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'cadeira': 'cadeira',
    'mesa': 'mesa',
    'armario': 'armario',
    'arquivo': 'arquivo',
    'gaveteiro': 'gaveteiro',
    'estante': 'estante',
    'cpu': 'cpu',
    'monitor': 'monitor',
    'notebook': 'notebook',
    'impressora': 'impressora',
    'ar_condicionado': 'arCondicionado',
    'telefone': 'telefone',
    'projetor_tv': 'projetorTv',
    'eletrodomestico': 'eletrodomestico',
    'outros': 'outros',
  };

  @override
  final Iterable<Type> types = const <Type>[DadosConfirmadasEnum];
  @override
  final String wireName = 'DadosConfirmadasEnum';

  @override
  Object serialize(
    Serializers serializers,
    DadosConfirmadasEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  DadosConfirmadasEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => DadosConfirmadasEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$Dados extends Dados {
  @override
  final AnyOf anyOf;

  factory _$Dados([void Function(DadosBuilder)? updates]) =>
      (DadosBuilder()..update(updates))._build();

  _$Dados._({required this.anyOf}) : super._();
  @override
  Dados rebuild(void Function(DadosBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DadosBuilder toBuilder() => DadosBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Dados && anyOf == other.anyOf;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, anyOf.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'Dados',
    )..add('anyOf', anyOf)).toString();
  }
}

class DadosBuilder implements Builder<Dados, DadosBuilder> {
  _$Dados? _$v;

  AnyOf? _anyOf;
  AnyOf? get anyOf => _$this._anyOf;
  set anyOf(AnyOf? anyOf) => _$this._anyOf = anyOf;

  DadosBuilder() {
    Dados._defaults(this);
  }

  DadosBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _anyOf = $v.anyOf;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Dados other) {
    _$v = other as _$Dados;
  }

  @override
  void update(void Function(DadosBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Dados build() => _build();

  _$Dados _build() {
    final _$result =
        _$v ??
        _$Dados._(
          anyOf: BuiltValueNullFieldError.checkNotNull(
            anyOf,
            r'Dados',
            'anyOf',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
