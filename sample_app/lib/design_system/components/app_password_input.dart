import 'package:flutter/material.dart';
import 'app_input.dart';

/// Input de senha com toggle de visibilidade
class AppPasswordInput extends StatefulWidget {
  final String? label;
  final String? placeholder;
  final String? errorText;
  final TextEditingController? controller;

  const AppPasswordInput({
    super.key,
    this.label,
    this.placeholder,
    this.errorText,
    this.controller,
  });

  @override
  State<AppPasswordInput> createState() => _AppPasswordInputState();
}

class _AppPasswordInputState extends State<AppPasswordInput> {
  bool _obscureText = true;

  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppInput(
      label: widget.label,
      placeholder: widget.placeholder,
      errorText: widget.errorText,
      controller: widget.controller,
      obscureText: _obscureText,
      suffixIcon: Icon(
        _obscureText ? Icons.visibility_off : Icons.visibility,
      ),
      onSuffixIconPressed: _toggleVisibility,
    );
  }
}