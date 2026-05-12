import 'package:flutter/material.dart';

class DetalhesEcossistemaScreen extends StatelessWidget {
  final String titulo;
  final String emoji;
  final String descricao;
  final String animais;
  final String plantas;
  final String clima;
  final String importancia;
  final String ameacas;

  const DetalhesEcossistemaScreen({
    super.key,
    required this.titulo,
    required this.emoji,
    required this.descricao,
    required this.animais,
    required this.plantas,
    required this.clima,
    required this.importancia,
    required this.ameacas,
  });

  Widget secao(String titulo, String conteudo, IconData icone) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icone, color: Colors.green),
        title: Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(conteudo),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            emoji,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 80),
          ),
          Text(
            titulo,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          secao("Descrição", descricao, Icons.info),
          secao("Animais", animais, Icons.pets),
          secao("Plantas", plantas, Icons.local_florist),
          secao("Clima", clima, Icons.wb_sunny),
          secao("Importância", importancia, Icons.eco),
          secao("Ameaças", ameacas, Icons.warning),
        ],
      ),
    );
  }
}