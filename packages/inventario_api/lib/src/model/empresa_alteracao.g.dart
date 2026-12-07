// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'empresa_alteracao.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const EmpresaAlteracaoProvedoresPermitidosEnum
_$empresaAlteracaoProvedoresPermitidosEnum_anthropic =
    const EmpresaAlteracaoProvedoresPermitidosEnum._('anthropic');
const EmpresaAlteracaoProvedoresPermitidosEnum
_$empresaAlteracaoProvedoresPermitidosEnum_deepseek =
    const EmpresaAlteracaoProvedoresPermitidosEnum._('deepseek');
const EmpresaAlteracaoProvedoresPermitidosEnum
_$empresaAlteracaoProvedoresPermitidosEnum_gemini =
    const EmpresaAlteracaoProvedoresPermitidosEnum._('gemini');
const EmpresaAlteracaoProvedoresPermitidosEnum
_$empresaAlteracaoProvedoresPermitidosEnum_openrouter =
    const EmpresaAlteracaoProvedoresPermitidosEnum._('openrouter');

EmpresaAlteracaoProvedoresPermitidosEnum
_$empresaAlteracaoProvedoresPermitidosEnumValueOf(String name) {
  switch (name) {
    case 'anthropic':
      return _$empresaAlteracaoProvedoresPermitidosEnum_anthropic;
    case 'deepseek':
      return _$empresaAlteracaoProvedoresPermitidosEnum_deepseek;
    case 'gemini':
      return _$empresaAlteracaoProvedoresPermitidosEnum_gemini;
    case 'openrouter':
      return _$empresaAlteracaoProvedoresPermitidosEnum_openrouter;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<EmpresaAlteracaoProvedoresPermitidosEnum>
_$empresaAlteracaoProvedoresPermitidosEnumValues =
    BuiltSet<EmpresaAlteracaoProvedoresPermitidosEnum>(
      const <EmpresaAlteracaoProvedoresPermitidosEnum>[
        _$empresaAlteracaoProvedoresPermitidosEnum_anthropic,
        _$empresaAlteracaoProvedoresPermitidosEnum_deepseek,
        _$empresaAlteracaoProvedoresPermitidosEnum_gemini,
        _$empresaAlteracaoProvedoresPermitidosEnum_openrouter,
      ],
    );

Serializer<EmpresaAlteracaoProvedoresPermitidosEnum>
_$empresaAlteracaoProvedoresPermitidosEnumSerializer =
    _$EmpresaAlteracaoProvedoresPermitidosEnumSerializer();

class _$EmpresaAlteracaoProvedoresPermitidosEnumSerializer
    implements PrimitiveSerializer<EmpresaAlteracaoProvedoresPermitidosEnum> {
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
    EmpresaAlteracaoProvedoresPermitidosEnum,
  ];
  @override
  final String wireName = 'EmpresaAlteracaoProvedoresPermitidosEnum';

  @override
  Object serialize(
    Serializers serializers,
    EmpresaAlteracaoProvedoresPermitidosEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  EmpresaAlteracaoProvedoresPermitidosEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => EmpresaAlteracaoProvedoresPermitidosEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$EmpresaAlteracao extends EmpresaAlteracao {
  @override
  final String? nome;
  @override
  final String? descricao;
  @override
  final BuiltList<EmpresaAlteracaoProvedoresPermitidosEnum>?
  provedoresPermitidos;
  @override
  final int? retencaoDias;
  @override
  final bool? ativo;

  factory _$EmpresaAlteracao([
    void Function(EmpresaAlteracaoBuilder)? updates,
  ]) => (EmpresaAlteracaoBuilder()..update(updates))._build();

  _$EmpresaAlteracao._({
    this.nome,
    this.descricao,
    this.provedoresPermitidos,
    this.retencaoDias,
    this.ativo,
  }) : super._();
  @override
  EmpresaAlteracao rebuild(void Function(EmpresaAlteracaoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  EmpresaAlteracaoBuilder toBuilder() =>
      EmpresaAlteracaoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is EmpresaAlteracao &&
        nome == other.nome &&
        descricao == other.descricao &&
        provedoresPermitidos == other.provedoresPermitidos &&
        retencaoDias == other.retencaoDias &&
        ativo == other.ativo;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, nome.hashCode);
    _$hash = $jc(_$hash, descricao.hashCode);
    _$hash = $jc(_$hash, provedoresPermitidos.hashCode);
    _$hash = $jc(_$hash, retencaoDias.hashCode);
    _$hash = $jc(_$hash, ativo.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'EmpresaAlteracao')
          ..add('nome', nome)
          ..add('descricao', descricao)
          ..add('provedoresPermitidos', provedoresPermitidos)
          ..add('retencaoDias', retencaoDias)
          ..add('ativo', ativo))
        .toString();
  }
}

class EmpresaAlteracaoBuilder
    implements Builder<EmpresaAlteracao, EmpresaAlteracaoBuilder> {
  _$EmpresaAlteracao? _$v;

  String? _nome;
  String? get nome => _$this._nome;
  set nome(String? nome) => _$this._nome = nome;

  String? _descricao;
  String? get descricao => _$this._descricao;
  set descricao(String? descricao) => _$this._descricao = descricao;

  ListBuilder<EmpresaAlteracaoProvedoresPermitidosEnum>? _provedoresPermitidos;
  ListBuilder<EmpresaAlteracaoProvedoresPermitidosEnum>
  get provedoresPermitidos => _$this._provedoresPermitidos ??=
      ListBuilder<EmpresaAlteracaoProvedoresPermitidosEnum>();
  set provedoresPermitidos(
    ListBuilder<EmpresaAlteracaoProvedoresPermitidosEnum>? provedoresPermitidos,
  ) => _$this._provedoresPermitidos = provedoresPermitidos;

  int? _retencaoDias;
  int? get retencaoDias => _$this._retencaoDias;
  set retencaoDias(int? retencaoDias) => _$this._retencaoDias = retencaoDias;

  bool? _ativo;
  bool? get ativo => _$this._ativo;
  set ativo(bool? ativo) => _$this._ativo = ativo;

  EmpresaAlteracaoBuilder() {
    EmpresaAlteracao._defaults(this);
  }

  EmpresaAlteracaoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _nome = $v.nome;
      _descricao = $v.descricao;
      _provedoresPermitidos = $v.provedoresPermitidos?.toBuilder();
      _retencaoDias = $v.retencaoDias;
      _ativo = $v.ativo;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(EmpresaAlteracao other) {
    _$v = other as _$EmpresaAlteracao;
  }

  @override
  void update(void Function(EmpresaAlteracaoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  EmpresaAlteracao build() => _build();

  _$EmpresaAlteracao _build() {
    _$EmpresaAlteracao _$result;
    try {
      _$result =
          _$v ??
          _$EmpresaAlteracao._(
            nome: nome,
            descricao: descricao,
            provedoresPermitidos: _provedoresPermitidos?.build(),
            retencaoDias: retencaoDias,
            ativo: ativo,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'provedoresPermitidos';
        _provedoresPermitidos?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'EmpresaAlteracao',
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
