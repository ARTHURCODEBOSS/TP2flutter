import 'dart:ffi';

class Weather {
  Weather({
    required this.main,
    required this.description,
    required this.icon,
    required this.temperature,
  });

  final String main;
  final String description;
  final String icon;
  final double temperature;

  Weather.fromJson(Map<String, dynamic> json)
      : this(
          main: json['weather'][0]['main'] as String,
          description: json['weather'][0]['description'] as String,
          icon: json['weather'][0]['icon'] as String,
          temperature: (json['main']['temp'] as num).toDouble(),
        );
}
