//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:inventario_api/src/model/contagem_vigente.dart';
import 'package:built_collection/built_collection.dart';
import 'package:inventario_api/src/model/pendencia_saida.dart';
import 'package:inventario_api/src/model/leitura_saida.dart';
import 'package:inventario_api/src/model/linha_conciliacao_sala.dart';
import 'package:inventario_api/src/model/fechamento_info.dart';
import 'package:inventario_api/src/model/sala_resumo.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'estado_sala.g.dart';

/// Tudo o que o app mostra na tela da sala.
///
/// Properties:
/// * [sala] 
/// * [fechada] 
/// * [fechamento] 
/// * [abertaDesde] 
/// * [contagem] 
/// * [leituras] 
/// * [conciliacao] 
/// * [pendencias] 
/// * [avisos] 
/// * [podeFechar] 
@BuiltValue()
abstract class EstadoSala implements Built<EstadoSala, EstadoSalaBuilder> {
  @BuiltValueField(wireName: r'sala')
  SalaResumo get sala;

  @BuiltValueField(wireName: r'fechada')
  bool get fechada;

  @BuiltValueField(wireName: r'fechamento')
  FechamentoInfo? get fechamento;

  @BuiltValueField(wireName: r'aberta_desde')
  DateTime? get abertaDesde;

  @BuiltValueField(wireName: r'contagem')
  ContagemVigente? get contagem;

  @BuiltValueField(wireName: r'leituras')
  BuiltList<LeituraSaida> get leituras;

  @BuiltValueField(wireName: r'conciliacao')
  BuiltList<LinhaConciliacaoSala> get conciliacao;

  @BuiltValueField(wireName: r'pendencias')
  BuiltList<PendenciaSaida> get pendencias;

  @BuiltValueField(wireName: r'avisos')
  BuiltList<String> get avisos;

  @BuiltValueField(wireName: r'pode_fechar')
  bool get podeFechar;

  EstadoSala._();

  factory EstadoSala([void updates(EstadoSalaBuilder b)]) = _$EstadoSala;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(EstadoSalaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<EstadoSala> get serializer => _$EstadoSalaSerializer();
}

class _$EstadoSalaSerializer implements PrimitiveSerializer<EstadoSala> {
  @override
  final Iterable<Type> types = const [EstadoSala, _$EstadoSala];

  @override
  final String wireName = r'EstadoSala';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    EstadoSala object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'sala';
    yield serializers.serialize(
      object.sala,
      specifiedType: const FullType(SalaResumo),
    );
    yield r'fechada';
    yield serializers.serialize(
      object.fechada,
      specifiedType: const FullType(bool),
    );
    yield r'fechamento';
    yield object.fechamento == null ? null : serializers.serialize(
      object.fechamento,
      specifiedType: const FullType.nullable(FechamentoInfo),
    );
    if (object.abertaDesde != null) {
      yield r'aberta_desde';
      yield serializers.serialize(
        object.abertaDesde,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    yield r'contagem';
    yield object.contagem == null ? null : serializers.serialize(
      object.contagem,
      specifiedType: const FullType.nullable(ContagemVigente),
    );
    yield r'leituras';
    yield serializers.serialize(
      object.leituras,
      specifiedType: const FullType(BuiltList, [FullType(LeituraSaida)]),
    );
    yield r'conciliacao';
    yield serializers.serialize(
      object.conciliacao,
      specifiedType: const FullType(BuiltList, [FullType(LinhaConciliacaoSala)]),
    );
    yield r'pendencias';
    yield serializers.serialize(
      object.pendencias,
      specifiedType: const FullType(BuiltList, [FullType(PendenciaSaida)]),
    );
    yield r'avisos';
    yield serializers.serialize(
      object.avisos,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'pode_fechar';
    yield serializers.serialize(
      object.podeFechar,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    EstadoSala object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required EstadoSalaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'sala':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SalaResumo),
          ) as SalaResumo;
          result.sala.replace(valueDes);
          break;
        case r'fechada':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.fechada = valueDes;
          break;
        case r'fechamento':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(FechamentoInfo),
          ) as FechamentoInfo?;
          if (valueDes == null) continue;
          result.fechamento.replace(valueDes);
          break;
        case r'aberta_desde':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.abertaDesde = valueDes;
          break;
        case r'contagem':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ContagemVigente),
          ) as ContagemVigente?;
          if (valueDes == null) continue;
          result.contagem.replace(valueDes);
          break;
        case r'leituras':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(LeituraSaida)]),
          ) as BuiltList<LeituraSaida>;
          result.leituras.replace(valueDes);
          break;
        case r'conciliacao':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(LinhaConciliacaoSala)]),
          ) as BuiltList<LinhaConciliacaoSala>;
          result.conciliacao.replace(valueDes);
          break;
        case r'pendencias':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(PendenciaSaida)]),
          ) as BuiltList<PendenciaSaida>;
          result.pendencias.replace(valueDes);
          break;
        case r'avisos':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.avisos.replace(valueDes);
          break;
        case r'pode_fechar':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.podeFechar = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  EstadoSala deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = EstadoSalaBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

