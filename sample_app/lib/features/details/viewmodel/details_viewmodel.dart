import 'package:flutter/material.dart';
import '../../../data/models/weather_model.dart';

/// ViewModel da tela de Detalhes
class DetailsViewModel extends ChangeNotifier {
  final WeatherModel weather;

  DetailsViewModel({required this.weather});

  // Formata data/hora
  String get formattedDateTime {
    final dateTime = weather.dateTime;
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} às ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}