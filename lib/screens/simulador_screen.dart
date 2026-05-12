import 'package:flutter/material.dart';

class SimuladorScreen extends StatefulWidget {
  const SimuladorScreen({super.key});

  @override
  State<SimuladorScreen> createState() => _SimuladorScreenState();
}

class _SimuladorScreenState extends State<SimuladorScreen> {
  String impactoSelecionado = "Desmatamento";
  bool impactoAplicado = false;
  double intensidade = 0.5;

  void selecionarImpacto(String impacto) {
    setState(() {
      impactoSelecionado = impacto;
      impactoAplicado = false;
      intensidade = 0.5;
    });
  }

  void aplicarImpacto() {
    setState(() {
      impactoAplicado = !impactoAplicado;
    });
  }

  double calcularValor(double valorSaudavel, double valorCritico) {
    if (!impactoAplicado) return valorSaudavel;
    return valorSaudavel - ((valorSaudavel - valorCritico) * intensidade);
  }

  String nivelImpacto() {
    if (!impactoAplicado) return "Ecossistema saudável";
    if (intensidade < 0.34) return "Impacto leve";
    if (intensidade < 0.67) return "Impacto moderado";
    return "Impacto severo";
  }

  Color corNivel() {
    if (!impactoAplicado) return Colors.green;
    if (intensidade < 0.34) return Colors.orange;
    if (intensidade < 0.67) return Colors.deepOrange;
    return Colors.red;
  }

  Map<String, dynamic> dadosImpacto() {
    if (impactoSelecionado == "Poluição") {
      return {
        "emojiAntes": "🌊🐠🐢🌿",
        "emojiLeve": "🌊🐠🗑️",
        "emojiMedio": "🌫️🗑️🐢",
        "emojiSevero": "☠️🗑️🐟💀",
        "tituloAntes": "Ambiente aquático saudável",
        "tituloDepois": "Ambiente contaminado",
        "descricaoAntes":
        "A água permanece limpa, os peixes encontram alimento, as tartarugas conseguem se deslocar e o ecossistema aquático mantém seu equilíbrio natural.",
        "descricaoDepois":
        "Com a poluição, resíduos como plástico, óleo e produtos químicos chegam aos rios e oceanos. Isso afeta a qualidade da água, prejudica a respiração dos organismos e pode causar morte de animais marinhos.",
        "saudeAntes": 0.95,
        "saudeCritica": 0.20,
        "biodiversidadeAntes": 0.90,
        "biodiversidadeCritica": 0.25,
        "climaAntes": 0.85,
        "climaCritico": 0.40,
        "leve": [
          "Pequena quantidade de lixo começa a aparecer na água.",
          "Alguns animais podem confundir resíduos com alimento.",
          "A qualidade da água começa a diminuir.",
        ],
        "medio": [
          "A presença de plástico e resíduos se torna frequente.",
          "Peixes, tartarugas e aves começam a ser afetados.",
          "A cadeia alimentar marinha sofre desequilíbrio.",
        ],
        "severo": [
          "A água fica altamente contaminada.",
          "Animais podem morrer intoxicados ou presos em resíduos.",
          "O ecossistema perde grande parte da sua biodiversidade.",
        ],
        "dadoReal":
        "Segundo o PNUMA/ONU, cerca de 11 milhões de toneladas de resíduos plásticos chegam aos oceanos todos os anos.",
        "comoEvitar": [
          "Reduzir o uso de plástico descartável.",
          "Separar corretamente o lixo reciclável.",
          "Não jogar óleo, lixo ou produtos químicos em rios, bueiros e praias.",
          "Participar de ações de limpeza em praças, rios e praias.",
        ],
      };
    }

    if (impactoSelecionado == "Queimadas") {
      return {
        "emojiAntes": "🌾🦜🌱🐾",
        "emojiLeve": "🌾🔥🐾",
        "emojiMedio": "🔥🌫️🪵",
        "emojiSevero": "🔥💀🌫️🪵",
        "tituloAntes": "Vegetação preservada",
        "tituloDepois": "Área afetada por queimadas",
        "descricaoAntes":
        "A vegetação protege o solo, oferece alimento e abrigo para animais e mantém a umidade e o equilíbrio natural do ambiente.",
        "descricaoDepois":
        "Com as queimadas, plantas são destruídas, animais fogem ou morrem, o solo perde nutrientes e a fumaça prejudica a saúde das pessoas e o equilíbrio climático.",
        "saudeAntes": 0.92,
        "saudeCritica": 0.18,
        "biodiversidadeAntes": 0.88,
        "biodiversidadeCritica": 0.15,
        "climaAntes": 0.86,
        "climaCritico": 0.25,
        "leve": [
          "Pequenos focos de fogo atingem parte da vegetação.",
          "Animais começam a fugir da área.",
          "O solo perde parte da cobertura vegetal.",
        ],
        "medio": [
          "A queimada destrói uma área maior da vegetação.",
          "Muitos animais perdem abrigo e alimento.",
          "A fumaça aumenta e a temperatura local sobe.",
        ],
        "severo": [
          "Grande parte da vegetação é destruída.",
          "Animais morrem ou desaparecem da região.",
          "O solo fica empobrecido e mais vulnerável à erosão.",
        ],
        "dadoReal":
        "Segundo o MapBiomas, mais de 30,8 milhões de hectares foram queimados no Brasil em 2024.",
        "comoEvitar": [
          "Não colocar fogo em lixo, terrenos ou áreas de vegetação.",
          "Denunciar focos de incêndio e queimadas ilegais.",
          "Evitar soltar balões, pois eles podem causar grandes incêndios.",
          "Apoiar campanhas de prevenção durante períodos de seca.",
        ],
      };
    }

    return {
      "emojiAntes": "🌳🐆🦜🌿",
      "emojiLeve": "🌳🪓🐾",
      "emojiMedio": "🪓🌡️🐾",
      "emojiSevero": "🪵🌡️💨💀",
      "tituloAntes": "Floresta equilibrada",
      "tituloDepois": "Área afetada pelo desmatamento",
      "descricaoAntes":
      "A floresta abriga animais, plantas, fungos e microrganismos. As árvores ajudam a controlar a temperatura, proteger o solo e manter o ciclo da água.",
      "descricaoDepois":
      "Com o desmatamento, árvores são removidas, animais perdem abrigo e alimento, o solo fica exposto e o equilíbrio do ecossistema é comprometido.",
      "saudeAntes": 0.95,
      "saudeCritica": 0.22,
      "biodiversidadeAntes": 0.92,
      "biodiversidadeCritica": 0.28,
      "climaAntes": 0.88,
      "climaCritico": 0.35,
      "leve": [
        "Algumas árvores são retiradas.",
        "Parte dos animais perde abrigo.",
        "O solo começa a ficar mais exposto.",
      ],
      "medio": [
        "A perda de árvores aumenta bastante.",
        "Muitas espécies precisam fugir da área.",
        "A temperatura local começa a subir.",
      ],
      "severo": [
        "Grande parte da vegetação desaparece.",
        "Animais deixam de encontrar alimento e abrigo.",
        "O solo sofre erosão e a biodiversidade cai drasticamente.",
      ],
      "dadoReal":
      "Em 2024, o INPE/MMA registrou 6.288 km² de desmatamento na Amazônia e 8.174,17 km² de supressão de vegetação nativa no Cerrado.",
      "comoEvitar": [
        "Valorizar produtos de origem sustentável.",
        "Apoiar projetos de reflorestamento e preservação.",
        "Evitar madeira e produtos sem origem comprovada.",
        "Denunciar desmatamento ilegal e queimadas em áreas protegidas.",
      ],
    };
  }

  String emojiAtual(Map<String, dynamic> dados) {
    if (!impactoAplicado) return dados["emojiAntes"];
    if (intensidade < 0.34) return dados["emojiLeve"];
    if (intensidade < 0.67) return dados["emojiMedio"];
    return dados["emojiSevero"];
  }

  List<String> consequenciasAtuais(Map<String, dynamic> dados) {
    if (!impactoAplicado) {
      return [
        "O ecossistema está equilibrado.",
        "Animais encontram abrigo e alimento.",
        "Plantas, solo, água e clima trabalham em harmonia.",
      ];
    }

    if (intensidade < 0.34) return List<String>.from(dados["leve"]);
    if (intensidade < 0.67) return List<String>.from(dados["medio"]);
    return List<String>.from(dados["severo"]);
  }

  Widget botaoImpacto(String titulo, IconData icone) {
    final bool selecionado = impactoSelecionado == titulo;

    return Expanded(
      child: GestureDetector(
        onTap: () => selecionarImpacto(titulo),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: selecionado ? Colors.green : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.green, width: 2),
            boxShadow: selecionado
                ? [
              BoxShadow(
                color: Colors.green.withOpacity(0.35),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ]
                : [],
          ),
          child: Column(
            children: [
              Icon(
                icone,
                color: selecionado ? Colors.white : Colors.green,
                size: 30,
              ),
              const SizedBox(height: 6),
              Text(
                titulo,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: selecionado ? Colors.white : Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget barraIndicador(String titulo, double valor, IconData icone) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icone, size: 20, color: Colors.green),
              const SizedBox(width: 6),
              Text(
                titulo,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 6),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: valor),
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return LinearProgressIndicator(
                value: value,
                minHeight: 12,
                borderRadius: BorderRadius.circular(20),
                backgroundColor: Colors.grey.shade300,
                color: value > 0.65
                    ? Colors.green
                    : value > 0.35
                    ? Colors.orange
                    : Colors.red,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget cardCenario(Map<String, dynamic> dados) {
    final String emoji = emojiAtual(dados);

    final String titulo =
    impactoAplicado ? dados["tituloDepois"] : dados["tituloAntes"];

    final String descricao =
    impactoAplicado ? dados["descricaoDepois"] : dados["descricaoAntes"];

    final double saude = calcularValor(
      dados["saudeAntes"],
      dados["saudeCritica"],
    );

    final double biodiversidade = calcularValor(
      dados["biodiversidadeAntes"],
      dados["biodiversidadeCritica"],
    );

    final double clima = calcularValor(
      dados["climaAntes"],
      dados["climaCritico"],
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: impactoAplicado
            ? Color.lerp(
          const Color(0xFFFFF8E1),
          const Color(0xFFFFCDD2),
          intensidade,
        )
            : const Color(0xFFDFF5E1),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: impactoAplicado ? corNivel() : Colors.green,
          width: 2,
        ),
      ),
      child: Column(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 600),
            transitionBuilder: (child, animation) {
              return ScaleTransition(
                scale: animation,
                child: FadeTransition(
                  opacity: animation,
                  child: child,
                ),
              );
            },
            child: Text(
              emoji,
              key: ValueKey(emoji),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 58),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: corNivel().withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: corNivel()),
            ),
            child: Text(
              nivelImpacto(),
              style: TextStyle(
                color: corNivel(),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            titulo,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            descricao,
            textAlign: TextAlign.justify,
            style: const TextStyle(fontSize: 16, height: 1.45),
          ),
          const SizedBox(height: 20),
          barraIndicador("Saúde do ecossistema", saude, Icons.favorite),
          barraIndicador("Biodiversidade", biodiversidade, Icons.pets),
          barraIndicador("Equilíbrio climático", clima, Icons.wb_sunny),
        ],
      ),
    );
  }

  Widget controleIntensidade() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      margin: const EdgeInsets.only(top: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: impactoAplicado ? Colors.white : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: impactoAplicado ? Colors.green : Colors.grey,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Intensidade do impacto",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Slider(
            value: intensidade,
            min: 0.1,
            max: 1.0,
            divisions: 9,
            label: "${(intensidade * 100).toInt()}%",
            activeColor: corNivel(),
            onChanged: impactoAplicado
                ? (valor) {
              setState(() {
                intensidade = valor;
              });
            }
                : null,
          ),
          Text(
            impactoAplicado
                ? "Ajuste a intensidade para observar como o ecossistema piora ou se recupera parcialmente."
                : "Aplique o impacto para liberar o controle de intensidade.",
            style: const TextStyle(
              fontSize: 14.5,
              color: Colors.black54,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }

  Widget cardConsequencias(Map<String, dynamic> dados) {
    final consequencias = consequenciasAtuais(dados);

    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(top: 18),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "O que está acontecendo?",
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            ...consequencias.map(
                  (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(impactoAplicado ? "⚠️ " : "✅ "),
                    Expanded(
                      child: Text(
                        item,
                        style: const TextStyle(fontSize: 16, height: 1.35),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget cardComoEvitar(Map<String, dynamic> dados) {
    final List<String> acoes = List<String>.from(dados["comoEvitar"]);

    return Card(
      elevation: 4,
      color: const Color(0xFFE8F5E9),
      margin: const EdgeInsets.only(top: 18),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.volunteer_activism, color: Colors.green),
                SizedBox(width: 8),
                Text(
                  "Como evitar esse impacto?",
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...acoes.map(
                  (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("✅ "),
                    Expanded(
                      child: Text(
                        item,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget cardDadoReal(Map<String, dynamic> dados) {
    return Card(
      elevation: 4,
      color: const Color(0xFFE3F2FD),
      margin: const EdgeInsets.only(top: 18),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.public, color: Colors.blue),
                SizedBox(width: 8),
                Text(
                  "Impacto no mundo real",
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              dados["dadoReal"],
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontSize: 16,
                height: 1.45,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget cardEducativo() {
    return Card(
      elevation: 4,
      color: const Color(0xFFE8F5E9),
      margin: const EdgeInsets.only(top: 18, bottom: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Padding(
        padding: EdgeInsets.all(18),
        child: Text(
          "💡 Dica EcoConsciente: quanto maior a intensidade do impacto, menor é a saúde do ecossistema. A prevenção é sempre melhor do que tentar recuperar um ambiente já degradado.",
          textAlign: TextAlign.justify,
          style: TextStyle(
            fontSize: 16.5,
            height: 1.45,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dados = dadosImpacto();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Simulador de Impacto"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Simule como uma ação humana pode transformar um ecossistema.",
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              botaoImpacto("Desmatamento", Icons.forest),
              botaoImpacto("Poluição", Icons.delete),
              botaoImpacto("Queimadas", Icons.local_fire_department),
            ],
          ),
          const SizedBox(height: 22),
          cardCenario(dados),
          controleIntensidade(),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: aplicarImpacto,
            icon: Icon(
              impactoAplicado ? Icons.replay : Icons.warning,
            ),
            label: Text(
              impactoAplicado
                  ? "Restaurar ecossistema"
                  : "Aplicar impacto ambiental",
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 55),
              backgroundColor: impactoAplicado ? Colors.green : Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          cardConsequencias(dados),
          cardComoEvitar(dados),
          cardDadoReal(dados),
          cardEducativo(),
        ],
      ),
    );
  }
}