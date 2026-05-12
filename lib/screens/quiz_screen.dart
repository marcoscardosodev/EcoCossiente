import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen>
    with SingleTickerProviderStateMixin {
  int perguntaAtual = 0;
  int pontuacao = 0;
  bool quizFinalizado = false;

  late AnimationController controller;
  late Animation<double> escala;

  final List<Map<String, dynamic>> erros = [];

  final List<Map<String, dynamic>> perguntas = [
    {
      "pergunta": "O que é um ecossistema?",
      "opcoes": [
        "Apenas um conjunto de animais",
        "A relação entre seres vivos e o ambiente",
        "Somente uma floresta",
        "Um tipo de planta"
      ],
      "resposta": 1,
      "explicacao":
      "Um ecossistema é formado pelos seres vivos e pelos elementos do ambiente, como água, solo, ar, luz e temperatura. Todos esses elementos se relacionam e mantêm o equilíbrio natural.",
    },
    {
      "pergunta": "Qual ação prejudica diretamente a biodiversidade?",
      "opcoes": [
        "Plantar árvores",
        "Separar o lixo",
        "Desmatar áreas naturais",
        "Economizar água"
      ],
      "resposta": 2,
      "explicacao":
      "O desmatamento destrói habitats naturais, reduz abrigo e alimento para os animais e pode levar espécies à extinção.",
    },
    {
      "pergunta": "Por que as plantas são importantes?",
      "opcoes": [
        "Apenas para decoração",
        "Produzem oxigênio e ajudam no equilíbrio ambiental",
        "Porque não precisam de água",
        "Porque substituem os animais"
      ],
      "resposta": 1,
      "explicacao":
      "As plantas produzem oxigênio, ajudam a proteger o solo, regulam a temperatura, participam do ciclo da água e servem de alimento e abrigo para diversos seres vivos.",
    },
    {
      "pergunta": "Qual é uma consequência da poluição dos oceanos?",
      "opcoes": [
        "Aumento da vida marinha",
        "Água mais limpa",
        "Morte de animais marinhos",
        "Mais equilíbrio natural"
      ],
      "resposta": 2,
      "explicacao":
      "A poluição dos oceanos pode intoxicar animais, causar ingestão de plástico, destruir habitats e prejudicar toda a cadeia alimentar marinha.",
    },
    {
      "pergunta": "O que significa sustentabilidade?",
      "opcoes": [
        "Usar recursos naturais de forma consciente",
        "Consumir sem limites",
        "Desmatar para construir mais",
        "Ignorar problemas ambientais"
      ],
      "resposta": 0,
      "explicacao":
      "Sustentabilidade é usar os recursos naturais com responsabilidade, pensando nas necessidades atuais sem prejudicar as futuras gerações.",
    },
    {
      "pergunta": "O que pode acontecer após queimadas frequentes?",
      "opcoes": [
        "Melhora imediata do solo",
        "Aumento da biodiversidade",
        "Perda de vegetação e morte de animais",
        "Mais água disponível no ambiente"
      ],
      "resposta": 2,
      "explicacao":
      "Queimadas frequentes destroem plantas, matam ou expulsam animais, empobrecem o solo e aumentam a poluição do ar.",
    },
    {
      "pergunta": "Qual atitude ajuda a reduzir o lixo plástico?",
      "opcoes": [
        "Usar copos descartáveis todos os dias",
        "Utilizar garrafa reutilizável",
        "Jogar plástico em rios",
        "Misturar todo lixo"
      ],
      "resposta": 1,
      "explicacao":
      "Usar garrafa reutilizável diminui o consumo de plástico descartável e reduz a quantidade de resíduos jogados no ambiente.",
    },
    {
      "pergunta": "Por que a biodiversidade é importante?",
      "opcoes": [
        "Porque deixa todos os animais iguais",
        "Porque mantém o equilíbrio dos ecossistemas",
        "Porque elimina as plantas",
        "Porque impede a existência de microrganismos"
      ],
      "resposta": 1,
      "explicacao":
      "A biodiversidade mantém o equilíbrio dos ecossistemas, pois cada espécie possui uma função, como polinizar, dispersar sementes, decompor matéria orgânica ou controlar populações.",
    },
    {
      "pergunta": "Qual é um exemplo de descarte correto?",
      "opcoes": [
        "Jogar óleo usado na pia",
        "Descartar pilhas em lixo comum",
        "Levar eletrônicos a pontos de coleta",
        "Queimar lixo no quintal"
      ],
      "resposta": 2,
      "explicacao":
      "Eletrônicos devem ser levados a pontos de coleta porque possuem componentes que podem contaminar o solo e a água se forem descartados incorretamente.",
    },
    {
      "pergunta": "Como a tecnologia pode ajudar o meio ambiente?",
      "opcoes": [
        "Aumentando o desperdício",
        "Espalhando desinformação",
        "Conscientizando pessoas e simulando impactos",
        "Substituindo totalmente a natureza"
      ],
      "resposta": 2,
      "explicacao":
      "A tecnologia pode ajudar por meio de aplicativos educativos, simulações, alertas, divulgação de informações e incentivo a hábitos sustentáveis.",
    },
  ];

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    escala = CurvedAnimation(
      parent: controller,
      curve: Curves.elasticOut,
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void responder(int indiceSelecionado) {
    final pergunta = perguntas[perguntaAtual];
    final int respostaCorreta = pergunta["resposta"];

    if (indiceSelecionado == respostaCorreta) {
      pontuacao++;
    } else {
      erros.add({
        "pergunta": pergunta["pergunta"],
        "respostaUsuario": pergunta["opcoes"][indiceSelecionado],
        "respostaCorreta": pergunta["opcoes"][respostaCorreta],
        "explicacao": pergunta["explicacao"],
      });
    }

    if (perguntaAtual < perguntas.length - 1) {
      setState(() {
        perguntaAtual++;
      });
    } else {
      setState(() {
        quizFinalizado = true;
      });
      controller.forward(from: 0);
    }
  }

  void reiniciarQuiz() {
    setState(() {
      perguntaAtual = 0;
      pontuacao = 0;
      quizFinalizado = false;
      erros.clear();
    });
    controller.reset();
  }

  double porcentagemAcertos() {
    return pontuacao / perguntas.length;
  }

  String emojiResultado() {
    final porcentagem = porcentagemAcertos();

    if (porcentagem >= 0.9) return "🏆";
    if (porcentagem >= 0.7) return "🌎";
    if (porcentagem >= 0.5) return "🌱";
    return "📚";
  }

  String tituloResultado() {
    final porcentagem = porcentagemAcertos();

    if (porcentagem >= 0.9) return "Excelente!";
    if (porcentagem >= 0.7) return "Muito bom!";
    if (porcentagem >= 0.5) return "Bom começo!";
    return "Continue aprendendo!";
  }

  String mensagemResultado() {
    final porcentagem = porcentagemAcertos();

    if (porcentagem >= 0.9) {
      return "Você demonstrou ótimo conhecimento sobre ecossistemas, biodiversidade e sustentabilidade.";
    } else if (porcentagem >= 0.7) {
      return "Você está no caminho certo para ser uma pessoa mais EcoConsciente.";
    } else if (porcentagem >= 0.5) {
      return "Você já sabe conceitos importantes, mas ainda pode revisar alguns temas.";
    } else {
      return "Continue estudando a tela Aprender e tente novamente para melhorar sua pontuação.";
    }
  }

  Widget cardErro(Map<String, dynamic> erro, int index) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 9),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.all(14),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        leading: CircleAvatar(
          backgroundColor: Colors.red.shade100,
          child: Text(
            "${index + 1}",
            style: const TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          erro["pergunta"],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: const Text(
          "Toque para ver a explicação",
          style: TextStyle(color: Colors.black54),
        ),
        children: [
          infoResposta(
            titulo: "Sua resposta",
            texto: erro["respostaUsuario"],
            cor: Colors.red,
            icone: Icons.close,
          ),
          infoResposta(
            titulo: "Resposta correta",
            texto: erro["respostaCorreta"],
            cor: Colors.green,
            icone: Icons.check,
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.green),
            ),
            child: Text(
              "Explicação: ${erro["explicacao"]}",
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontSize: 15.5,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget infoResposta({
    required String titulo,
    required String texto,
    required Color cor,
    required IconData icone,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icone, color: cor),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 15.5,
                  height: 1.35,
                ),
                children: [
                  TextSpan(
                    text: "$titulo: ",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: cor,
                    ),
                  ),
                  TextSpan(text: texto),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget telaResultado() {
    final double desempenho = porcentagemAcertos();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ScaleTransition(
          scale: escala,
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Text(
                    emojiResultado(),
                    style: const TextStyle(fontSize: 70),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    tituloResultado(),
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    "Você acertou $pontuacao de ${perguntas.length} perguntas",
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 18),
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: desempenho),
                    duration: const Duration(milliseconds: 1200),
                    curve: Curves.easeOut,
                    builder: (context, value, child) {
                      return Column(
                        children: [
                          LinearProgressIndicator(
                            value: value,
                            minHeight: 14,
                            borderRadius: BorderRadius.circular(20),
                            backgroundColor: Colors.grey.shade300,
                            color: value >= 0.7 ? Colors.green : Colors.orange,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "${(value * 100).toStringAsFixed(0)}% de aproveitamento",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 18),
                  Text(
                    mensagemResultado(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 17,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 25),
                  ElevatedButton.icon(
                    onPressed: reiniciarQuiz,
                    icon: const Icon(Icons.replay),
                    label: const Text(
                      "Refazer Quiz",
                      style: TextStyle(fontSize: 17),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        if (erros.isEmpty)
          Card(
            elevation: 5,
            color: const Color(0xFFDFF5E1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Padding(
              padding: EdgeInsets.all(18),
              child: Text(
                "🎉 Parabéns! Você não errou nenhuma pergunta. Isso mostra que você compreendeu muito bem os conteúdos ambientais do app.",
                textAlign: TextAlign.justify,
                style: TextStyle(
                  fontSize: 17,
                  height: 1.45,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          )
        else ...[
          const Text(
            "Perguntas que você errou",
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "Veja abaixo a explicação para entender melhor cada resposta.",
            style: TextStyle(
              fontSize: 15,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 10),
          ...List.generate(
            erros.length,
                (index) => cardErro(erros[index], index),
          ),
        ],
      ],
    );
  }

  Widget telaPergunta() {
    final pergunta = perguntas[perguntaAtual];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          "Pergunta ${perguntaAtual + 1} de ${perguntas.length}",
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: (perguntaAtual + 1) / perguntas.length,
          minHeight: 10,
          borderRadius: BorderRadius.circular(20),
          backgroundColor: Colors.grey.shade300,
          color: Colors.green,
        ),
        const SizedBox(height: 25),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 450),
          transitionBuilder: (child, animation) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.2, 0),
                end: Offset.zero,
              ).animate(animation),
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          child: Column(
            key: ValueKey(perguntaAtual),
            children: [
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Text(
                    pergunta["pergunta"],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ...List.generate(
                pergunta["opcoes"].length,
                    (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    child: ElevatedButton(
                      onPressed: () => responder(index),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.green.shade800,
                        minimumSize: const Size(double.infinity, 58),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: const BorderSide(
                            color: Colors.green,
                            width: 2,
                          ),
                        ),
                      ),
                      child: Text(
                        pergunta["opcoes"][index],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Quiz EcoConsciente"),
      ),
      body: quizFinalizado ? telaResultado() : telaPergunta(),
    );
  }
}