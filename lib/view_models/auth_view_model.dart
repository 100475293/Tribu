import 'package:flutter/material.dart';

class AuthViewModel extends ChangeNotifier {
  // Estado privado
  bool _isAuthenticated = false;
  Map<String, dynamic>? _user;

  // Getters para acceder desde las vistas
  bool get isAuthenticated => _isAuthenticated;
  Map<String, dynamic>? get user => _user;

  // Función temporal para simular login
  void login() {
    _isAuthenticated = true;
    _user = {
      'name': 'Mario',
      'email': 'mario@email.com',
    };
    notifyListeners(); // Esto es el equivalente al "setState" global
  }

  void logout() {
    _isAuthenticated = false;
    _user = null;
    notifyListeners();
  }
}