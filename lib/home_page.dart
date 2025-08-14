import 'package:flutter/material.dart';
import 'package:math_s2/premiere/liste%20_chapitres_premiere.dart';
import 'package:math_s2/terminale/liste%20_chapitres_terminale.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextStyle bold24Roboto = const TextStyle(
    color: Colors.white,
    fontSize: 30,
    fontWeight: FontWeight.bold,
  );

  @override
  Widget build(BuildContext context) {
    // Obtenez la taille de l'écran
    final Size screenSize = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF3498DB),
        iconTheme: const IconThemeData(
          color: Colors.white, // Change la couleur de la flèche de retour en blanc
        ),
        title: Text(widget.title,
            style: const TextStyle(fontSize: 22, color: Colors.white)),
        centerTitle: true,
        elevation: 8,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _buildCard(
                screenSize,
                'Première S2',
                'assets/fonct.png',
                "Dans cette section vous aurez accès à des rappels sur les thèmes fondamentaux du cours de 1S2 ainsi qu'à des exercices types. Celui-ci se divise en cinq grandes parties : analyse, algèbre, géométrie, dénombrement, statistique.",
                const ChapterListPagePremiere(),
              ),
              _buildCard(
                screenSize,
                'Terminale S2',
                'assets/integral.png',
                "Dans cette section vous aurez accès à l'essentiel des thèmes du cours de TS2 et à des exercices types. Comme le cours de 1S2, on y retrouve cinq grandes parties : analyse, algèbre, géométrie, probabilités et statistiques.",
                const ChapterListPageTerminale(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(Size screenSize, String title, String imagePath,
      String description, Widget nextPage) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => nextPage),
        );
      },
      child: Container(
        width: screenSize.width * 0.9,
        height: screenSize.height * 0.6,
        margin: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: const Color(0xFF3498DB),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Image.asset(
              imagePath,
              height: 100,
              width: 100,
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'FuturaBT',
                fontSize: 28,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            Expanded(
              child: Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14.0,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
void openMyAlertDialog(BuildContext context) {
  AlertDialog dialog = AlertDialog(
    titlePadding: EdgeInsets.zero,
    shape: const RoundedRectangleBorder(),
    title: Container(
      color: const Color(0xFF3498DB),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 35),
      child: const Text(
        'À propos de MathS2',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'FuturaBT',
          color: Colors.white,
        ),
      ),
    ),
    content: const SingleChildScrollView(
      child: Text(
          ' L\'objectif principal de MathS2 est de fournir un accès facile à des résumés de thèmes détaillés et des exercices  variés et pertinents des programmes de 1S2 et TS2.\n MathS2  a été développée avec l\'ambition de rendre les mathématiques plus accessibles, en offrant une interface intuitive et un contenu de qualité.\n Si vous aimez cette appli, n\'hésitez pas à laisser une (bonne) note sur  la fiche de l\'application.'),
    ),
    actions: [
      Wrap(
          alignment: WrapAlignment.end,
          crossAxisAlignment: WrapCrossAlignment.end,
          direction: Axis.vertical,
          children: [
            TextButton(
              onPressed: () {},
              child: Text('Fiche de l\'application'.toUpperCase()),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Contactez-nous'.toUpperCase()),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Fermer'.toUpperCase()),
            ),
          ])
    ],
  );

  showDialog(
      context: context,
      builder: (BuildContext context) {
        return dialog;
      });
}