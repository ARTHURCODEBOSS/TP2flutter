import 'package:flutter/material.dart';
import 'package:deuxieme_td/services/openweathermap_api.dart';
import 'package:deuxieme_td/services/weather.dart';
class WeatherPage extends StatefulWidget {
  const WeatherPage({
    required this.locationName,
    required this.latitude,
    required this.longitude,
    super.key,
  });

  final String locationName;
  final double latitude;
  final double longitude;

  @override
  State<WeatherPage> createState() => _WeatherPageState();

}

class _WeatherPageState extends State<WeatherPage> {
  @override
  Widget build(BuildContext context) {
    Future<Weather> _Future = OpenWeatherMapApi.getWeather(widget.latitude, widget.longitude);

    Scaffold(body: 
    FutureBuilder(future: future, builder: builder)
    );
    
    return const Placeholder();
  }
}