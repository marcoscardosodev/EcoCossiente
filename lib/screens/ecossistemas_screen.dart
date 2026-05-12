import 'package:flutter/material.dart';
import 'detalhes_ecossistema_screen.dart';

class EcossistemasScreen extends StatelessWidget {
  const EcossistemasScreen({super.key});

  Widget cardEcossistema(
      BuildContext context,
      String titulo,
      String emoji,
      String descricao,
      String animais,
      String plantas,
      String clima,
      String importancia,
      String ameacas,
      ) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Text(
          emoji,
          style: const TextStyle(fontSize: 36),
        ),
        title: Text(
          titulo,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetalhesEcossistemaScreen(
                titulo: titulo,
                emoji: emoji,
                descricao: descricao,
                animais: animais,
                plantas: plantas,
                clima: clima,
                importancia: importancia,
                ameacas: ameacas,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ecossistemas"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Escolha um ecossistema para conhecer melhor:",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          cardEcossistema(
            context,
            "Floresta",
            "🌳",
            "As florestas são ambientes ricos em biodiversidade, formados por muitas árvores, plantas e animais.",
            "Onça-pintada, macacos, aves, insetos, cobras e anfíbios.",
            "Árvores altas, samambaias, cipós, bromélias e musgos.",
            "Geralmente úmido, com chuvas frequentes e temperaturas variadas.",
            "Produz oxigênio, regula o clima, protege o solo e abriga milhares de espécies.",
            "Desmatamento, queimadas, caça ilegal e expansão urbana.",
          ),

          cardEcossistema(
            context,
            "Oceano",
            "🌊",
            "Os oceanos cobrem grande parte do planeta e são essenciais para o equilíbrio da vida na Terra.",
            "Peixes, tartarugas, tubarões, baleias, golfinhos e corais.",
            "Algas marinhas, fitoplâncton e plantas aquáticas.",
            "Varia conforme a região, podendo ser tropical, temperado ou polar.",
            "Regula a temperatura do planeta, produz oxigênio e abriga grande diversidade de vida.",
            "Poluição, pesca predatória, aquecimento global e lixo plástico.",
          ),

          cardEcossistema(
            context,
            "Cerrado",
            "🌾",
            "O Cerrado é um ecossistema brasileiro com vegetação resistente e grande diversidade de espécies.",
            "Lobo-guará, tamanduá-bandeira, tatu, ema, seriema e jaguatirica.",
            "Ipê, pequi, buriti, capim dourado e árvores de tronco retorcido.",
            "Clima tropical, com estação seca e estação chuvosa bem definidas.",
            "Abriga nascentes importantes e contribui para o equilíbrio hídrico do Brasil.",
            "Queimadas, desmatamento, expansão agrícola e uso inadequado do solo.",
          ),

          cardEcossistema(
            context,
            "Deserto",
            "🏜",
            "Os desertos são regiões com pouca chuva, temperaturas extremas e seres vivos adaptados à escassez de água.",
            "Camelo, escorpião, lagartos, cobras, raposas-do-deserto e insetos.",
            "Cactos, arbustos resistentes e plantas com raízes profundas.",
            "Muito seco, com grande variação de temperatura entre o dia e a noite.",
            "Mostra a capacidade de adaptação da vida em condições extremas.",
            "Mudanças climáticas, exploração de recursos naturais e desertificação.",
          ),
        ],
      ),
    );
  }
}