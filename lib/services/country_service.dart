import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/country.dart';

class CountryService {
  static const String _baseUrl = 'https://restcountries.com/v3.1';
  
  static Future<List<Country>> getAllCountries() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/all'));
      
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Country.fromJson(json)).toList();
      } else {
        throw Exception('Erreur lors du chargement des pays');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }
  
  static Future<List<Country>> getCountriesByRegion(String region) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/region/$region'));
      
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Country.fromJson(json)).toList();
      } else {
        throw Exception('Erreur lors du chargement des pays de la région $region');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }
  
  static Future<Country?> getCountryByName(String name) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/name/$name'));
      
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        if (data.isNotEmpty) {
          return Country.fromJson(data.first);
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}