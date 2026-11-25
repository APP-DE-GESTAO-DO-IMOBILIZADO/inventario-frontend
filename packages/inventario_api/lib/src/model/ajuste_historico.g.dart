// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ajuste_historico.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AjusteHistoricoOrigemEnum _$ajusteHistoricoOrigemEnum_revisao =
    const AjusteHistoricoOrigemEnum._('revisao');
const AjusteHistoricoOrigemEnum _$ajusteHistoricoOrigemEnum_aposLeituras =
    const AjusteHistoricoOrigemEnum._('aposLeituras');

AjusteHistoricoOrigemEnum _$ajusteHistoricoOrigemEnumValueOf(String name) {
  switch (name) {
    case 'revisao':
      return _$ajusteHistoricoOrigemEnum_revisao;
    case 'aposLeituras':
      return _$ajusteHistoricoOrigemEnum_aposLeituras;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AjusteHistoricoOrigemEnum> _$ajusteHistoricoOrigemEnumValues =
    BuiltSet<AjusteHistoricoOrigemEnum>(const <AjusteHistoricoOrigemEnum>[
      _$ajusteHistoricoOrigemEnum_revisao,
      _$ajusteHistoricoOrigemEnum_aposLeituras,
    ]);

Serializer<AjusteHistoricoOrigemEnum> _$ajusteHistoricoOrigemEnumSerializer =
    _$AjusteHistoricoOrigemEnumSerializer();

class _$AjusteHistoricoOrigemEnumSerializer
    implements PrimitiveSerializer<AjusteHistoricoOrigemEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'revisao': 'revisao',
    'aposLeituras': 'apos_leituras',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'revisao': 'revisao',
    'apos_leituras': 'aposLeituras',
  };

  @override
  final Iterable<Type> types = const <Type>[AjusteHistoricoOrigemEnum];
  @override
  final String wireName = 'AjusteHistoricoOrigemEnum';

  @override
  Object serialize(
    Serializers serializers,
    AjusteHistoricoOrigemEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  AjusteHistoricoOrigemEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => AjusteHistoricoOrigemEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$AjusteHistorico extends AjusteHistorico {
  @override
  final String categoria;
  @override
  final int anterior;
  @override
  final int novo;
  @override
  final AjusteHistoricoOrigemEnum origem;
  @override
  final String? motivo;
  @override
  final String usuario;
  @override
  final String registradoEm;

  factory _$AjusteHistorico([void Function(AjusteHistoricoBuilder)? updates]) =>
      (AjusteHistoricoBuilder()..update(updates))._build();

  _$AjusteHistorico._({
    required this.categoria,
    required this.anterior,
    required this.novo,
    required this.origem,
    this.motivo,
    required this.usuario,
    required this.registradoEm,
  }) : super._();
  @override
  AjusteHistorico rebuild(void Function(AjusteHistoricoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AjusteHistoricoBuilder toBuilder() => AjusteHistoricoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AjusteHistorico &&
        categoria == other.categoria &&
        anterior == other.anterior &&
        novo == other.novo &&
        origem == other.origem &&
        motivo == other.motivo &&
        usuario == other.usuario &&
        registradoEm == other.registradoEm;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, categoria.hashCode);
    _$hash = $jc(_$hash, anterior.hashCode);
    _$hash = $jc(_$hash, novo.hashCode);
    _$hash = $jc(_$hash, origem.hashCode);
    _$hash = $jc(_$hash, motivo.hashCode);
    _$hash = $jc(_$hash, usuario.hashCode);
    _$hash = $jc(_$hash, registradoEm.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AjusteHistorico')
          ..add('categoria', categoria)
          ..add('anterior', anterior)
          ..add('novo', novo)
          ..add('origem', origem)
          ..add('motivo', motivo)
          ..add('usuario', usuario)
          ..add('registradoEm', registradoEm))
        .toString();
  }
}

class AjusteHistoricoBuilder
    implements Builder<AjusteHistorico, AjusteHistoricoBuilder> {
  _$AjusteHistorico? _$v;

  String? _categoria;
  String? get categoria => _$this._categoria;
  set categoria(String? categoria) => _$this._categoria = categoria;

  int? _anterior;
  int? get anterior => _$this._anterior;
  set anterior(int? anterior) => _$this._anterior = anterior;

  int? _novo;
  int? get novo => _$this._novo;
  set novo(int? novo) => _$this._novo = novo;

  AjusteHistoricoOrigemEnum? _origem;
  AjusteHistoricoOrigemEnum? get origem => _$this._origem;
  set origem(AjusteHistoricoOrigemEnum? origem) => _$this._origem = origem;

  String? _motivo;
  String? get motivo => _$this._motivo;
  set motivo(String? motivo) => _$this._motivo = motivo;

  String? _usuario;
  String? get usuario => _$this._usuario;
  set usuario(String? usuario) => _$this._usuario = usuario;

  String? _registradoEm;
  String? get registradoEm => _$this._registradoEm;
  set registradoEm(String? registradoEm) => _$this._registradoEm = registradoEm;

  AjusteHistoricoBuilder() {
    AjusteHistorico._defaults(this);
  }

  AjusteHistoricoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _categoria = $v.categoria;
      _anterior = $v.anterior;
      _novo = $v.novo;
      _origem = $v.origem;
      _motivo = $v.motivo;
      _usuario = $v.usuario;
      _registradoEm = $v.registradoEm;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AjusteHistorico other) {
    _$v = other as _$AjusteHistorico;
  }

  @override
  void update(void Function(AjusteHistoricoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AjusteHistorico build() => _build();

  _$AjusteHistorico _build() {
    final _$result =
        _$v ??
        _$AjusteHistorico._(
          categoria: BuiltValueNullFieldError.checkNotNull(
            categoria,
            r'AjusteHistorico',
            'categoria',
          ),
          anterior: BuiltValueNullFieldError.checkNotNull(
            anterior,
            r'AjusteHistorico',
            'anterior',
          ),
          novo: BuiltValueNullFieldError.checkNotNull(
            novo,
            r'AjusteHistorico',
            'novo',
          ),
          origem: BuiltValueNullFieldError.checkNotNull(
            origem,
            r'AjusteHistorico',
            'origem',
          ),
          motivo: motivo,
          usuario: BuiltValueNullFieldError.checkNotNull(
            usuario,
            r'AjusteHistorico',
            'usuario',
          ),
          registradoEm: BuiltValueNullFieldError.checkNotNull(
            registradoEm,
            r'AjusteHistorico',
            'registradoEm',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
