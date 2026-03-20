import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'location.dart';
import 'package:deuxieme_td/services/weather.dart';

class OpenWeatherMapApi {
  OpenWeatherMapApi({
    required this.apiKey,
    this.units = 'metric',
    this.lang = 'fr',
  });

  static const String baseUrl = 'https://api.openweathermap.org';

  final String apiKey;
  final String units;
  final String lang;

  String getIconUrl(String icon) {
    return 'https://openweathermap.org/img/wn/$icon@4x.png';
  }

  Future<List<Location>> searchLocations(String query, {int limit = 5}) async {
    if (query.trim().isEmpty) {
      return <Location>[];
    }

    final uri = Uri.parse(
        '$baseUrl/geo/1.0/direct?q=${Uri.encodeComponent(query)}&limit=$limit&appid=$apiKey&lang=$lang');

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw HttpException('Erreur API: ${response.statusCode}');
    }

    final List<dynamic> data = json.decode(response.body) as List<dynamic>;

    return data
        .map((dynamic item) {
          final Map<String, dynamic> map = item as Map<String, dynamic>;
          return Location(
            name: map['name'] as String? ?? '',
            lat: (map['lat'] as num).toDouble(),
            lon: (map['lon'] as num).toDouble(),
            country: map['country'] as String? ?? '',
          );
        })
        .toList();
  }

  static Future<Weather> getWeather(double lat, double lon) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/data/2.5/weather?appid=$apiKey&lat=$lat&lon=$lon&units=$units&lang=$lang',
      ),
    );

    if (response.statusCode == HttpStatus.ok) {
      final Map<String, dynamic> data =
          json.decode(response.body) as Map<String, dynamic>;
      return Weather.fromJson(data);
    }

    throw Exception(
        'Impossible de récupérer les données météo (HTTP ${response.statusCode})');
  }

    
}

