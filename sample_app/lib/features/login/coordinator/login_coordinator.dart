import 'package:flutter/material.dart';

/// Coordinator da tela de Login (gerencia navegação)
class LoginCoordinator {
  // Navega para Home após login
  void navigateToHome(BuildContext context) {
    Navigator.pushReplacementNamed(context, '/home');
  }
}