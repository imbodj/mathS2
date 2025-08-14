import 'package:flutter/material.dart';
import '../chapter_exercises.dart';
import '../chapter_summary.dart';
import '../home_page.dart';
import '../model_des_chapitres.dart';
import '../premiere/liste_des_themes_premieres.dart';


class ChapterListPagePremiere extends StatelessWidget {
  const ChapterListPagePremiere({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffCEEAFF),
      appBar: AppBar(
          backgroundColor: const Color(0xFF3498DB),
          automaticallyImplyLeading: false,
          title: Row(mainAxisAlignment: MainAxisAlignment.start, children: [
            GestureDetector(
              onTap: () {
                openMyAlertDialog(context);
              },
              child: Image.asset(
                'assets/mathS2.svg',
                fit: BoxFit.contain,
                height: 37,
              ),
            ),
            const SizedBox(
              width: 50,
            ),
            Container(
                padding: const EdgeInsets.all(8.0),
                child: Text('Première S2',
                    style: TextStyle(
                      fontFamily: 'GoogleFonts.handlee(fontSize: 30)',
                      color: Colors.white,
                    ))),
          ]),
          actions: [
            IconButton(
                icon: const Icon(
                  Icons.view_day,
                  color: Colors.white,
                  size: 20.0,
                ),
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                          (const HomePage(
                            title: 'Choix de la classe',
                          ))));
                }),
          ]),
      body: ListView.separated(
        scrollDirection: Axis.horizontal, // Définit le défilement horizontal
        separatorBuilder: (context, index) =>
        const VerticalDivider(width: 5, color: Colors.transparent),
        itemCount: chapters.length,
        itemBuilder: (context, index) {
          final chapter = chapters[index];
          return SizedBox(
            width: MediaQuery.of(context).size.width, // Card occupe toute la largeur de l'écran
            child: Card(
              margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 5,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xff4facfe), Color(0xff00f2fe)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 20),
                      child: Text(
                        chapter.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: 'FuturaBT',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    _createSummaryButton(context, chapter),
                    _createExoButton(context, chapter),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
  /// Creates the summarybutton.
  Widget _createSummaryButton(BuildContext context, Chapter chapter) => Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
      child: SizedBox(
        width: 250,
        child: TextButton(
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(const  Color(0xFF3498DB)),
            overlayColor: WidgetStateProperty.all(Colors.white12),
            shape: WidgetStateProperty.all(const RoundedRectangleBorder()),
            padding: WidgetStateProperty.all(
                const EdgeInsets.symmetric(horizontal: 48)),
          ),
          onPressed: () => {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChapterSummaryPage(chapter: chapter),
              ),
            ),
          },
          child: Text(
            'Résumé de cours'.toUpperCase(),
            style: const TextStyle(fontSize: 14, color: Colors.white),
          ),
        ),
      ) );
}


  /// Creates the exercises button.
  Widget _createExoButton(BuildContext context, Chapter chapter) => Padding(
    padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
    child: SizedBox(
      width: 250, // Définir une largeur fixe pour le bouton
      child: TextButton(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(const Color(0xFF3CA797)),
          overlayColor: WidgetStateProperty.all(Colors.white12),
          shape: WidgetStateProperty.all(const RoundedRectangleBorder()),
          padding: WidgetStateProperty.all(
              const EdgeInsets.symmetric(horizontal: 48)),
        ),
        onPressed: () => {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChapterExercisesPage(chapter: chapter),
            ),
          ),
        },
        child: Text(
          'Les Exercices'.toUpperCase(),
          style: const TextStyle(fontSize: 14, color: Colors.white),
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );


void openMyAlertDialog(BuildContext context) {
  // Create a AlertDialog.
  AlertDialog dialog = AlertDialog(
    titlePadding: EdgeInsets.zero,
    shape: const RoundedRectangleBorder(),
    title: Container(
      color: const Color(0xFF3498DB),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 35),
      child: const Text(
        'À propos de S2MathX',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'FuturaBT',
          color: Colors.white,
        ),
      ),
    ),
    content: const SingleChildScrollView(
      child: Text(
        'Révisez vos maths en toute tranquillité de la Première à la Terminale avec S2MathX! Vous pouvez consulter les licences des contenus, technologies utilisées et autres en cliquant sur le bouton « Plus d\'informations».\nSi vous aimez cette appli, n\'hésitez pas à laisser une (bonne) note sur la fiche de l\'application !',
      ),
    ),
    actions: [
      Wrap(
          alignment: WrapAlignment.end,
          crossAxisAlignment: WrapCrossAlignment.end,
          direction: Axis.vertical,
          children: [
            TextButton(
              onPressed: () {},
              child: Text('Plus d\'informations'.toUpperCase()),
            ),
            TextButton(
              onPressed: () {},
              child: Text('Fiche de l\'application'.toUpperCase()),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Fermer'.toUpperCase()),
            ),
          ])
    ],
  );

// Call showDialog function to show dialog.
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return dialog;
      });
}
