// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categoria_info.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnum_cadeira =
    const CategoriaInfoCategoriaEnum._('cadeira');
const CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnum_mesa =
    const CategoriaInfoCategoriaEnum._('mesa');
const CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnum_armario =
    const CategoriaInfoCategoriaEnum._('armario');
const CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnum_arquivo =
    const CategoriaInfoCategoriaEnum._('arquivo');
const CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnum_gaveteiro =
    const CategoriaInfoCategoriaEnum._('gaveteiro');
const CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnum_estante =
    const CategoriaInfoCategoriaEnum._('estante');
const CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnum_cpu =
    const CategoriaInfoCategoriaEnum._('cpu');
const CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnum_monitor =
    const CategoriaInfoCategoriaEnum._('monitor');
const CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnum_notebook =
    const CategoriaInfoCategoriaEnum._('notebook');
const CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnum_impressora =
    const CategoriaInfoCategoriaEnum._('impressora');
const CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnum_arCondicionado =
    const CategoriaInfoCategoriaEnum._('arCondicionado');
const CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnum_telefone =
    const CategoriaInfoCategoriaEnum._('telefone');
const CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnum_projetorTv =
    const CategoriaInfoCategoriaEnum._('projetorTv');
const CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnum_eletrodomestico =
    const CategoriaInfoCategoriaEnum._('eletrodomestico');
const CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnum_outros =
    const CategoriaInfoCategoriaEnum._('outros');

CategoriaInfoCategoriaEnum _$categoriaInfoCategoriaEnumValueOf(String name) {
  switch (name) {
    case 'cadeira':
      return _$categoriaInfoCategoriaEnum_cadeira;
    case 'mesa':
      return _$categoriaInfoCategoriaEnum_mesa;
    case 'armario':
      return _$categoriaInfoCategoriaEnum_armario;
    case 'arquivo':
      return _$categoriaInfoCategoriaEnum_arquivo;
    case 'gaveteiro':
      return _$categoriaInfoCategoriaEnum_gaveteiro;
    case 'estante':
      return _$categoriaInfoCategoriaEnum_estante;
    case 'cpu':
      return _$categoriaInfoCategoriaEnum_cpu;
    case 'monitor':
      return _$categoriaInfoCategoriaEnum_monitor;
    case 'notebook':
      return _$categoriaInfoCategoriaEnum_notebook;
    case 'impressora':
      return _$categoriaInfoCategoriaEnum_impressora;
    case 'arCondicionado':
      return _$categoriaInfoCategoriaEnum_arCondicionado;
    case 'telefone':
      return _$categoriaInfoCategoriaEnum_telefone;
    case 'projetorTv':
      return _$categoriaInfoCategoriaEnum_projetorTv;
    case 'eletrodomestico':
      return _$categoriaInfoCategoriaEnum_eletrodomestico;
    case 'outros':
      return _$categoriaInfoCategoriaEnum_outros;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CategoriaInfoCategoriaEnum> _$categoriaInfoCategoriaEnumValues =
    BuiltSet<CategoriaInfoCategoriaEnum>(const <CategoriaInfoCategoriaEnum>[
      _$categoriaInfoCategoriaEnum_cadeira,
      _$categoriaInfoCategoriaEnum_mesa,
      _$categoriaInfoCategoriaEnum_armario,
      _$categoriaInfoCategoriaEnum_arquivo,
      _$categoriaInfoCategoriaEnum_gaveteiro,
      _$categoriaInfoCategoriaEnum_estante,
      _$categoriaInfoCategoriaEnum_cpu,
      _$categoriaInfoCategoriaEnum_monitor,
      _$categoriaInfoCategoriaEnum_notebook,
      _$categoriaInfoCategoriaEnum_impressora,
      _$categoriaInfoCategoriaEnum_arCondicionado,
      _$categoriaInfoCategoriaEnum_telefone,
      _$categoriaInfoCategoriaEnum_projetorTv,
      _$categoriaInfoCategoriaEnum_eletrodomestico,
      _$categoriaInfoCategoriaEnum_outros,
    ]);

Serializer<CategoriaInfoCategoriaEnum> _$categoriaInfoCategoriaEnumSerializer =
    _$CategoriaInfoCategoriaEnumSerializer();

class _$CategoriaInfoCategoriaEnumSerializer
    implements PrimitiveSerializer<CategoriaInfoCategoriaEnum> {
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
  final Iterable<Type> types = const <Type>[CategoriaInfoCategoriaEnum];
  @override
  final String wireName = 'CategoriaInfoCategoriaEnum';

  @override
  Object serialize(
    Serializers serializers,
    CategoriaInfoCategoriaEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CategoriaInfoCategoriaEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CategoriaInfoCategoriaEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CategoriaInfo extends CategoriaInfo {
  @override
  final CategoriaInfoCategoriaEnum categoria;
  @override
  final String regra;

  factory _$CategoriaInfo([void Function(CategoriaInfoBuilder)? updates]) =>
      (CategoriaInfoBuilder()..update(updates))._build();

  _$CategoriaInfo._({required this.categoria, required this.regra}) : super._();
  @override
  CategoriaInfo rebuild(void Function(CategoriaInfoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CategoriaInfoBuilder toBuilder() => CategoriaInfoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CategoriaInfo &&
        categoria == other.categoria &&
        regra == other.regra;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, categoria.hashCode);
    _$hash = $jc(_$hash, regra.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CategoriaInfo')
          ..add('categoria', categoria)
          ..add('regra', regra))
        .toString();
  }
}

class CategoriaInfoBuilder
    implements Builder<CategoriaInfo, CategoriaInfoBuilder> {
  _$CategoriaInfo? _$v;

  CategoriaInfoCategoriaEnum? _categoria;
  CategoriaInfoCategoriaEnum? get categoria => _$this._categoria;
  set categoria(CategoriaInfoCategoriaEnum? categoria) =>
      _$this._categoria = categoria;

  String? _regra;
  String? get regra => _$this._regra;
  set regra(String? regra) => _$this._regra = regra;

  CategoriaInfoBuilder() {
    CategoriaInfo._defaults(this);
  }

  CategoriaInfoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _categoria = $v.categoria;
      _regra = $v.regra;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CategoriaInfo other) {
    _$v = other as _$CategoriaInfo;
  }

  @override
  void update(void Function(CategoriaInfoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CategoriaInfo build() => _build();

  _$CategoriaInfo _build() {
    final _$result =
        _$v ??
        _$CategoriaInfo._(
          categoria: BuiltValueNullFieldError.checkNotNull(
            categoria,
            r'CategoriaInfo',
            'categoria',
          ),
          regra: BuiltValueNullFieldError.checkNotNull(
            regra,
            r'CategoriaInfo',
            'regra',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
