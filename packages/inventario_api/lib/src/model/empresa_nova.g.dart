// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'empresa_nova.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const EmpresaNovaProvedoresPermitidosEnum
_$empresaNovaProvedoresPermitidosEnum_anthropic =
    const EmpresaNovaProvedoresPermitidosEnum._('anthropic');
const EmpresaNovaProvedoresPermitidosEnum
_$empresaNovaProvedoresPermitidosEnum_deepseek =
    const EmpresaNovaProvedoresPermitidosEnum._('deepseek');
const EmpresaNovaProvedoresPermitidosEnum
_$empresaNovaProvedoresPermitidosEnum_gemini =
    const EmpresaNovaProvedoresPermitidosEnum._('gemini');
const EmpresaNovaProvedoresPermitidosEnum
_$empresaNovaProvedoresPermitidosEnum_openrouter =
    const EmpresaNovaProvedoresPermitidosEnum._('openrouter');

EmpresaNovaProvedoresPermitidosEnum
_$empresaNovaProvedoresPermitidosEnumValueOf(String name) {
  switch (name) {
    case 'anthropic':
      return _$empresaNovaProvedoresPermitidosEnum_anthropic;
    case 'deepseek':
      return _$empresaNovaProvedoresPermitidosEnum_deepseek;
    case 'gemini':
      return _$empresaNovaProvedoresPermitidosEnum_gemini;
    case 'openrouter':
      return _$empresaNovaProvedoresPermitidosEnum_openrouter;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<EmpresaNovaProvedoresPermitidosEnum>
_$empresaNovaProvedoresPermitidosEnumValues =
    BuiltSet<EmpresaNovaProvedoresPermitidosEnum>(
      const <EmpresaNovaProvedoresPermitidosEnum>[
        _$empresaNovaProvedoresPermitidosEnum_anthropic,
        _$empresaNovaProvedoresPermitidosEnum_deepseek,
        _$empresaNovaProvedoresPermitidosEnum_gemini,
        _$empresaNovaProvedoresPermitidosEnum_openrouter,
      ],
    );

Serializer<EmpresaNovaProvedoresPermitidosEnum>
_$empresaNovaProvedoresPermitidosEnumSerializer =
    _$EmpresaNovaProvedoresPermitidosEnumSerializer();

class _$EmpresaNovaProvedoresPermitidosEnumSerializer
    implements PrimitiveSerializer<EmpresaNovaProvedoresPermitidosEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'anthropic': 'anthropic',
    'deepseek': 'deepseek',
    'gemini': 'gemini',
    'openrouter': 'openrouter',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'anthropic': 'anthropic',
    'deepseek': 'deepseek',
    'gemini': 'gemini',
    'openrouter': 'openrouter',
  };

  @override
  final Iterable<Type> types = const <Type>[
    EmpresaNovaProvedoresPermitidosEnum,
  ];
  @override
  final String wireName = 'EmpresaNovaProvedoresPermitidosEnum';

  @override
  Object serialize(
    Serializers serializers,
    EmpresaNovaProvedoresPermitidosEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  EmpresaNovaProvedoresPermitidosEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => EmpresaNovaProvedoresPermitidosEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$EmpresaNova extends EmpresaNova {
  @override
  final String nome;
  @override
  final String? cnpj;
  @override
  final String? descricao;
  @override
  final BuiltList<EmpresaNovaProvedoresPermitidosEnum>? provedoresPermitidos;
  @override
  final int? retencaoDias;

  factory _$EmpresaNova([void Function(EmpresaNovaBuilder)? updates]) =>
      (EmpresaNovaBuilder()..update(updates))._build();

  _$EmpresaNova._({
    required this.nome,
    this.cnpj,
    this.descricao,
    this.provedoresPermitidos,
    this.retencaoDias,
  }) : super._();
  @override
  EmpresaNova rebuild(void Function(EmpresaNovaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  EmpresaNovaBuilder toBuilder() => EmpresaNovaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is EmpresaNova &&
        nome == other.nome &&
        cnpj == other.cnpj &&
        descricao == other.descricao &&
        provedoresPermitidos == other.provedoresPermitidos &&
        retencaoDias == other.retencaoDias;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jc(_$hash, cnpj.hashCode);
    _$hash = $jc(_$hash, descricao.hashCode);
    _$hash = $jc(_$hash, provedoresPermitidos.hashCode);
    _$hash = $jc(_$hash, retencaoDias.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'EmpresaNova')
          ..add('nome', nome)
          ..add('cnpj', cnpj)
          ..add('descricao', descricao)
          ..add('provedoresPermitidos', provedoresPermitidos)
          ..add('retencaoDias', retencaoDias))
        .toString();
  }
}

class EmpresaNovaBuilder implements Builder<EmpresaNova, EmpresaNovaBuilder> {
  _$EmpresaNova? _$v;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  String? _cnpj;
  String? get cnpj => _$this._cnpj;
  set cnpj(String? cnpj) => _$this._cnpj = cnpj;

  String? _descricao;
  String? get descricao => _$this._descricao;
  set descricao(String? descricao) => _$this._descricao = descricao;

  ListBuilder<EmpresaNovaProvedoresPermitidosEnum>? _provedoresPermitidos;
  ListBuilder<EmpresaNovaProvedoresPermitidosEnum> get provedoresPermitidos =>
      _$this._provedoresPermitidos ??=
          ListBuilder<EmpresaNovaProvedoresPermitidosEnum>();
  set provedoresPermitidos(
    ListBuilder<EmpresaNovaProvedoresPermitidosEnum>? provedoresPermitidos,
  ) => _$this._provedoresPermitidos = provedoresPermitidos;

  int? _retencaoDias;
  int? get retencaoDias => _$this._retencaoDias;
  set retencaoDias(int? retencaoDias) => _$this._retencaoDias = retencaoDias;

  EmpresaNovaBuilder() {
    EmpresaNova._defaults(this);
  }

  EmpresaNovaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _nome = $v.nome;
      _cnpj = $v.cnpj;
      _descricao = $v.descricao;
      _provedoresPermitidos = $v.provedoresPermitidos?.toBuilder();
      _retencaoDias = $v.retencaoDias;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(EmpresaNova other) {
    _$v = other as _$EmpresaNova;
  }

  @override
  void update(void Function(EmpresaNovaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  EmpresaNova build() => _build();

  _$EmpresaNova _build() {
    _$EmpresaNova _$result;
    try {
      _$result =
          _$v ??
          _$EmpresaNova._(
            nome: BuiltValueNullFieldError.checkNotNull(
              nome,
              r'EmpresaNova',
              'nome',
            ),
            cnpj: cnpj,
            descricao: descricao,
            provedoresPermitidos: _provedoresPermitidos?.build(),
            retencaoDias: retencaoDias,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'provedoresPermitidos';
        _provedoresPermitidos?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'EmpresaNova',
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
