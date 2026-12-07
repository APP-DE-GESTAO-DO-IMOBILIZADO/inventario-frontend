//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:inventario_api/src/model/date.dart';
import 'package:inventario_api/src/model/atividade_usuario.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'atividade_dia.g.dart';

/// Um dia em que a sala foi mexida. 'usuarios' só vem para admin e gestor.
///
/// Properties:
/// * [dia] 
/// * [registros] 
/// * [usuarios] 
@BuiltValue()
abstract class AtividadeDia implements Built<AtividadeDia, AtividadeDiaBuilder> {
  @BuiltValueField(wireName: r'dia')
  Date get dia;

  @BuiltValueField(wireName: r'registros')
  int get registros;

  @BuiltValueField(wireName: r'usuarios')
  BuiltList<AtividadeUsuario> get usuarios;

  AtividadeDia._();

  factory AtividadeDia([void updates(AtividadeDiaBuilder b)]) = _$AtividadeDia;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AtividadeDiaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AtividadeDia> get serializer => _$AtividadeDiaSerializer();
}

class _$AtividadeDiaSerializer implements PrimitiveSerializer<AtividadeDia> {
  @override
  final Iterable<Type> types = const [AtividadeDia, _$AtividadeDia];

  @override
  final String wireName = r'AtividadeDia';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AtividadeDia object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'dia';
    yield serializers.serialize(
      object.dia,
      specifiedType: const FullType(Date),
    );
    yield r'registros';
    yield serializers.serialize(
      object.registros,
      specifiedType: const FullType(int),
    );
    yield r'usuarios';
    yield serializers.serialize(
      object.usuarios,
      specifiedType: const FullType(BuiltList, [FullType(AtividadeUsuario)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AtividadeDia object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AtividadeDiaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'dia':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.dia = valueDes;
          break;
        case r'registros':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.registros = valueDes;
          break;
        case r'usuarios':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AtividadeUsuario)]),
          ) as BuiltList<AtividadeUsuario>;
          result.usuarios.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AtividadeDia deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AtividadeDiaBuilder();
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

