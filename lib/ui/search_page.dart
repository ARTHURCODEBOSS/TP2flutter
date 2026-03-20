import 'package:deuxieme_td/services/openweathermap_api.dart';
import 'package:deuxieme_td/services/location.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String query = '';
  Future<List<Location>>? _searchFuture;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recherche'),
      ),
      body: Column(
        children: [
          
          TextField(
            decoration: const InputDecoration(
              labelText: 'Entrez le nom d\'une ville',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (String value){
              setState(() {
                query = value;
              });
            }
            ,
          ),
          ElevatedButton(
            onPressed: () {
              final api = context.read<OpenWeatherMapApi>();
              setState(() {
                _searchFuture = api.searchLocations(query);
              });
            },
            child: const Text('Lancer la recherche'),
          ),
          FutureBuilder<List<Location>>(
            future: _searchFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator();
              }

              if (snapshot.hasError) {
                return Text('Une erreur est survenue.\n${snapshot.error}');
              }

              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Text('Aucun résultat pour cette recherche.');
              }

              return Column(
                children: snapshot.data!.map((loc) => Text('${loc.name}, ${loc.country}')).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}