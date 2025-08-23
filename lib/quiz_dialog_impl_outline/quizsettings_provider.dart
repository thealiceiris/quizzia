import 'package:flutter/material.dart';

class QuizSettings extends ChangeNotifier {
  String _difficulty = "Easy";

  String get difficulty => _difficulty;

  void setDifficulty(String value) {
    _difficulty = value;
    notifyListeners(); 
  }
}
