import 'package:flutter/material.dart';
import '../../../core/utils/view_state.dart';

/// ViewModel da tela de Login
class LoginViewModel extends ChangeNotifier {
  // Estado da view
  ViewState _state = ViewState.initial;
  ViewState get state => _state;

  // Mensagem de erro
  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // Controller do input de nome
  final TextEditingController nameController = TextEditingController();

  // Valida e faz "login"
  Future<void> login() async {
    final name = nameController.text.trim();

    // Validação simples
    if (name.isEmpty) {
      _errorMessage = 'Digite seu nome';
      _state = ViewState.error;
      notifyListeners();
      return;
    }

    // Simula loading (em um app real, faria autenticação)
    _state = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    // Sucesso
    _state = ViewState.success;
    notifyListeners();
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }
}