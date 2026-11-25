//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'linha_conciliacao_sala.g.dart';

/// LinhaConciliacaoSala
///
/// Properties:
/// * [categoria] 
/// * [contagem] 
/// * [registros] 
/// * [comPlaqueta] 
/// * [semPlaqueta] 
/// * [terceirosOuNaoPatrimoniados] 
/// * [diferenca] 
@BuiltValue()
abstract class LinhaConciliacaoSala implements Built<LinhaConciliacaoSala, LinhaConciliacaoSalaBuilder> {
  @BuiltValueField(wireName: r'categoria')
  String get categoria;

  @BuiltValueField(wireName: r'contagem')
  int get contagem;

  @BuiltValueField(wireName: r'registros')
  int get registros;

  @BuiltValueField(wireName: r'com_plaqueta')
  int get comPlaqueta;

  @BuiltValueField(wireName: r'sem_plaqueta')
  int get semPlaqueta;

  @BuiltValueField(wireName: r'terceiros_ou_nao_patrimoniados')
  int get terceirosOuNaoPatrimoniados;

  @BuiltValueField(wireName: r'diferenca')
  int get diferenca;

  LinhaConciliacaoSala._();

  factory LinhaConciliacaoSala([void updates(LinhaConciliacaoSalaBuilder b)]) = _$LinhaConciliacaoSala;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LinhaConciliacaoSalaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LinhaConciliacaoSala> get serializer => _$LinhaConciliacaoSalaSerializer();
}

class _$LinhaConciliacaoSalaSerializer implements PrimitiveSerializer<LinhaConciliacaoSala> {
  @override
  final Iterable<Type> types = const [LinhaConciliacaoSala, _$LinhaConciliacaoSala];

  @override
  final String wireName = r'LinhaConciliacaoSala';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LinhaConciliacaoSala object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'categoria';
    yield serializers.serialize(
      object.categoria,
      specifiedType: const FullType(String),
    );
    yield r'contagem';
    yield serializers.serialize(
      object.contagem,
      specifiedType: const FullType(int),
    );
    yield r'registros';
    yield serializers.serialize(
      object.registros,
      specifiedType: const FullType(int),
    );
    yield r'com_plaqueta';
    yield serializers.serialize(
      object.comPlaqueta,
      specifiedType: const FullType(int),
    );
    yield r'sem_plaqueta';
    yield serializers.serialize(
      object.semPlaqueta,
      specifiedType: const FullType(int),
    );
    yield r'terceiros_ou_nao_patrimoniados';
    yield serializers.serialize(
      object.terceirosOuNaoPatrimoniados,
      specifiedType: const FullType(int),
    );
    yield r'diferenca';
    yield serializers.serialize(
      object.diferenca,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LinhaConciliacaoSala object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LinhaConciliacaoSalaBuilder result,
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
        case r'contagem':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.contagem = valueDes;
          break;
        case r'registros':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.registros = valueDes;
          break;
        case r'com_plaqueta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.comPlaqueta = valueDes;
          break;
        case r'sem_plaqueta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.semPlaqueta = valueDes;
          break;
        case r'terceiros_ou_nao_patrimoniados':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.terceirosOuNaoPatrimoniados = valueDes;
          break;
        case r'diferenca':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.diferenca = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LinhaConciliacaoSala deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LinhaConciliacaoSalaBuilder();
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

