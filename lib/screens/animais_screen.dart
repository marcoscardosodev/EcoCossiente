import 'package:flutter/material.dart';

class AnimaisScreen extends StatelessWidget {
  const AnimaisScreen({super.key});

  final List<Map<String, dynamic>> animais = const [
    {
      "nome": "Onça-pintada",
      "cientifico": "Panthera onca",
      "imagem": "assets/images/animais/onca.png",
      "status": "Vulnerável",
      "bioma": "Amazônia, Pantanal, Cerrado e Mata Atlântica",
      "resumo":
      "Maior felino das Américas e um dos principais símbolos da fauna brasileira.",
      "curiosidade":
      "A onça-pintada possui uma das mordidas mais fortes entre os felinos.",
      "alimentacao":
      "Carnívora: alimenta-se de capivaras, veados, jacarés, queixadas e outros animais.",
      "ameacas": [
        "Desmatamento e perda de habitat",
        "Caça ilegal",
        "Conflitos com fazendeiros",
        "Redução das presas naturais",
      ],
      "importancia":
      "É um predador de topo. Ajuda a controlar populações de outros animais e mantém o equilíbrio da cadeia alimentar.",
      "comoAjudar":
      "Apoiar projetos de conservação, combater a caça ilegal e preservar áreas naturais.",
    },
    {
      "nome": "Mico-leão-dourado",
      "cientifico": "Leontopithecus rosalia",
      "imagem": "assets/images/animais/mico_leao.png",
      "status": "Em perigo",
      "bioma": "Mata Atlântica",
      "resumo":
      "Pequeno primata brasileiro conhecido pela pelagem dourada e pela importância na Mata Atlântica.",
      "curiosidade":
      "Ele ajuda a espalhar sementes pela floresta, contribuindo para o nascimento de novas árvores.",
      "alimentacao":
      "Frutas, insetos, pequenos vertebrados, ovos e néctar.",
      "ameacas": [
        "Fragmentação da Mata Atlântica",
        "Perda de árvores usadas como abrigo",
        "Tráfico de animais",
        "Isolamento entre populações",
      ],
      "importancia":
      "Ajuda na dispersão de sementes, contribuindo para a regeneração da floresta.",
      "comoAjudar":
      "Valorizar a Mata Atlântica, não comprar animais silvestres e apoiar reflorestamentos.",
    },
    {
      "nome": "Ararinha-azul",
      "cientifico": "Cyanopsitta spixii",
      "imagem": "assets/images/animais/ararinha_azul.png",
      "status": "Criticamente ameaçada",
      "bioma": "Caatinga",
      "resumo":
      "Ave brasileira rara, famosa por sua coloração azul e por sua história de conservação.",
      "curiosidade":
      "A ararinha-azul ficou conhecida mundialmente por programas de reprodução e reintrodução na natureza.",
      "alimentacao":
      "Sementes, frutos e vegetação nativa.",
      "ameacas": [
        "Tráfico de animais silvestres",
        "Destruição da vegetação da Caatinga",
        "Baixa população na natureza",
        "Perda de locais de reprodução",
      ],
      "importancia":
      "Representa a importância da conservação da Caatinga e da recuperação de espécies quase extintas.",
      "comoAjudar":
      "Combater o tráfico de aves e divulgar a importância da preservação da Caatinga.",
    },
    {
      "nome": "Lobo-guará",
      "cientifico": "Chrysocyon brachyurus",
      "imagem": "assets/images/animais/lobo_guara.png",
      "status": "Vulnerável",
      "bioma": "Cerrado",
      "resumo":
      "Animal símbolo do Cerrado, conhecido pelas pernas longas e pela pelagem avermelhada.",
      "curiosidade":
      "Apesar do nome, o lobo-guará não é um lobo verdadeiro e possui hábitos solitários.",
      "alimentacao":
      "Onívora: frutos, pequenos mamíferos, aves, répteis e insetos.",
      "ameacas": [
        "Atropelamentos",
        "Queimadas",
        "Expansão agrícola",
        "Perda de áreas abertas do Cerrado",
      ],
      "importancia":
      "Ajuda a espalhar sementes, principalmente da fruta-do-lobo, contribuindo para o equilíbrio do Cerrado.",
      "comoAjudar":
      "Respeitar áreas de Cerrado, dirigir com atenção em rodovias rurais e evitar queimadas.",
    },
    {
      "nome": "Tamanduá-bandeira",
      "cientifico": "Myrmecophaga tridactyla",
      "imagem": "assets/images/animais/tamandua_bandeira.png",
      "status": "Vulnerável",
      "bioma": "Cerrado, Pantanal, Amazônia e Mata Atlântica",
      "resumo":
      "Mamífero brasileiro conhecido pelo focinho alongado e pela grande cauda em forma de bandeira.",
      "curiosidade":
      "Ele não possui dentes e usa sua língua comprida para capturar formigas e cupins.",
      "alimentacao":
      "Formigas e cupins.",
      "ameacas": [
        "Queimadas",
        "Atropelamentos",
        "Perda de habitat",
        "Ataques por cães domésticos",
      ],
      "importancia":
      "Controla populações de insetos e participa do equilíbrio natural do solo e da vegetação.",
      "comoAjudar":
      "Evitar queimadas, proteger áreas naturais e respeitar animais que cruzam estradas.",
    },
    {
      "nome": "Tartaruga-de-pente",
      "cientifico": "Eretmochelys imbricata",
      "imagem": "assets/images/animais/tartaruga_pente.png",
      "status": "Criticamente ameaçada",
      "bioma": "Ambientes marinhos e costeiros",
      "resumo":
      "Tartaruga marinha muito afetada pela poluição, pesca acidental e degradação das praias.",
      "curiosidade":
      "Seu nome vem do formato das placas do casco, que lembram dentes de pente.",
      "alimentacao":
      "Esponjas, algas, pequenos animais marinhos e organismos dos recifes.",
      "ameacas": [
        "Pesca acidental",
        "Poluição por plástico",
        "Coleta ilegal de ovos",
        "Degradação de praias e recifes",
      ],
      "importancia":
      "Ajuda a manter o equilíbrio dos recifes de coral e dos ambientes marinhos.",
      "comoAjudar":
      "Reduzir plástico, manter praias limpas e respeitar áreas de desova.",
    },
    {
      "nome": "Peixe-boi-marinho",
      "cientifico": "Trichechus manatus",
      "imagem": "assets/images/animais/peixe_boi.png",
      "status": "Em perigo",
      "bioma": "Litoral Norte e Nordeste do Brasil",
      "resumo":
      "Mamífero aquático calmo e herbívoro, encontrado em áreas costeiras e estuarinas.",
      "curiosidade":
      "O peixe-boi-marinho pode passar várias horas se alimentando de plantas aquáticas.",
      "alimentacao":
      "Plantas aquáticas, algas e capins marinhos.",
      "ameacas": [
        "Captura acidental em redes de pesca",
        "Poluição costeira",
        "Choques com embarcações",
        "Perda de áreas de alimentação",
      ],
      "importancia":
      "Ajuda no controle da vegetação aquática e indica a saúde dos ambientes costeiros.",
      "comoAjudar":
      "Evitar lixo no mar, respeitar áreas protegidas e apoiar projetos de conservação marinha.",
    },
    {
      "nome": "Boto-cor-de-rosa",
      "cientifico": "Inia geoffrensis",
      "imagem": "assets/images/animais/boto_cor_de_rosa.png",
      "status": "Em perigo",
      "bioma": "Amazônia",
      "resumo":
      "Golfinho de água doce da Amazônia, famoso pela coloração rosada e inteligência.",
      "curiosidade":
      "A cor rosada pode variar conforme idade, comportamento e circulação sanguínea do animal.",
      "alimentacao":
      "Peixes, crustáceos e pequenos animais aquáticos.",
      "ameacas": [
        "Poluição dos rios",
        "Pesca predatória",
        "Mercúrio do garimpo",
        "Construção de barragens",
      ],
      "importancia":
      "É um predador importante dos rios amazônicos e ajuda a manter o equilíbrio das populações de peixes.",
      "comoAjudar":
      "Evitar poluição dos rios, valorizar a Amazônia e combater práticas ilegais como garimpo predatório.",
    },
    {
      "nome": "Gato-maracajá",
      "cientifico": "Leopardus wiedii",
      "imagem": "assets/images/animais/gato_maracaja.png",
      "status": "Vulnerável",
      "bioma": "Amazônia, Cerrado, Mata Atlântica e Pantanal",
      "resumo":
      "Pequeno felino silvestre brasileiro, ágil e adaptado à vida em áreas de floresta.",
      "curiosidade":
      "É excelente escalador e consegue se mover com facilidade entre galhos de árvores.",
      "alimentacao":
      "Pequenos mamíferos, aves, répteis e insetos.",
      "ameacas": [
        "Desmatamento",
        "Fragmentação das florestas",
        "Atropelamentos",
        "Caça e captura ilegal",
      ],
      "importancia":
      "Controla populações de pequenos animais e contribui para o equilíbrio das florestas.",
      "comoAjudar":
      "Preservar áreas florestais e não incentivar comércio ilegal de animais silvestres.",
    },
    {
      "nome": "Soldadinho-do-araripe",
      "cientifico": "Antilophia bokermanni",
      "imagem": "assets/images/animais/soldadinho_do_araripe.png",
      "status": "Criticamente ameaçado",
      "bioma": "Caatinga",
      "resumo":
      "Ave rara e endêmica do Ceará, considerada uma das espécies mais ameaçadas do Brasil.",
      "curiosidade":
      "O macho possui uma plumagem branca e vermelha muito marcante, parecida com um pequeno capacete.",
      "alimentacao":
      "Frutos e pequenos insetos.",
      "ameacas": [
        "Perda de nascentes",
        "Desmatamento",
        "Ocupação urbana irregular",
        "Área de ocorrência muito pequena",
      ],
      "importancia":
      "É uma ave rara e endêmica. Sua preservação protege também as nascentes e matas úmidas da região.",
      "comoAjudar":
      "Preservar nascentes, evitar desmatamento e apoiar ações de conservação regional.",
    },
  ];

  Color corStatus(String status) {
    if (status.toLowerCase().contains("criticamente")) {
      return Colors.red;
    }
    if (status.toLowerCase().contains("perigo")) {
      return Colors.deepOrange;
    }
    return Colors.orange;
  }

  void mostrarDetalhes(BuildContext context, Map<String, dynamic> animal) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final Color statusColor = corStatus(animal["status"]);

        return DraggableScrollableSheet(
          initialChildSize: 0.82,
          minChildSize: 0.55,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return Container(
              decoration: const BoxDecoration(
                color: Color(0xFFF7F8EF),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
              ),
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.all(18),
                children: [
                  Center(
                    child: Container(
                      width: 55,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Image.asset(
                      animal["imagem"],
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: 18),

                  Text(
                    animal["nome"],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    animal["cientifico"],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: statusColor),
                      ),
                      child: Text(
                        animal["status"],
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  blocoInfo("Bioma", animal["bioma"], Icons.public),
                  blocoInfo(
                    "Alimentação",
                    animal["alimentacao"],
                    Icons.restaurant,
                  ),
                  listaAmeacas(List<String>.from(animal["ameacas"])),
                  blocoInfo(
                    "Importância ecológica",
                    animal["importancia"],
                    Icons.eco,
                  ),
                  blocoInfo(
                    "Como ajudar",
                    animal["comoAjudar"],
                    Icons.volunteer_activism,
                  ),

                  const SizedBox(height: 18),

                  ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                    label: const Text("Fechar"),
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
            );
          },
        );
      },
    );
  }

  Widget blocoInfo(String titulo, String conteudo, IconData icone) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icone, color: Colors.green, size: 24),
            const SizedBox(width: 10),
            Expanded(
              child: RichText(
                textAlign: TextAlign.justify,
                text: TextSpan(
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 15.5,
                    height: 1.4,
                  ),
                  children: [
                    TextSpan(
                      text: "$titulo: ",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: conteudo),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget listaAmeacas(List<String> ameacas) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: Colors.orange),
                SizedBox(width: 8),
                Text(
                  "Principais ameaças",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15.5,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...ameacas.map(
                  (item) => Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Text(
                  "• $item",
                  style: const TextStyle(fontSize: 15.5, height: 1.35),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget cardAnimal(BuildContext context, Map<String, dynamic> animal) {
    final Color statusColor = corStatus(animal["status"]);

    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 11),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(22),
                ),
                child: Image.asset(
                  animal["imagem"],
                  height: 190,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    animal["status"],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  animal["nome"],
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  animal["cientifico"],
                  style: const TextStyle(
                    fontStyle: FontStyle.italic,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  animal["resumo"],
                  textAlign: TextAlign.justify,
                  style: const TextStyle(fontSize: 15.5, height: 1.4),
                ),

                const SizedBox(height: 12),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8E1),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.orange),
                  ),
                  child: Text(
                    "💡 Curiosidade: ${animal["curiosidade"]}",
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.35,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                ElevatedButton.icon(
                  onPressed: () => mostrarDetalhes(context, animal),
                  icon: const Icon(Icons.info_outline),
                  label: const Text(
                    "Saiba mais",
                    style: TextStyle(fontSize: 16),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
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
            "Fauna brasileira em risco",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "O Brasil possui uma das maiores biodiversidades do planeta. Porém, muitas espécies estão ameaçadas por desmatamento, queimadas, poluição, caça ilegal, tráfico de animais, atropelamentos e destruição dos habitats naturais. Conhecer esses animais é o primeiro passo para ajudar na conservação.",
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

  Widget cardFinal() {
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
          "💚 Proteger os animais também significa proteger florestas, rios, oceanos, plantas e comunidades humanas. Cada espécie possui uma função na natureza, e a perda de uma delas pode afetar todo o equilíbrio do ecossistema.",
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
        title: const Text("Animais em Extinção"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          cardIntroducao(),
          const SizedBox(height: 20),
          const Text(
            "10 animais ameaçados da fauna brasileira",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "Toque em “Saiba mais” para abrir uma ficha completa do animal.",
            style: TextStyle(fontSize: 15, color: Colors.black54),
          ),
          const SizedBox(height: 10),
          ...animais.map((animal) => cardAnimal(context, animal)),
          cardFinal(),
        ],
      ),
    );
  }
}