import 'package:flutter/material.dart';
import 'package:latext/latext.dart';
import 'chapter_solution;dart.dart';
import 'home_page.dart';
import 'model_des_chapitres.dart';

class ChapterExercisesPage extends StatelessWidget {
  final Chapter chapter;

  const ChapterExercisesPage({super.key, required this.chapter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F4F9), // Arrière-plan doux
      appBar: AppBar(
        backgroundColor: const Color(0xff3498DB),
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
                title: 'Exercices',
                content: chapter.exercises,
              ),
              SizedBox(height: 20),
              _createSolutionButton(context, chapter ),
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
                color: Colors.green, // Couleur du titre
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
            const Divider(
              thickness: 2,
              color: Color(0xff3498DB), // Ligne de séparation sous le titre
            ),
            const SizedBox(height: 10),
            LaTexT(
              laTeXCode:
              Text( chapter.exercises,
                style: const TextStyle(fontSize: 18,),
              ),
            ),
          ],

        ),
      ),
    );

  }
}

Widget _createSolutionButton(BuildContext context, Chapter chapter) {
  return Padding(
    padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
    child: SizedBox(
      width: 250,
      child: TextButton(
        style: ButtonStyle(
          backgroundColor:
          WidgetStateProperty.all(Colors.purple),
          overlayColor: WidgetStateProperty.all(Colors.white12),
          shape: WidgetStateProperty.all(const RoundedRectangleBorder()),
          padding: WidgetStateProperty.all(
              const EdgeInsets.symmetric(horizontal: 48)),
        ),
        onPressed: () async {
          // Show loading dialog
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (BuildContext context) {
              return const Center(child: CircularProgressIndicator(color: Colors.white,));
            },
          );

          // Simulate some delay before loading the page (optional)
          await Future.delayed(const Duration(seconds: 1));

          // Navigate to the summary page
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChapterSolutionsPage(chapter: chapter),
            ),
          );

          // Dismiss the loading dialog
          Navigator.pop(context);
        },
        child: Text(
          'Indications de solutions'.toUpperCase(),
          style: const TextStyle(
              fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    ),
  );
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
