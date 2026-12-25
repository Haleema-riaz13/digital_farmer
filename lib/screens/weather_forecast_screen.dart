import 'package:flutter/material.dart';
import 'dart:ui';

class WeatherForecastScreen extends StatefulWidget {
  final String selectedLanguage;
  const WeatherForecastScreen({super.key, this.selectedLanguage = 'English'});

  @override
  State<WeatherForecastScreen> createState() => _WeatherForecastScreenState();
}

class _WeatherForecastScreenState extends State<WeatherForecastScreen> {
  @override
  Widget build(BuildContext context) {
    // Logic to switch the AppBar title based on the selected language
    String title = widget.selectedLanguage == "Urdu" ? "موسم کی صورتحال" : "Weather Forecast";

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E0A),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 2)),
        backgroundColor: Colors.transparent, // Transparent AppBar for a modern look
        elevation: 0,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // GLOW EFFECT:
          // Positioned a soft blue glow in the background.
          // Used .withValues(alpha: 0.1) instead of .withOpacity for better performance.
          Positioned(top: -50, left: -50, child: _buildGlow(Colors.blueAccent.withValues(alpha: 0.1))),

          // SCROLLABLE CONTENT:
          // Contains the main weather card, mini details grid, and the weekly forecast list.
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 120, 20, 40),
            child: Column(
              children: [
                _buildMainWeatherCard(),
                const SizedBox(height: 25),
                _buildWeatherDetailsGrid(),
                const SizedBox(height: 25),
                _buildWeeklyForecast(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET: MAIN WEATHER CARD
  // Displays the City name, Weather Icon, Temperature, and Condition.
  Widget _buildMainWeatherCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        // Gradient background with alpha transparency using .withValues
        gradient: LinearGradient(colors: [const Color(0xFF1B5E20), const Color(0xFF0A0E0A).withValues(alpha: 0.5)]),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          const Text("Lahore, Pakistan", style: TextStyle(color: Colors.white70, fontSize: 16)),
          const SizedBox(height: 10),
          const Icon(Icons.cloudy_snowing, color: Color(0xFFC5FF4A), size: 80),
          const SizedBox(height: 10),
          const Text("32°C", style: TextStyle(color: Colors.white, fontSize: 64, fontWeight: FontWeight.w900)),
          Text(widget.selectedLanguage == "Urdu" ? "آج بارش کا امکان ہے" : "Cloudy with a chance of rain",
              style: const TextStyle(color: Colors.white60, fontSize: 14)),
        ],
      ),
    );
  }

  // WIDGET: WEATHER DETAILS GRID
  // Displays Humidity, Wind Speed, and UV Index in a horizontal row.
  Widget _buildWeatherDetailsGrid() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _weatherMiniTile(Icons.water_drop, "85%", "Humidity"),
        _weatherMiniTile(Icons.air, "12 km/h", "Wind"),
        _weatherMiniTile(Icons.wb_sunny, "Low", "UV Index"),
      ],
    );
  }

  // HELPER: MINI TILE BUILDER
  // Creates individual small boxes for specific weather metrics.
  Widget _weatherMiniTile(IconData icon, String val, String label) {
    return Container(
      width: 100, padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: const Color(0xFF161D16), borderRadius: BorderRadius.circular(20)),
      child: Column(children: [
        Icon(icon, color: const Color(0xFFC5FF4A), size: 20),
        const SizedBox(height: 8),
        Text(val, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10)),
      ]),
    );
  }

  // WIDGET: WEEKLY FORECAST
  // Displays a list of upcoming days with temperature ranges and icons.
  Widget _buildWeeklyForecast() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFF161D16), borderRadius: BorderRadius.circular(30)),
      child: Column(
        children: List.generate(5, (index) => ListTile(
          leading: Text("Day ${index + 1}", style: const TextStyle(color: Colors.white70)),
          trailing: const Text("28°C / 31°C", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          title: const Icon(Icons.wb_cloudy_rounded, color: Colors.blueAccent),
        )),
      ),
    );
  }

  // HELPER: GLOW BACKGROUND EFFECT
  // Creates a blurred circular glow using BackdropFilter for a premium UI feel.
  Widget _buildGlow(Color color) => Container(
      width: 300,
      height: 300,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
          child: Container()
      )
  );
}