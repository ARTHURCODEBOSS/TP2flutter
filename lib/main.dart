import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:deuxieme_td/ui/search_page.dart';
import 'package:deuxieme_td/services/openweathermap_api.dart';
import 'config.dart';
void main() {
  runApp(
    Provider(
      create: (_) => OpenWeatherMapApi(apiKey: openWeatherMapApiKey),
      child: const WeatherApp(),
    ),
    
  );
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      title: 'Weather App',
      theme: ThemeData.dark(),
      home: const SearchPage(),
    );
  }
}
