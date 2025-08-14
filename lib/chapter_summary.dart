import 'package:flutter/material.dart';
import 'home_page.dart';
import 'model_des_chapitres.dart';

class ChapterSummaryPage extends StatelessWidget {
  final Chapter chapter;

  const ChapterSummaryPage({super.key, required this.chapter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F4F9), // Arrière-plan doux
      appBar: AppBar(
        backgroundColor: const Color(0xff3498DB),
        iconTheme: const IconThemeData(
          color: Colors.white, // Change la couleur de la flèche de retour en blanc
        ),
        title: Text(chapter.title,
            style: const TextStyle(fontSize: 16, color: Colors.white)),
        actions: [
          PopupMenuButton<int>(
            onSelected: (item) => handleMenuSelection(item, context),
            itemBuilder: (context) => [
              const PopupMenuItem<int>(
                value: 0,
                child: Row(
                  children: [
                    Icon(Icons.share, color: Colors.black),
                    SizedBox(width: 8),
                    Text("Partager"),
                  ],
                ),
              ),
              const PopupMenuItem<int>(
                  value: 1,
                  child: Row(
                    children: [
                      Icon(Icons.info, color: Colors.black),
                      SizedBox(width: 8),
                      Text("À propos"),
                    ],
                  )),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCardSection(
                context,
                title: 'L\'essentiel du thème',
                content: chapter.summary, // Liste de Widget : DefinitionWidget et Text
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardSection(BuildContext context, {required String title, required List<Widget> content}) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20), // Coins arrondis
      ),
      elevation: 5, // Ombre pour l'effet de profondeur
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF217DBB),// Couleur du titre
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
            const Divider(
              thickness: 2,
              color: Color(0xff3498DB), // Ligne de séparation sous le titre
            ),
            const SizedBox(height: 10),
            // Itérer sur la liste content pour afficher chaque Widget (DefinitionWidget ou Text)
            ...content.map((widget) => widget),
          ],
        ),
      ),
    );
  }
}

void handleMenuSelection(int item, BuildContext context) {
  switch (item) {
    case 0:
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Partager')));
      break;
    case 1:
      openMyAlertDialog(context);
      break;
    case 2:
    // Logique pour fermer
      break;
  }
}



