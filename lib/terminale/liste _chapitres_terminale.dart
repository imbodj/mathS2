import 'package:flutter/material.dart';
import '../chapter_exercises.dart';
import '../chapter_summary.dart';
import '../home_page.dart';
import '../model_des_chapitres.dart';
import 'liste_des_themes.dart';

class ChapterListPageTerminale extends StatefulWidget {
  const ChapterListPageTerminale({super.key});

  @override
  State<ChapterListPageTerminale> createState() =>
      _ChapterListPageTerminaleState();
}

class _ChapterListPageTerminaleState extends State<ChapterListPageTerminale> {


  @override
  void initState() {
    super.initState();
  }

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
                child: Text('Terminale S2',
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
        separatorBuilder: (context, index) =>
        const Divider(height: 5, color: Colors.transparent),
        itemCount: chapters.length,
        itemBuilder: (context, index) {
          final chapter = chapters[index];
          return SizedBox(
            height: 400,
            child: Card(
              margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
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
                    Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 20),
                      child: Text(
                        chapter.description,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                           color:   Color(0xFF333333) // Gris foncé
                        ),
                      ),
                    ),
                    _createSummaryButton(context, chapter, index),
                    _createExoButton(context, chapter, index),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _createSummaryButton(BuildContext context, Chapter chapter, int index) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
      child: SizedBox(
        width: 250,
        child: TextButton(
          style: ButtonStyle(
            backgroundColor:
            WidgetStateProperty.all(const Color(0xFF217DBB)),
            overlayColor: WidgetStateProperty.all(Colors.white12),
            shape: WidgetStateProperty.all(const RoundedRectangleBorder()),
            padding: WidgetStateProperty.all(
                const EdgeInsets.symmetric(horizontal: 20)),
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
            await Future.delayed(const Duration(seconds: 3));

            // Navigate to the summary page
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChapterSummaryPage(chapter: chapter),
              ),
            );

            // Dismiss the loading dialog
            Navigator.pop(context);
          },
          child: Text(
            'L\'essentiel du thème'.toUpperCase(),
            style: const TextStyle(
                fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget _createExoButton(BuildContext context, Chapter chapter, int index) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
      child: SizedBox(
        width: 250,
        child: TextButton(
          style: ButtonStyle(
            backgroundColor:
            WidgetStateProperty.all(const Color(0xFF3CA797)),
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
            await Future.delayed(const Duration(seconds: 3));

            // Navigate to the exercises page
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChapterExercisesPage(chapter: chapter),
              ),
            );

            // Dismiss the loading dialog
            Navigator.pop(context);
          },
          child: Text(
            'Les Exercices'.toUpperCase(),
            style: const TextStyle(
                fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }




}