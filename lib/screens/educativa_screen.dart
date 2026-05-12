import 'package:flutter/material.dart';

class EducativaScreen extends StatelessWidget {
  const EducativaScreen({super.key});

  Widget cardEducativo({
    required String titulo,
    required String emoji,
    required String resumo,
    required List<String> topicos,
    required String exemplo,
    required String acao,
  }) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.all(14),
        childrenPadding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
        leading: Text(
          emoji,
          style: const TextStyle(fontSize: 34),
        ),
        title: Text(
          titulo,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            resumo,
            style: const TextStyle(fontSize: 14),
          ),
        ),
        children: [
          const SizedBox(height: 10),

          ...topicos.map(
                (item) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("• ", style: TextStyle(fontSize: 18)),
                  Expanded(
                    child: Text(
                      item,
                      textAlign: TextAlign.justify,
                      style: const TextStyle(fontSize: 16, height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 14),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.green),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Exemplo prático:",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  exemplo,
                  textAlign: TextAlign.justify,
                  style: const TextStyle(fontSize: 15, height: 1.4),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8E1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.orange),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "O que você pode fazer:",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  acao,
                  textAlign: TextAlign.justify,
                  style: const TextStyle(fontSize: 15, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget cardIntroducao() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Educação ambiental",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "A educação ambiental ajuda as pessoas a entenderem como suas atitudes afetam os animais, as plantas e os ecossistemas. "
                "O objetivo é incentivar escolhas mais conscientes no dia a dia, mostrando que pequenas ações podem gerar grandes impactos positivos.",
            textAlign: TextAlign.justify,
            style: TextStyle(
              fontSize: 16,
              height: 1.45,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget cardMensagemFinal() {
    return Card(
      elevation: 5,
      color: const Color(0xFFDFF5E1),
      margin: const EdgeInsets.only(top: 18, bottom: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Padding(
        padding: EdgeInsets.all(18),
        child: Text(
          "🌱 Preservar o meio ambiente não depende apenas de grandes projetos. "
              "Depende também das escolhas feitas todos os dias: economizar água, descartar lixo corretamente, respeitar os animais, reduzir desperdícios e compartilhar conhecimento.",
          textAlign: TextAlign.justify,
          style: TextStyle(
            fontSize: 17,
            height: 1.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Aprender"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          cardIntroducao(),

          const SizedBox(height: 20),

          const Text(
            "Conteúdos educativos",
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          cardEducativo(
            titulo: "O que é um ecossistema?",
            emoji: "🌳",
            resumo: "Entenda como seres vivos e ambiente se relacionam.",
            topicos: [
              "Um ecossistema é formado pelos seres vivos, como animais, plantas, fungos e microrganismos, junto com os elementos não vivos, como água, solo, luz solar, ar e temperatura.",
              "Dentro de um ecossistema, cada organismo possui uma função. Algumas espécies produzem alimento, outras consomem, outras ajudam na decomposição e reciclagem de nutrientes.",
              "Quando uma parte do ecossistema é afetada, todo o equilíbrio pode ser prejudicado. A retirada de árvores, por exemplo, pode diminuir abrigo, alimento, umidade e proteção do solo.",
            ],
            exemplo:
            "Em uma floresta, as árvores oferecem abrigo para aves, alimento para insetos e proteção para o solo. Se muitas árvores forem cortadas, vários animais podem desaparecer daquela região.",
            acao:
            "Observe os ambientes ao seu redor e evite atitudes que prejudiquem o equilíbrio natural, como jogar lixo em áreas verdes ou danificar plantas.",
          ),

          cardEducativo(
            titulo: "Biodiversidade",
            emoji: "🦋",
            resumo: "A variedade de vida que mantém o planeta equilibrado.",
            topicos: [
              "Biodiversidade é a variedade de espécies de animais, plantas e outros organismos existentes em um ambiente.",
              "Ela é importante porque cada ser vivo contribui para o funcionamento da natureza. Abelhas ajudam na polinização, árvores ajudam a regular o clima e microrganismos melhoram a fertilidade do solo.",
              "Quanto maior a biodiversidade, maior a capacidade do ecossistema de resistir a mudanças, como secas, doenças, queimadas ou alterações climáticas.",
            ],
            exemplo:
            "Se as abelhas diminuem muito em uma região, várias plantas deixam de ser polinizadas. Isso pode reduzir frutos, sementes e alimentos para outros animais.",
            acao:
            "Valorize plantas nativas, evite matar insetos sem necessidade e apoie ações de preservação de áreas naturais.",
          ),

          cardEducativo(
            titulo: "Animais em extinção",
            emoji: "🐆",
            resumo: "Por que algumas espécies correm risco de desaparecer?",
            topicos: [
              "Uma espécie entra em risco de extinção quando sua população diminui muito e ela pode desaparecer da natureza.",
              "As principais causas são perda de habitat, caça ilegal, tráfico de animais, poluição, atropelamentos, queimadas e mudanças climáticas.",
              "A extinção de uma espécie pode causar desequilíbrio. Um predador que desaparece pode permitir o aumento exagerado de outras populações, alterando toda a cadeia alimentar.",
            ],
            exemplo:
            "A onça-pintada precisa de grandes áreas naturais para caçar e se reproduzir. Com o desmatamento, seu espaço diminui e os conflitos com humanos aumentam.",
            acao:
            "Não compre animais silvestres, denuncie maus-tratos e compartilhe informações sobre preservação da fauna.",
          ),

          cardEducativo(
            titulo: "Plantas e sua importância",
            emoji: "🌿",
            resumo: "As plantas são essenciais para a vida no planeta.",
            topicos: [
              "As plantas produzem oxigênio, servem de alimento, protegem o solo, ajudam no ciclo da água e oferecem abrigo para muitos animais.",
              "Raízes ajudam a evitar erosão, folhas contribuem para a umidade do ar e árvores reduzem a temperatura em áreas urbanas.",
              "A destruição da vegetação pode causar enchentes, perda de fertilidade do solo, aumento do calor e redução da biodiversidade.",
            ],
            exemplo:
            "Uma área com árvores costuma ser mais fresca do que uma área cheia de concreto. Isso acontece porque a vegetação cria sombra e libera umidade no ar.",
            acao:
            "Plante árvores quando possível, cuide de praças, evite pisotear jardins e valorize espécies nativas da sua região.",
          ),

          cardEducativo(
            titulo: "Sustentabilidade",
            emoji: "♻️",
            resumo: "Usar recursos naturais sem prejudicar o futuro.",
            topicos: [
              "Sustentabilidade significa atender às necessidades atuais sem comprometer os recursos das próximas gerações.",
              "Ela envolve consumo consciente, economia de água e energia, reciclagem, redução de lixo, preservação ambiental e responsabilidade social.",
              "Uma sociedade sustentável busca equilíbrio entre desenvolvimento econômico, cuidado ambiental e qualidade de vida.",
            ],
            exemplo:
            "Usar uma garrafa reutilizável reduz o consumo de copos descartáveis e diminui a quantidade de plástico jogado no ambiente.",
            acao:
            "Reduza desperdícios, reutilize materiais, separe resíduos recicláveis e pense antes de consumir algo novo.",
          ),

          cardEducativo(
            titulo: "Impactos humanos no ambiente",
            emoji: "⚠️",
            resumo: "As ações humanas podem transformar ecossistemas.",
            topicos: [
              "Desmatamento, poluição, queimadas, descarte incorreto de lixo e uso excessivo de recursos naturais são exemplos de ações que prejudicam o ambiente.",
              "Esses impactos podem causar morte de animais, perda de plantas, contaminação da água, aumento da temperatura e desequilíbrio climático.",
              "A tecnologia pode ajudar na conscientização, permitindo que as pessoas visualizem consequências e aprendam formas de prevenção.",
            ],
            exemplo:
            "Quando óleo de cozinha é jogado na pia, ele pode contaminar a água e prejudicar rios, lagos e animais aquáticos.",
            acao:
            "Descarte corretamente óleo, pilhas, eletrônicos e medicamentos. Sempre que possível, procure pontos de coleta adequados.",
          ),

          cardMensagemFinal(),
        ],
      ),
    );
  }
}