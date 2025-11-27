import 'package:flutter/material.dart';

class CountryDetailPage extends StatelessWidget {
  final Map<String, dynamic> country;

  const CountryDetailPage({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    final countryName = country['name'] ?? 'Inconnu';
    final flag = country['flag'] ?? '🏴';
    final capital = country['capital'] ?? 'Inconnue';
    final population = country['population'] ?? 0;
    final area = country['area'] ?? 0;
    final language = country['language'] ?? 'Inconnue';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          countryName,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Drapeau en grand format
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
                border: Border.all(
                  color: Colors.grey.shade300,
                  width: 1,
                ),
              ),
              child: Center(
                child: Text(
                  flag,
                  style: const TextStyle(fontSize: 100),
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Carte d'informations
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    // Capitale
                    _buildInfoRow(
                      icon: Icons.location_city,
                      title: 'Capitale',
                      value: capital,
                    ),
                    const Divider(),

                    // Population
                    _buildInfoRow(
                      icon: Icons.people,
                      title: 'Population',
                      value: _formatPopulation(population),
                    ),
                    const Divider(),

                    // Superficie
                    _buildInfoRow(
                      icon: Icons.landscape,
                      title: 'Superficie',
                      value: _formatArea(area),
                    ),
                    const Divider(),

                    // Langue officielle
                    _buildInfoRow(
                      icon: Icons.language,
                      title: 'Langue officielle',
                      value: language,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Section supplémentaire (optionnelle)
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      'Informations détaillées',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Ces informations proviennent de notre base de données et sont mises à jour régulièrement.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: Colors.blue.shade700,
            size: 24,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatPopulation(int population) {
    if (population >= 1000000) {
      final millions = (population / 1000000);
      return '${millions.toStringAsFixed(1)} million${millions >= 2 ? 's' : ''} d\'habitants';
    } else if (population >= 1000) {
      final milliers = (population / 1000);
      return '${milliers.toStringAsFixed(0)} mille habitants';
    }
    return '$population habitants';
  }

  String _formatArea(double area) {
    if (area >= 1000000) {
      return '${(area / 1000000).toStringAsFixed(1)} million km²';
    } else if (area >= 1000) {
      return '${(area / 1000).toStringAsFixed(0)} mille km²';
    }
    return '${area.toStringAsFixed(0)} km²';
  }
}