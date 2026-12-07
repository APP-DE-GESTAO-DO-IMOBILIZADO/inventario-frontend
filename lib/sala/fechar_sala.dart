import 'package:inventario_api/inventario_api.dart';

import '../api/conversoes.dart';
import '../inventarios/dados.dart';

const _motivoNaoRegistrada =
    'Sugestão não registrada: ficou fora do inventário da sala.';
const _motivoAlemDaSugestao = 'Bem registrado além do que foi sugerido.';

/// Quantos bens de cada categoria estão registrados na sala.
Map<String, int> bensPorCategoria(EstadoSala estado) {
  final total = <String, int>{};
  for (final bem in estado.leituras) {
    total[bem.categoria] = (total[bem.categoria] ?? 0) + 1;
  }
  return total;
}

/// Bens registrados que não apareceram no vídeo: {categoria: quantos faltaram}.
Map<String, int> faltaramNoVideo(EstadoSala estado, AnaliseSaida analise) {
  final visto = analise.contagem?.toMap() ?? const <String, int>{};
  return {
    for (final e in bensPorCategoria(estado).entries)
      if (e.value > (visto[e.key] ?? 0)) e.key: e.value - (visto[e.key] ?? 0),
  };
}

/// Tudo o que está registrado apareceu no vídeo (e há pelo menos um bem).
bool tudoConferido(EstadoSala estado, AnaliseSaida? analise) =>
    analise != null &&
    analise.situacao == AnaliseSaidaSituacaoEnum.concluida &&
    estado.leituras.isNotEmpty &&
    faltaramNoVideo(estado, analise).isEmpty;

/// Fecha a sala com os bens registrados: a contagem passa a ser igual a eles
/// (cada diferença com o motivo) e a sala é fechada. Lança erro da API.
Future<void> fecharComOsBens(
  InventarioApi api,
  ChaveSala chave,
  EstadoSala estado,
  AnaliseSaida? analise,
) async {
  final campo = api.getCampoApi();
  final registrados = bensPorCategoria(estado);
  final contagem = estado.contagem;
  if (contagem == null) {
    // Primeira contagem da sala: o que foi registrado é o que vale.
    final sugerido = analise?.contagem?.toMap();
    final Dados corpo;
    if (analise != null && sugerido != null) {
      final categorias = {...sugerido.keys, ...registrados.keys};
      corpo = corpoContagemRevisada(
        analiseId: analise.id,
        contagem: {for (final c in categorias) c: registrados[c] ?? 0},
        confirmadas: categorias,
        motivos: {
          for (final c in categorias)
            if ((registrados[c] ?? 0) != (sugerido[c] ?? 0))
              c: (registrados[c] ?? 0) > (sugerido[c] ?? 0)
                  ? _motivoAlemDaSugestao
                  : _motivoNaoRegistrada,
        },
      );
    } else {
      corpo = corpoContagemManual(registrados);
    }
    await campo
        .registrarContagemV1InventariosInventarioIdSalasSalaIdContagemPost(
          inventarioId: chave.inventarioId,
          salaId: chave.salaId,
          dados: corpo,
        );
  } else {
    // A contagem sobe ou desce até ficar igual ao que está registrado.
    final categorias = {...contagem.contagem.keys, ...registrados.keys};
    for (final c in categorias) {
      final atual = contagem.contagem[c] ?? 0;
      final alvo = registrados[c] ?? 0;
      if (atual == alvo) continue;
      await campo
          .ajustarV1InventariosInventarioIdSalasSalaIdContagemAjustesPost(
            inventarioId: chave.inventarioId,
            salaId: chave.salaId,
            ajusteContagem: AjusteContagem(
              (b) => b
                ..categoria = enumDoTexto<AjusteContagemCategoriaEnum>(c)
                ..quantidade = alvo
                ..motivo = alvo > atual
                    ? _motivoAlemDaSugestao
                    : _motivoNaoRegistrada,
            ),
          );
    }
  }
  await campo.fecharV1InventariosInventarioIdSalasSalaIdFecharPost(
    inventarioId: chave.inventarioId,
    salaId: chave.salaId,
    fecharSala: FecharSala(),
  );
}
