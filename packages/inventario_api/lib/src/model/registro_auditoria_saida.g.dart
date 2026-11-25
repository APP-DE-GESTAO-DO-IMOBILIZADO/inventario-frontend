// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registro_auditoria_saida.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RegistroAuditoriaSaida extends RegistroAuditoriaSaida {
  @override
  final DateTime quando;
  @override
  final String? usuarioId;
  @override
  final String? empresaId;
  @override
  final String acao;
  @override
  final String? recurso;
  @override
  final String? recursoId;
  @override
  final JsonObject? detalhes;
  @override
  final String? ip;

  factory _$RegistroAuditoriaSaida([
    void Function(RegistroAuditoriaSaidaBuilder)? updates,
  ]) => (RegistroAuditoriaSaidaBuilder()..update(updates))._build();

  _$RegistroAuditoriaSaida._({
    required this.quando,
    this.usuarioId,
    this.empresaId,
    required this.acao,
    this.recurso,
    this.recursoId,
    this.detalhes,
    this.ip,
  }) : super._();
  @override
  RegistroAuditoriaSaida rebuild(
    void Function(RegistroAuditoriaSaidaBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RegistroAuditoriaSaidaBuilder toBuilder() =>
      RegistroAuditoriaSaidaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RegistroAuditoriaSaida &&
        quando == other.quando &&
        usuarioId == other.usuarioId &&
        empresaId == other.empresaId &&
        acao == other.acao &&
        recurso == other.recurso &&
        recursoId == other.recursoId &&
        detalhes == other.detalhes &&
        ip == other.ip;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, quando.hashCode);
    _$hash = $jc(_$hash, usuarioId.hashCode);
    _$hash = $jc(_$hash, empresaId.hashCode);
    _$hash = $jc(_$hash, acao.hashCode);
    _$hash = $jc(_$hash, recurso.hashCode);
    _$hash = $jc(_$hash, recursoId.hashCode);
    _$hash = $jc(_$hash, detalhes.hashCode);
    _$hash = $jc(_$hash, ip.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RegistroAuditoriaSaida')
          ..add('quando', quando)
          ..add('usuarioId', usuarioId)
          ..add('empresaId', empresaId)
          ..add('acao', acao)
          ..add('recurso', recurso)
          ..add('recursoId', recursoId)
          ..add('detalhes', detalhes)
          ..add('ip', ip))
        .toString();
  }
}

class RegistroAuditoriaSaidaBuilder
    implements Builder<RegistroAuditoriaSaida, RegistroAuditoriaSaidaBuilder> {
  _$RegistroAuditoriaSaida? _$v;

  DateTime? _quando;
  DateTime? get quando => _$this._quando;
  set quando(DateTime? quando) => _$this._quando = quando;

  String? _usuarioId;
  String? get usuarioId => _$this._usuarioId;
  set usuarioId(String? usuarioId) => _$this._usuarioId = usuarioId;

  String? _empresaId;
  String? get empresaId => _$this._empresaId;
  set empresaId(String? empresaId) => _$this._empresaId = empresaId;

  String? _acao;
  String? get acao => _$this._acao;
  set acao(String? acao) => _$this._acao = acao;

  String? _recurso;
  String? get recurso => _$this._recurso;
  set recurso(String? recurso) => _$this._recurso = recurso;

  String? _recursoId;
  String? get recursoId => _$this._recursoId;
  set recursoId(String? recursoId) => _$this._recursoId = recursoId;

  JsonObject? _detalhes;
  JsonObject? get detalhes => _$this._detalhes;
  set detalhes(JsonObject? detalhes) => _$this._detalhes = detalhes;

  String? _ip;
  String? get ip => _$this._ip;
  set ip(String? ip) => _$this._ip = ip;

  RegistroAuditoriaSaidaBuilder() {
    RegistroAuditoriaSaida._defaults(this);
  }

  RegistroAuditoriaSaidaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _quando = $v.quando;
      _usuarioId = $v.usuarioId;
      _empresaId = $v.empresaId;
      _acao = $v.acao;
      _recurso = $v.recurso;
      _recursoId = $v.recursoId;
      _detalhes = $v.detalhes;
      _ip = $v.ip;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RegistroAuditoriaSaida other) {
    _$v = other as _$RegistroAuditoriaSaida;
  }

  @override
  void update(void Function(RegistroAuditoriaSaidaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RegistroAuditoriaSaida build() => _build();

  _$RegistroAuditoriaSaida _build() {
    final _$result =
        _$v ??
        _$RegistroAuditoriaSaida._(
          quando: BuiltValueNullFieldError.checkNotNull(
            quando,
            r'RegistroAuditoriaSaida',
            'quando',
          ),
          usuarioId: usuarioId,
          empresaId: empresaId,
          acao: BuiltValueNullFieldError.checkNotNull(
            acao,
            r'RegistroAuditoriaSaida',
            'acao',
          ),
          recurso: recurso,
          recursoId: recursoId,
          detalhes: detalhes,
          ip: ip,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
