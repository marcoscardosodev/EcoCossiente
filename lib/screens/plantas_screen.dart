import 'package:flutter/material.dart';

class PlantasScreen extends StatelessWidget {
  const PlantasScreen({super.key});

  final List<Map<String, dynamic>> plantas = const [
    {
      "nome": "Pau-brasil",
      "cientifico": "Paubrasilia echinata",
      "imagem": "assets/images/plantas/pau_brasil.png",
      "status": "Em perigo",
      "bioma": "Mata Atlântica",
      "caracteristicas":
      "Árvore símbolo do Brasil, conhecida pela madeira avermelhada e resistente.",
      "curiosidade":
      "O pau-brasil deu origem ao nome do país e foi muito explorado desde o período colonial.",
      "ameacas": [
        "Exploração histórica da madeira",
        "Desmatamento da Mata Atlântica",
        "Fragmentação das florestas",
        "Baixa regeneração natural",
      ],
      "importancia":
      "Possui grande valor histórico, ecológico e cultural. Também serve de abrigo e alimento para diversos organismos.",
      "comoAjudar":
      "Apoiar reflorestamentos com espécies nativas e evitar produtos de origem ilegal.",
    },
    {
      "nome": "Araucária",
      "cientifico": "Araucaria angustifolia",
      "imagem": "assets/images/plantas/araucaria.png",
      "status": "Criticamente ameaçada",
      "bioma": "Mata Atlântica",
      "caracteristicas":
      "Árvore de grande porte, típica do Sul do Brasil, produtora do pinhão.",
      "curiosidade":
      "O pinhão da araucária é alimento importante para aves, mamíferos e também para comunidades humanas.",
      "ameacas": [
        "Exploração madeireira",
        "Expansão agrícola",
        "Redução das florestas com araucária",
        "Queimadas e urbanização",
      ],
      "importancia":
      "Seus pinhões alimentam aves, roedores e outros animais, além de ter importância cultural e alimentar.",
      "comoAjudar":
      "Preservar florestas nativas e valorizar projetos de recuperação da Mata Atlântica.",
    },
    {
      "nome": "Palmito-juçara",
      "cientifico": "Euterpe edulis",
      "imagem": "assets/images/plantas/palmito_jucara.png",
      "status": "Em perigo",
      "bioma": "Mata Atlântica",
      "caracteristicas":
      "Palmeira nativa da Mata Atlântica, muito explorada pela retirada do palmito.",
      "curiosidade":
      "Ao contrário de outros frutos, seus frutos alimentam muitas aves e mamíferos da floresta.",
      "ameacas": [
        "Extração ilegal do palmito",
        "Desmatamento",
        "Perda de habitat",
        "Dificuldade de regeneração após corte",
      ],
      "importancia":
      "Produz frutos que alimentam muitas aves e mamíferos, ajudando na manutenção da floresta.",
      "comoAjudar":
      "Consumir apenas palmito legalizado e apoiar o cultivo sustentável.",
    },
    {
      "nome": "Ipê-amarelo",
      "cientifico": "Handroanthus albus",
      "imagem": "assets/images/plantas/ipe_amarelo.png",
      "status": "Ameaçado em algumas regiões",
      "bioma": "Cerrado e Mata Atlântica",
      "caracteristicas":
      "Árvore conhecida pelas flores amarelas intensas, muito usada em arborização urbana.",
      "curiosidade":
      "Sua floração costuma acontecer quando a árvore está quase sem folhas, deixando as flores ainda mais visíveis.",
      "ameacas": [
        "Corte ilegal",
        "Perda de áreas naturais",
        "Expansão urbana",
        "Exploração da madeira",
      ],
      "importancia":
      "Fornece alimento para polinizadores e contribui para a beleza e equilíbrio dos ambientes naturais.",
      "comoAjudar":
      "Plantar espécies nativas e proteger áreas de Cerrado e Mata Atlântica.",
    },
    {
      "nome": "Canela-preta",
      "cientifico": "Ocotea catharinensis",
      "imagem": "assets/images/plantas/canela_preta.png",
      "status": "Vulnerável",
      "bioma": "Mata Atlântica",
      "caracteristicas":
      "Árvore de madeira nobre, encontrada em florestas úmidas da Mata Atlântica.",
      "curiosidade":
      "É uma espécie importante em florestas maduras, ajudando a formar ambientes ricos em biodiversidade.",
      "ameacas": [
        "Exploração madeireira",
        "Fragmentação florestal",
        "Desmatamento",
        "Baixa reposição natural",
      ],
      "importancia":
      "Faz parte da estrutura das florestas maduras e oferece recursos para aves e outros animais.",
      "comoAjudar":
      "Evitar madeira ilegal e apoiar ações de fiscalização e reflorestamento.",
    },
    {
      "nome": "Xaxim",
      "cientifico": "Dicksonia sellowiana",
      "imagem": "assets/images/plantas/xaxim.png",
      "status": "Em perigo",
      "bioma": "Mata Atlântica",
      "caracteristicas":
      "Samambaia arborescente de crescimento lento, muito explorada para jardinagem.",
      "curiosidade":
      "O xaxim cresce muito lentamente, por isso sua retirada da natureza causa grande impacto.",
      "ameacas": [
        "Extração ilegal",
        "Uso ornamental inadequado",
        "Desmatamento",
        "Crescimento muito lento",
      ],
      "importancia":
      "Ajuda a manter a umidade da floresta e serve de suporte para outras plantas.",
      "comoAjudar":
      "Não comprar xaxim retirado da natureza e preferir alternativas sustentáveis.",
    },
    {
      "nome": "Castanheira-do-brasil",
      "cientifico": "Bertholletia excelsa",
      "imagem": "assets/images/plantas/castanha_do_brasil.png",
      "status": "Vulnerável",
      "bioma": "Amazônia",
      "caracteristicas":
      "Árvore amazônica de grande porte, produtora da castanha-do-brasil.",
      "curiosidade":
      "Pode viver por centenas de anos e depende de polinizadores específicos para produzir frutos.",
      "ameacas": [
        "Desmatamento da Amazônia",
        "Queimadas",
        "Exploração ilegal de áreas naturais",
        "Redução de polinizadores",
      ],
      "importancia":
      "Gera alimento e renda para comunidades extrativistas, além de ser essencial para a floresta amazônica.",
      "comoAjudar":
      "Valorizar produtos de origem sustentável e apoiar a preservação da Amazônia.",
    },
    {
      "nome": "Bromélia-imperial",
      "cientifico": "Alcantarea imperialis",
      "imagem": "assets/images/plantas/bromelia_imperial.png",
      "status": "Vulnerável",
      "bioma": "Mata Atlântica",
      "caracteristicas":
      "Bromélia de grande porte, muito valorizada por sua beleza ornamental.",
      "curiosidade":
      "Suas folhas acumulam água, criando pequenos ambientes onde vivem insetos e anfíbios.",
      "ameacas": [
        "Coleta ilegal",
        "Comércio ornamental irregular",
        "Perda de habitat",
        "Degradação de áreas rochosas",
      ],
      "importancia":
      "Acumula água entre suas folhas, criando microambientes para insetos, anfíbios e outros organismos.",
      "comoAjudar":
      "Comprar plantas apenas de produtores legalizados e nunca retirar plantas da natureza.",
    },
    {
      "nome": "Orquídea Cattleya labiata",
      "cientifico": "Cattleya labiata",
      "imagem": "assets/images/plantas/orquidea_cattleya.png",
      "status": "Vulnerável",
      "bioma": "Mata Atlântica e Caatinga",
      "caracteristicas":
      "Orquídea brasileira muito apreciada por suas flores grandes e coloridas.",
      "curiosidade":
      "Muitas orquídeas crescem sobre árvores, mas não são parasitas; elas apenas usam o tronco como apoio.",
      "ameacas": [
        "Coleta ilegal",
        "Comércio ornamental",
        "Destruição de habitat",
        "Redução das árvores onde cresce",
      ],
      "importancia":
      "Participa das relações ecológicas com polinizadores e mostra a riqueza da flora brasileira.",
      "comoAjudar":
      "Evitar comprar plantas sem origem comprovada e apoiar orquidários legalizados.",
    },
    {
      "nome": "Sempre-viva",
      "cientifico": "Comanthera elegans",
      "imagem": "assets/images/plantas/sempre_viva.png",
      "status": "Em perigo",
      "bioma": "Cerrado e Campos Rupestres",
      "caracteristicas":
      "Planta ornamental conhecida por manter aparência seca e bonita por muito tempo.",
      "curiosidade":
      "Recebe esse nome porque suas flores mantêm a aparência mesmo depois de secas.",
      "ameacas": [
        "Coleta excessiva",
        "Comércio irregular",
        "Turismo desordenado",
        "Perda de campos rupestres",
      ],
      "importancia":
      "Faz parte de ecossistemas únicos e ajuda a manter a diversidade vegetal dos campos rupestres.",
      "comoAjudar":
      "Valorizar o manejo sustentável e evitar comprar plantas coletadas ilegalmente.",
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

  void mostrarDetalhes(BuildContext context, Map<String, dynamic> planta) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final Color statusColor = corStatus(planta["status"]);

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
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Image.asset(
                      planta["imagem"],
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: 18),

                  Text(
                    planta["nome"],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    planta["cientifico"],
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
                        planta["status"],
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  blocoInfo("Bioma", planta["bioma"], Icons.public),
                  blocoInfo(
                    "Características",
                    planta["caracteristicas"],
                    Icons.local_florist,
                  ),
                  listaAmeacas(List<String>.from(planta["ameacas"])),
                  blocoInfo(
                    "Importância ecológica",
                    planta["importancia"],
                    Icons.eco,
                  ),
                  blocoInfo(
                    "Como ajudar",
                    planta["comoAjudar"],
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

  Widget cardPlanta(BuildContext context, Map<String, dynamic> planta) {
    final Color statusColor = corStatus(planta["status"]);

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
                  planta["imagem"],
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
                    planta["status"],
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
                  planta["nome"],
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  planta["cientifico"],
                  style: const TextStyle(
                    fontStyle: FontStyle.italic,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  planta["caracteristicas"],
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
                    "💡 Curiosidade: ${planta["curiosidade"]}",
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
                  onPressed: () => mostrarDetalhes(context, planta),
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
            "Flora brasileira ameaçada",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "A flora brasileira possui milhares de espécies, muitas delas únicas no mundo. Porém, várias plantas estão ameaçadas por desmatamento, queimadas, exploração ilegal, comércio irregular e perda de habitat. Proteger as plantas significa proteger os animais, o solo, a água e o equilíbrio dos ecossistemas.",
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
          "🌿 Preservar plantas nativas é preservar a base da vida. Elas produzem oxigênio, protegem o solo, alimentam animais, regulam o clima e mantêm os ecossistemas funcionando.",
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
        title: const Text("Plantas em Extinção"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          cardIntroducao(),
          const SizedBox(height: 20),
          const Text(
            "10 plantas brasileiras ameaçadas",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "Toque em “Saiba mais” para abrir uma ficha completa da planta.",
            style: TextStyle(fontSize: 15, color: Colors.black54),
          ),
          const SizedBox(height: 10),
          ...plantas.map((planta) => cardPlanta(context, planta)),
          cardFinal(),
        ],
      ),
    );
  }
}