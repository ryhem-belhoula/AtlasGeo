import 'package:flutter/material.dart';
import 'welcome_page.dart';
import 'country_detail_page.dart';

class CountriesPage extends StatefulWidget {
  const CountriesPage({super.key});

  @override
  State<CountriesPage> createState() => _CountriesPageState();
}

class _CountriesPageState extends State<CountriesPage> {
  // Liste des pays avec leurs informations complètes
  final List<Map<String, dynamic>> _countries = [
    {
      'name': 'France',
      'flag': '🇫🇷',
      'capital': 'Paris',
      'population': 67750000,
      'area': 643801,
      'language': 'Français'
    },
    {
      'name': 'Tunisie',
      'flag': '🇹🇳',
      'capital': 'Tunis',
      'population': 11935763,
      'area': 163610,
      'language': 'Arabe'
    },
    {
      'name': 'Brésil',
      'flag': '🇧🇷',
      'capital': 'Brasília',
      'population': 213993437,
      'area': 8515767,
      'language': 'Portugais'
    },
    {
      'name': 'Italie',
      'flag': '🇮🇹',
      'capital': 'Rome',
      'population': 59554023,
      'area': 301340,
      'language': 'Italien'
    },
    {
      'name': 'Canada',
      'flag': '🇨🇦',
      'capital': 'Ottawa',
      'population': 38005238,
      'area': 9984670,
      'language': 'Anglais, Français'
    },
    {
      'name': 'Australie',
      'flag': '🇦🇺',
      'capital': 'Canberra',
      'population': 25687041,
      'area': 7692024,
      'language': 'Anglais'
    },
    {
      'name': 'Allemagne',
      'flag': '🇩🇪',
      'capital': 'Berlin',
      'population': 83240525,
      'area': 357022,
      'language': 'Allemand'
    },
    {
      'name': 'Espagne',
      'flag': '🇪🇸',
      'capital': 'Madrid',
      'population': 46754778,
      'area': 505990,
      'language': 'Espagnol'
    },
  ];

  List<Map<String, dynamic>> _filteredCountries = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _filteredCountries = _countries;
  }

  void _filterCountries(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredCountries = _countries;
      } else {
        _filteredCountries = _countries.where((country) {
          final name = country['name']!.toString().toLowerCase();
          final capital = country['capital']!.toString().toLowerCase();
          return name.contains(query.toLowerCase()) || 
                 capital.contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  void _showQuitDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Quitter l\'application'),
          content: const Text('Voulez-vous vraiment quitter l\'application ?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Pour le web, on montre un message
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Application fermée - Au revoir !'),
                    backgroundColor: Colors.blue,
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: const Text('Quitter'),
            ),
          ],
        );
      },
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('À propos'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Atlas Géographique',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              SizedBox(height: 10),
              Text('Version 1.0'),
              SizedBox(height: 5),
              Text('Développé avec Flutter'),
              SizedBox(height: 10),
              Text(
                'Cette application vous permet de découvrir les pays du monde avec leurs informations.',
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Fermer'),
            ),
          ],
        );
      },
    );
  }

  String _formatPopulation(int population) {
    if (population >= 1000000) {
      return '${(population / 1000000).toStringAsFixed(1)}M';
    } else if (population >= 1000) {
      return '${(population / 1000).toStringAsFixed(1)}K';
    }
    return population.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Liste des Pays',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
      ),
      drawer: _buildDrawer(context),
      body: Column(
        children: [
          // Barre de recherche
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher un pays...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 12.0,
                ),
              ),
              onChanged: _filterCountries,
            ),
          ),

          // Compteur de résultats
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Text(
                  '${_filteredCountries.length} pays',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                if (_searchQuery.isNotEmpty)
                  Text(
                    'Résultats pour "$_searchQuery"',
                    style: TextStyle(
                      color: Colors.blue.shade600,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 8.0),

          // Liste des pays
          Expanded(
            child: _filteredCountries.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Aucun pays trouvé',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Essayez avec d\'autres termes de recherche',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _filteredCountries.length,
                    itemBuilder: (context, index) {
                      final country = _filteredCountries[index];
                      final countryName = country['name']!;
                      final flag = country['flag']!;
                      final capital = country['capital']!;
                      final population = country['population']!;
                      final area = country['area']!;

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 4.0,
                        ),
                        elevation: 2.0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        child: ListTile(
                          leading: Container(
                            width: 50,
                            height: 35,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.0),
                              border: Border.all(
                                color: Colors.grey.shade300,
                                width: 1.0,
                              ),
                              color: Colors.grey.shade50,
                            ),
                            child: Center(
                              child: Text(
                                flag,
                                style: const TextStyle(fontSize: 20),
                              ),
                            ),
                          ),
                          title: Text(
                            countryName,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text('Capitale: $capital'),
                              Text('Population: ${_formatPopulation(population)}'),
                            ],
                          ),
                          trailing: Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                            color: Colors.grey.shade500,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 8.0,
                          ),
                          onTap: () {
                            // Navigation vers la page de détails
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CountryDetailPage(country: country),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // En-tête du Drawer avec image/icône
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.blue.shade800,
                  Colors.blue.shade600,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.public,
                  size: 50,
                  color: Colors.white,
                ),
                const SizedBox(height: 15),
                const Text(
                  'Atlas Géographique',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '${_countries.length} pays',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // Option Accueil
          ListTile(
            leading: const Icon(
              Icons.home,
              color: Colors.blue,
            ),
            title: const Text(
              'Accueil',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const WelcomePage()),
                (route) => false,
              );
            },
          ),

          // Option À propos
          ListTile(
            leading: const Icon(
              Icons.info,
              color: Colors.green,
            ),
            title: const Text(
              'À propos',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            onTap: () {
              Navigator.pop(context); // Ferme le drawer
              _showAboutDialog();
            },
          ),

          const Divider(),

          // Option Quitter
          ListTile(
            leading: const Icon(
              Icons.exit_to_app,
              color: Colors.red,
            ),
            title: const Text(
              'Quitter',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            onTap: () {
              Navigator.pop(context); // Ferme le drawer
              _showQuitDialog();
            },
          ),

          // Informations supplémentaires en bas du drawer
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              children: [
                Divider(),
                SizedBox(height: 10),
                Text(
                  'Atlas Géographique v1.0',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Découvrez le monde',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}