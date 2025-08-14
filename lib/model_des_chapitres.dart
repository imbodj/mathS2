


import 'package:flutter/material.dart';

class Chapter {
  final String title;
  final String description;
  final List<Widget> summary; // Accepte maintenant à la fois DefinitionWidget et Text
  final String exercises;
  final String solutions;


  Chapter({
    required this.title,
    required this.description,
    required this.summary,
    required this.exercises,
    required this.solutions,
  });
}

