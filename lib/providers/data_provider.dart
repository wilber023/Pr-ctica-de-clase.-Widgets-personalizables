import 'package:flutter/material.dart';

class DataProvider with ChangeNotifier {
  String _nombre = '';
  int _contador = 0;

  String get nombre => _nombre;
  int get contador => _contador;

  void cambiarNombre(String nuevoNombre) {
    _nombre = nuevoNombre;
    notifyListeners();
  }

  void incrementar() {
    _contador++;
    notifyListeners();
  }

  void decrementar() {
    _contador--;
    notifyListeners();
  }
}