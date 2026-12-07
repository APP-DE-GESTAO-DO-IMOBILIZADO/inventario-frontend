//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:inventario_api/src/model/atividade_dia.dart';
import 'package:built_collection/built_collection.dart';
import 'package:inventario_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'atividade_sala.g.dart';

/// Calendário da sala: 'inicio' é o primeiro dia que conta (antes dele, nem verde nem vermelho) e 'dias', os dias com atividade no mês pedido. Dia sem atividade só é falta (vermelho) em sala de uso diário.
///
/// Properties:
/// * [uso] 
/// * [inicio] 
/// * [dias] 
@BuiltValue()
abstract class AtividadeSala implements Built<AtividadeSala, AtividadeSalaBuilder> {
  @BuiltValueField(wireName: r'uso')
  AtividadeSalaUsoEnum get uso;
  // enum usoEnum {  diario,  eventual,  };

  @BuiltValueField(wireName: r'inicio')
  Date get inicio;

  @BuiltValueField(wireName: r'dias')
  BuiltList<AtividadeDia> get dias;

  AtividadeSala._();

  factory AtividadeSala([void updates(AtividadeSalaBuilder b)]) = _$AtividadeSala;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AtividadeSalaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AtividadeSala> get serializer => _$AtividadeSalaSerializer();
}

class _$AtividadeSalaSerializer implements PrimitiveSerializer<AtividadeSala> {
  @override
  final Iterable<Type> types = const [AtividadeSala, _$AtividadeSala];

  @override
  final String wireName = r'AtividadeSala';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AtividadeSala object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'uso';
    yield serializers.serialize(
      object.uso,
      specifiedType: const FullType(AtividadeSalaUsoEnum),
    );
    yield r'inicio';
    yield serializers.serialize(
      object.inicio,
      specifiedType: const FullType(Date),
    );
    yield r'dias';
    yield serializers.serialize(
      object.dias,
      specifiedType: const FullType(BuiltList, [FullType(AtividadeDia)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AtividadeSala object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AtividadeSalaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'uso':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AtividadeSalaUsoEnum),
          ) as AtividadeSalaUsoEnum;
          result.uso = valueDes;
          break;
        case r'inicio':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.inicio = valueDes;
          break;
        case r'dias':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AtividadeDia)]),
          ) as BuiltList<AtividadeDia>;
          result.dias.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AtividadeSala deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AtividadeSalaBuilder();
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

class AtividadeSalaUsoEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'diario')
  static const AtividadeSalaUsoEnum diario = _$atividadeSalaUsoEnum_diario;
  @BuiltValueEnumConst(wireName: r'eventual')
  static const AtividadeSalaUsoEnum eventual = _$atividadeSalaUsoEnum_eventual;

  static Serializer<AtividadeSalaUsoEnum> get serializer => _$atividadeSalaUsoEnumSerializer;

  const AtividadeSalaUsoEnum._(String name): super(name);

  static BuiltSet<AtividadeSalaUsoEnum> get values => _$atividadeSalaUsoEnumValues;
  static AtividadeSalaUsoEnum valueOf(String name) => _$atividadeSalaUsoEnumValueOf(name);
}

