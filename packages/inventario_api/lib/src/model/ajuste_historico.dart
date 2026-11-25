//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ajuste_historico.g.dart';

/// AjusteHistorico
///
/// Properties:
/// * [categoria] 
/// * [anterior] 
/// * [novo] 
/// * [origem] 
/// * [motivo] 
/// * [usuario] 
/// * [registradoEm] 
@BuiltValue()
abstract class AjusteHistorico implements Built<AjusteHistorico, AjusteHistoricoBuilder> {
  @BuiltValueField(wireName: r'categoria')
  String get categoria;

  @BuiltValueField(wireName: r'anterior')
  int get anterior;

  @BuiltValueField(wireName: r'novo')
  int get novo;

  @BuiltValueField(wireName: r'origem')
  AjusteHistoricoOrigemEnum get origem;
  // enum origemEnum {  revisao,  apos_leituras,  };

  @BuiltValueField(wireName: r'motivo')
  String? get motivo;

  @BuiltValueField(wireName: r'usuario')
  String get usuario;

  @BuiltValueField(wireName: r'registrado_em')
  String get registradoEm;

  AjusteHistorico._();

  factory AjusteHistorico([void updates(AjusteHistoricoBuilder b)]) = _$AjusteHistorico;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AjusteHistoricoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AjusteHistorico> get serializer => _$AjusteHistoricoSerializer();
}

class _$AjusteHistoricoSerializer implements PrimitiveSerializer<AjusteHistorico> {
  @override
  final Iterable<Type> types = const [AjusteHistorico, _$AjusteHistorico];

  @override
  final String wireName = r'AjusteHistorico';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AjusteHistorico object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'categoria';
    yield serializers.serialize(
      object.categoria,
      specifiedType: const FullType(String),
    );
    yield r'anterior';
    yield serializers.serialize(
      object.anterior,
      specifiedType: const FullType(int),
    );
    yield r'novo';
    yield serializers.serialize(
      object.novo,
      specifiedType: const FullType(int),
    );
    yield r'origem';
    yield serializers.serialize(
      object.origem,
      specifiedType: const FullType(AjusteHistoricoOrigemEnum),
    );
    yield r'motivo';
    yield object.motivo == null ? null : serializers.serialize(
      object.motivo,
      specifiedType: const FullType.nullable(String),
    );
    yield r'usuario';
    yield serializers.serialize(
      object.usuario,
      specifiedType: const FullType(String),
    );
    yield r'registrado_em';
    yield serializers.serialize(
      object.registradoEm,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AjusteHistorico object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AjusteHistoricoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'categoria':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.categoria = valueDes;
          break;
        case r'anterior':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.anterior = valueDes;
          break;
        case r'novo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.novo = valueDes;
          break;
        case r'origem':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AjusteHistoricoOrigemEnum),
          ) as AjusteHistoricoOrigemEnum;
          result.origem = valueDes;
          break;
        case r'motivo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.motivo = valueDes;
          break;
        case r'usuario':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.usuario = valueDes;
          break;
        case r'registrado_em':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.registradoEm = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AjusteHistorico deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AjusteHistoricoBuilder();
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

class AjusteHistoricoOrigemEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'revisao')
  static const AjusteHistoricoOrigemEnum revisao = _$ajusteHistoricoOrigemEnum_revisao;
  @BuiltValueEnumConst(wireName: r'apos_leituras')
  static const AjusteHistoricoOrigemEnum aposLeituras = _$ajusteHistoricoOrigemEnum_aposLeituras;

  static Serializer<AjusteHistoricoOrigemEnum> get serializer => _$ajusteHistoricoOrigemEnumSerializer;

  const AjusteHistoricoOrigemEnum._(String name): super(name);

  static BuiltSet<AjusteHistoricoOrigemEnum> get values => _$ajusteHistoricoOrigemEnumValues;
  static AjusteHistoricoOrigemEnum valueOf(String name) => _$ajusteHistoricoOrigemEnumValueOf(name);
}

