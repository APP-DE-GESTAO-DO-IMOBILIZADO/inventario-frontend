//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:inventario_api/src/model/ajuste_historico.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contagem_vigente.g.dart';

/// ContagemVigente
///
/// Properties:
/// * [versao] 
/// * [origem] 
/// * [sugestaoIa] 
/// * [contagem] 
/// * [confirmadas] 
/// * [historico] 
@BuiltValue()
abstract class ContagemVigente implements Built<ContagemVigente, ContagemVigenteBuilder> {
  @BuiltValueField(wireName: r'versao')
  int get versao;

  @BuiltValueField(wireName: r'origem')
  ContagemVigenteOrigemEnum get origem;
  // enum origemEnum {  manual,  ia,  };

  @BuiltValueField(wireName: r'sugestao_ia')
  BuiltMap<String, int> get sugestaoIa;

  @BuiltValueField(wireName: r'contagem')
  BuiltMap<String, int> get contagem;

  @BuiltValueField(wireName: r'confirmadas')
  BuiltList<String> get confirmadas;

  @BuiltValueField(wireName: r'historico')
  BuiltList<AjusteHistorico> get historico;

  ContagemVigente._();

  factory ContagemVigente([void updates(ContagemVigenteBuilder b)]) = _$ContagemVigente;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContagemVigenteBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContagemVigente> get serializer => _$ContagemVigenteSerializer();
}

class _$ContagemVigenteSerializer implements PrimitiveSerializer<ContagemVigente> {
  @override
  final Iterable<Type> types = const [ContagemVigente, _$ContagemVigente];

  @override
  final String wireName = r'ContagemVigente';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContagemVigente object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'versao';
    yield serializers.serialize(
      object.versao,
      specifiedType: const FullType(int),
    );
    yield r'origem';
    yield serializers.serialize(
      object.origem,
      specifiedType: const FullType(ContagemVigenteOrigemEnum),
    );
    yield r'sugestao_ia';
    yield serializers.serialize(
      object.sugestaoIa,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
    );
    yield r'contagem';
    yield serializers.serialize(
      object.contagem,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
    );
    yield r'confirmadas';
    yield serializers.serialize(
      object.confirmadas,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'historico';
    yield serializers.serialize(
      object.historico,
      specifiedType: const FullType(BuiltList, [FullType(AjusteHistorico)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContagemVigente object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContagemVigenteBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'versao':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.versao = valueDes;
          break;
        case r'origem':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ContagemVigenteOrigemEnum),
          ) as ContagemVigenteOrigemEnum;
          result.origem = valueDes;
          break;
        case r'sugestao_ia':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
          ) as BuiltMap<String, int>;
          result.sugestaoIa.replace(valueDes);
          break;
        case r'contagem':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
          ) as BuiltMap<String, int>;
          result.contagem.replace(valueDes);
          break;
        case r'confirmadas':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.confirmadas.replace(valueDes);
          break;
        case r'historico':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AjusteHistorico)]),
          ) as BuiltList<AjusteHistorico>;
          result.historico.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContagemVigente deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContagemVigenteBuilder();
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

class ContagemVigenteOrigemEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'manual')
  static const ContagemVigenteOrigemEnum manual = _$contagemVigenteOrigemEnum_manual;
  @BuiltValueEnumConst(wireName: r'ia')
  static const ContagemVigenteOrigemEnum ia = _$contagemVigenteOrigemEnum_ia;

  static Serializer<ContagemVigenteOrigemEnum> get serializer => _$contagemVigenteOrigemEnumSerializer;

  const ContagemVigenteOrigemEnum._(String name): super(name);

  static BuiltSet<ContagemVigenteOrigemEnum> get values => _$contagemVigenteOrigemEnumValues;
  static ContagemVigenteOrigemEnum valueOf(String name) => _$contagemVigenteOrigemEnumValueOf(name);
}

