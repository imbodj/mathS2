import 'package:flutter/material.dart';
import 'package:latext/latext.dart';

import 'home_page.dart';
import 'model_des_chapitres.dart';

class ChapterSolutionsPage extends StatelessWidget {
  final Chapter chapter;

  const ChapterSolutionsPage({super.key, required this.chapter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F4F9), // Arrière-plan doux
      appBar: AppBar(
        backgroundColor:  Colors.purple,
        iconTheme: const IconThemeData(
          color:
          Colors.white, // Change la couleur de la flèche de retour en blanc
        ),
        title: Text(chapter.title,
            style: const TextStyle(fontSize: 16, color: Colors.white)),
        actions: [
          PopupMenuButton<int>(
            onSelected: (item) => handleMenuSelection(item, context),
            itemBuilder: (context) => [
              PopupMenuItem<int>(
                value: 0,
                child: Row(
                  children: [
                    Icon(Icons.share, color: Colors.black),
                    SizedBox(width: 8),
                    Text("Partager"),
                  ],
                ),
              ),
              PopupMenuItem<int>(
                  value: 1,
                  child: Row(
                    children: [
                      Icon(Icons.info, color: Colors.black),
                      SizedBox(width: 8),
                      Text("À propos"),
                    ],
                  )),
              PopupMenuItem<int>(
                value: 2,
                child: Row(
                  children: [
                    Icon(Icons.schedule, color: Colors.black),
                    SizedBox(width: 8),
                    Text("Contactez moi"),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body:
      SingleChildScrollView(
        child:Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCardSection(
                context,
                title: 'Indications de solutions',
                content: chapter.solutions,
              ),
            ],
          ),
        ),
      ),
    );
  }


  // Fonction pour créer des sections encapsulées dans des Cards
  Widget _buildCardSection(BuildContext context, {required String title, required String content}) {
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
                color: Colors.purple, // Couleur du titre
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
            const Divider(
              thickness: 2,
              color: Colors.purple, // Ligne de séparation sous le titre
            ),
            const SizedBox(height: 10),
            LaTexT(
              laTeXCode:
              Text( chapter.solutions,
                style: const TextStyle(fontSize: 18,),
              ),
            )
          ],
        ),
      ),
    );
  }
}





void handleMenuSelection(int item, BuildContext context) {
  switch (item) {
    case 0:
    // Logique pour partager
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Partager')));
      break;
    case 1:

      openMyAlertDialog(context);

      break;
    case 2:
    // Logique pour fermer

      break;
  }
}
