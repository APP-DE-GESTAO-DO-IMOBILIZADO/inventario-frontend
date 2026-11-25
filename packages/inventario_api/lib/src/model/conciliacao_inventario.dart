//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:inventario_api/src/model/alerta_saida.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'conciliacao_inventario.g.dart';

/// ConciliacaoInventario
///
/// Properties:
/// * [resumo] 
/// * [completo] 
/// * [salasSemInventario] 
/// * [alertas] 
@BuiltValue()
abstract class ConciliacaoInventario implements Built<ConciliacaoInventario, ConciliacaoInventarioBuilder> {
  @BuiltValueField(wireName: r'resumo')
  BuiltMap<String, int> get resumo;

  @BuiltValueField(wireName: r'completo')
  bool get completo;

  @BuiltValueField(wireName: r'salas_sem_inventario')
  BuiltList<String> get salasSemInventario;

  @BuiltValueField(wireName: r'alertas')
  BuiltList<AlertaSaida> get alertas;

  ConciliacaoInventario._();

  factory ConciliacaoInventario([void updates(ConciliacaoInventarioBuilder b)]) = _$ConciliacaoInventario;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConciliacaoInventarioBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConciliacaoInventario> get serializer => _$ConciliacaoInventarioSerializer();
}

class _$ConciliacaoInventarioSerializer implements PrimitiveSerializer<ConciliacaoInventario> {
  @override
  final Iterable<Type> types = const [ConciliacaoInventario, _$ConciliacaoInventario];

  @override
  final String wireName = r'ConciliacaoInventario';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConciliacaoInventario object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'resumo';
    yield serializers.serialize(
      object.resumo,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
    );
    yield r'completo';
    yield serializers.serialize(
      object.completo,
      specifiedType: const FullType(bool),
    );
    yield r'salas_sem_inventario';
    yield serializers.serialize(
      object.salasSemInventario,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'alertas';
    yield serializers.serialize(
      object.alertas,
      specifiedType: const FullType(BuiltList, [FullType(AlertaSaida)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ConciliacaoInventario object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConciliacaoInventarioBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'resumo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
          ) as BuiltMap<String, int>;
          result.resumo.replace(valueDes);
          break;
        case r'completo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.completo = valueDes;
          break;
        case r'salas_sem_inventario':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.salasSemInventario.replace(valueDes);
          break;
        case r'alertas':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AlertaSaida)]),
          ) as BuiltList<AlertaSaida>;
          result.alertas.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ConciliacaoInventario deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConciliacaoInventarioBuilder();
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

