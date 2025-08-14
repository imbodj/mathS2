import 'package:flutter/material.dart';
import 'package:latext/latext.dart';

class EnvWidget extends StatelessWidget {
  final String envTitle;
  final List<String> envEnonce;

  const EnvWidget( {
    super.key,
    required this.envTitle,
    required this.envEnonce,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue.shade50, // Utilisez la couleur optionnelle ou une couleur par défaut
        border: const Border(
          left: BorderSide(
            color: Colors.blueAccent,
            width: 7,
          ),
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(16.0),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            envTitle,
            style:  const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
                color: Colors.blue,
            ),
          ),
          const SizedBox(height: 10),
          ...envEnonce.map((point) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: LaTexT(
              laTeXCode: Text(
                point,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          )),
        ],
      ),
    );
  }
}




class Exemple extends StatelessWidget {
  final String exempleTitle;
  final List<String> exempleEnonce;

  const Exemple( {
    super.key,
    required this.exempleTitle,
    required this.exempleEnonce,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.green.shade50, // Utilisez la couleur optionnelle ou une couleur par défaut
        border: const Border(
          left: BorderSide(
            color: Colors.green,
            width: 7,
          ),
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(16.0),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            exempleTitle,
            style:  const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.green
            ),
          ),
          const SizedBox(height: 10),
          ...exempleEnonce.map((point) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: LaTexT(
              laTeXCode: Text(
                point,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          )),
        ],
      ),
    );
  }
}


class Remarque extends StatelessWidget {
  final String  remarqueTitle;
  final List<String> remarqueEnonce;

  const Remarque( {
    super.key,
    required this.remarqueTitle,
    required this.remarqueEnonce,

  });

  @override
  Widget build(BuildContext context) {
    return  Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            remarqueTitle,
            style:  const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          ...remarqueEnonce.map((point) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: LaTexT(
              laTeXCode: Text(
                point,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          )),
        ],
      );

  }
}


class Section extends StatelessWidget {
  final String data;

  const Section (this.data, {super.key});

  @override
  Widget build(BuildContext context) {
    return textWithStyle(data);
  }

  // Méthode qui renvoie un widget Text avec un style défini
  Widget textWithStyle(String data) {
    return Text(
      data,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Color(0xFF217DBB),
      ),
    );
  }
}

