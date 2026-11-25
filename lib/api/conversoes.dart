import 'package:built_value/serializer.dart';
import 'package:inventario_api/inventario_api.dart';
import 'package:one_of/any_of.dart';

/// Texto que vai na API para um valor de enum gerado (ex.: `nao_iniciada`).
/// O nome do enum em Dart pode ser diferente (`naoIniciada`).
String textoDoEnum<T>(T valor) =>
    standardSerializers.serialize(valor, specifiedType: FullType(T)) as String;

/// Valor do enum gerado a partir do texto da API.
T enumDoTexto<T>(String texto) =>
    standardSerializers.deserialize(texto, specifiedType: FullType(T)) as T;

/// Corpo de `POST .../contagem` para a contagem digitada (sem IA).
Dados corpoContagemManual(Map<String, int> contagem) {
  final manual = ContagemManual((b) => b..contagem.addAll(contagem));
  return Dados((b) => b..anyOf = AnyOf1<ContagemManual>(value: manual));
}

/// Corpo de `POST .../contagem` para a revisão da sugestão da IA.
Dados corpoContagemRevisada({
  required String analiseId,
  required Map<String, int> contagem,
  required Iterable<String> confirmadas,
  required Map<String, String> motivos,
}) {
  final revisada = ContagemRevisadaIA(
    (b) => b
      ..analiseId = analiseId
      ..contagem.addAll(contagem)
      ..confirmadas.addAll(
        confirmadas.map(enumDoTexto<ContagemRevisadaIAConfirmadasEnum>),
      )
      ..motivos.addAll(motivos),
  );
  return Dados((b) => b..anyOf = AnyOf1<ContagemRevisadaIA>(value: revisada));
}
