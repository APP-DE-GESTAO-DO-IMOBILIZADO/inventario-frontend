import 'package:flutter/material.dart';

/// Cores e formas do app. Azul da marca, fundo claro, cartões brancos com
/// borda fina e botões arredondados.
const corMarca = Color(0xFF1F4E79);
const corVerificada = Color(0xFF2E7D32);
const corAndamento = Color(0xFFB26A00);
const corAtencao = Color(0xFFC62828);
const corFundo = Color(0xFFF6F8FB);
const corBorda = Color(0xFFE4E9EF);

ThemeData temaDoApp() {
  final cores = ColorScheme.fromSeed(
    seedColor: corMarca,
    primary: corMarca,
    surface: corFundo,
  );
  final redondo = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
    side: const BorderSide(color: corBorda),
  );
  const alturaBotao = Size.fromHeight(48);
  return ThemeData(
    colorScheme: cores,
    scaffoldBackgroundColor: corFundo,
    appBarTheme: const AppBarTheme(
      backgroundColor: corFundo,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Color(0xFF1B232C),
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      shape: redondo,
      margin: const EdgeInsets.symmetric(vertical: 5),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: alturaBotao,
        shape: const StadiumBorder(),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: alturaBotao,
        shape: const StadiumBorder(),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    ),
    chipTheme: ChipThemeData(
      shape: const StadiumBorder(),
      side: const BorderSide(color: Color(0xFFC9D3DD)),
      backgroundColor: Colors.white,
      selectedColor: const Color(0xFFD6E4F2),
      showCheckmark: false,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      indicatorColor: const Color(0xFFD6E4F2),
      height: 66,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (s) => TextStyle(
          fontSize: 12,
          fontWeight: s.contains(WidgetState.selected)
              ? FontWeight.w700
              : FontWeight.w500,
        ),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: corMarca,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    dividerTheme: const DividerThemeData(color: corBorda, space: 1),
  );
}

/// Faixa colorida de aviso no alto de uma tela ("Somente consulta", "Sem
/// internet"...).
class Faixa extends StatelessWidget {
  const Faixa({
    super.key,
    required this.texto,
    required this.icone,
    required this.cor,
    required this.fundo,
  });

  const Faixa.somenteConsulta({super.key})
    : texto = 'Somente consulta. Você vê tudo, mas não altera nada.',
      icone = Icons.visibility_outlined,
      cor = const Color(0xFFC25E00),
      fundo = const Color(0xFFFFF1E6);

  final String texto;
  final IconData icone;
  final Color cor;
  final Color fundo;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: fundo,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icone, color: cor, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              texto,
              style: TextStyle(color: cor, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

/// Título pequeno em maiúsculas que separa partes de uma lista.
class TituloSecao extends StatelessWidget {
  const TituloSecao(this.texto, {super.key, this.direita});

  final String texto;
  final Widget? direita;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 16, 4, 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              texto.toUpperCase(),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: .6,
                color: Color(0xFF4A5562),
              ),
            ),
          ),
          ?direita,
        ],
      ),
    );
  }
}
