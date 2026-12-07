//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'andamento_empresa.g.dart';

/// Salas fechadas sobre o total, nos inventários abertos da empresa (ou no mais recente, se todos já foram concluídos). inventarios = 0: a empresa não tem inventário.
///
/// Properties:
/// * [empresaId] 
/// * [inventarios] 
/// * [salas] 
/// * [fechadas] 
@BuiltValue()
abstract class AndamentoEmpresa implements Built<AndamentoEmpresa, AndamentoEmpresaBuilder> {
  @BuiltValueField(wireName: r'empresa_id')
  String get empresaId;

  @BuiltValueField(wireName: r'inventarios')
  int get inventarios;

  @BuiltValueField(wireName: r'salas')
  int get salas;

  @BuiltValueField(wireName: r'fechadas')
  int get fechadas;

  AndamentoEmpresa._();

  factory AndamentoEmpresa([void updates(AndamentoEmpresaBuilder b)]) = _$AndamentoEmpresa;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AndamentoEmpresaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AndamentoEmpresa> get serializer => _$AndamentoEmpresaSerializer();
}

class _$AndamentoEmpresaSerializer implements PrimitiveSerializer<AndamentoEmpresa> {
  @override
  final Iterable<Type> types = const [AndamentoEmpresa, _$AndamentoEmpresa];

  @override
  final String wireName = r'AndamentoEmpresa';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AndamentoEmpresa object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'empresa_id';
    yield serializers.serialize(
      object.empresaId,
      specifiedType: const FullType(String),
    );
    yield r'inventarios';
    yield serializers.serialize(
      object.inventarios,
      specifiedType: const FullType(int),
    );
    yield r'salas';
    yield serializers.serialize(
      object.salas,
      specifiedType: const FullType(int),
    );
    yield r'fechadas';
    yield serializers.serialize(
      object.fechadas,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AndamentoEmpresa object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AndamentoEmpresaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'empresa_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.empresaId = valueDes;
          break;
        case r'inventarios':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.inventarios = valueDes;
          break;
        case r'salas':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.salas = valueDes;
          break;
        case r'fechadas':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.fechadas = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AndamentoEmpresa deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AndamentoEmpresaBuilder();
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

