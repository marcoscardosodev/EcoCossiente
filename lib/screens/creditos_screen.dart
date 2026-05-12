import 'package:flutter/material.dart';

class CreditosScreen extends StatelessWidget {
  const CreditosScreen({super.key});

  Widget secao({
    required String titulo,
    required List<String> itens,
    required IconData icone,
  }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 9),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icone, color: Colors.green, size: 30),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...itens.map(
                        (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 5),
                      child: Text(
                        item,
                        style: const TextStyle(fontSize: 16, height: 1.35),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget logoCard({
    required String titulo,
    required String caminhoImagem,
  }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 9),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              titulo,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 12),
            Image.asset(
              caminhoImagem,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Créditos"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.eco,
                  size: 70,
                  color: Colors.white,
                ),
                SizedBox(height: 10),
                Text(
                  "EcoConsciente",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Aplicativo educativo de conscientização ambiental sobre animais, plantas e ecossistemas.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.4,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          secao(
            titulo: "Disciplina",
            icone: Icons.school,
            itens: [
              "Desenvolvimento de Software",
              "Atividade Extensionista",
            ],
          ),

          secao(
            titulo: "Curso",
            icone: Icons.computer,
            itens: [
              "Ciência da Computação",
            ],
          ),

          secao(
            titulo: "Professor",
            icone: Icons.person,
            itens: [
              "Prof. Dr. Elvio Gilberto da Silva",
            ],
          ),

          secao(
            titulo: "Equipe",
            icone: Icons.groups,
            itens: [
              "Marcos Cardoso Ferreira Marques",
              "Elias Henrique Gomes Peixoto",
              "Adrian Miguel Cresta",
            ],
          ),

          secao(
            titulo: "Objetivo do Projeto",
            icone: Icons.flag,
            itens: [
              "Promover conscientização ambiental por meio de um aplicativo educativo.",
              "Mostrar como ações humanas impactam animais, plantas e ecossistemas.",
              "Incentivar práticas sustentáveis e o cuidado com a natureza.",
            ],
          ),

          logoCard(
            titulo: "Desenvolvimento:",
            caminhoImagem: "assets/images/ciencia.jpg",
          ),

          logoCard(
            titulo: "Apoio:",
            caminhoImagem: "assets/images/extensao.jpg",
          ),

          const SizedBox(height: 16),

          const Text(
            "Projeto desenvolvido para fins acadêmicos, seguindo as diretrizes da atividade extensionista da disciplina.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
              height: 1.4,
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}