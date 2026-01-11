import 'package:flutter/material.dart';
import 'models/weather_model.dart';
import 'services/weather_service.dart';
import 'widgets/weather_card.dart';

void main() {
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Application Météo',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
      ),
      home: const PrevisionInterface(),
    );
  }
}

class PrevisionInterface extends StatefulWidget {
  const PrevisionInterface({super.key});

  @override
  State<PrevisionInterface> createState() => _PrevisionInterfaceState();
}

class _PrevisionInterfaceState extends State<PrevisionInterface> {
  final TextEditingController _villeController = TextEditingController();
  final WeatherService _weatherService =
      WeatherService('c83e76669cc187c4bc823fde83ff6233');

  WeatherData? _weatherData;
  bool _isLoading = false;
  String _messageErreur = '';

  Future<void> _recupererDonnees() async {
    final ville = _villeController.text.trim();
    if (ville.isEmpty) {
      setState(() {
        _messageErreur = 'Veuillez saisir une ville';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _messageErreur = '';
      _weatherData = null;
    });

    try {
      final data = await _weatherService.fetchWeather(ville);
      setState(() {
        _weatherData = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _messageErreur = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Météo D-CLIC',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF6A11CB),
              Color(0xFF2575FC),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                  child: TextField(
                    controller: _villeController,
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      hintText: 'Chercher une ville...',
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 15),
                      suffixIcon: Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: CircleAvatar(
                          backgroundColor: Colors.deepPurple,
                          child: IconButton(
                            icon: const Icon(Icons.search, color: Colors.white),
                            onPressed: _recupererDonnees,
                          ),
                        ),
                      ),
                    ),
                    onSubmitted: (_) => _recupererDonnees(),
                  ),
                ),
                const SizedBox(height: 40),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  child: _buildContent(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Column(
        key: ValueKey('loading'),
        children: [
          SizedBox(height: 50),
          CircularProgressIndicator(color: Colors.white),
          SizedBox(height: 20),
          Text('Chargement...', style: TextStyle(color: Colors.white)),
        ],
      );
    }

    if (_messageErreur.isNotEmpty) {
      return Container(
        key: const ValueKey('error'),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          _messageErreur,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          textAlign: TextAlign.center,
        ),
      );
    }

    if (_weatherData != null) {
      return WeatherCard(
        key: const ValueKey('data'),
        weather: _weatherData!,
      );
    }

    return const Column(
      key: ValueKey('empty'),
      children: [
        SizedBox(height: 50),
        Icon(Icons.cloud_queue, size: 100, color: Colors.white54),
        SizedBox(height: 20),
        Text(
          'Entrez une ville pour voir la météo',
          style: TextStyle(color: Colors.white70, fontSize: 18),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
