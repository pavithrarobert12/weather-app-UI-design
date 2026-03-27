import 'package:flutter/material.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          /// Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/background.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// Light Overlay
          Container(
            color: Colors.white.withOpacity(0.7),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    /// Logo
                    Image.asset("assets/images/logo.png", height: 60),

                    const SizedBox(height: 20),

                    /// City Name
                    const Text(
                      "Chennai",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// Weather Icon
                    Image.asset("assets/images/sun.png", height: 120),

                    const SizedBox(height: 10),

                    /// Temperature
                    const Text(
                      "32°C",
                      style: TextStyle(
                        fontSize: 55,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),

                    const Text(
                      "Sunny",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// Weather Details Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          )
                        ],
                      ),
                      child: Column(
                        children: [

                          /// Row 1
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: const [
                              WeatherInfo(
                                icon: Icons.thermostat,
                                title: "Temp",
                                value: "32°C",
                              ),
                              WeatherInfo(
                                icon: Icons.water_drop,
                                title: "Humidity",
                                value: "60%",
                              ),
                              WeatherInfo(
                                icon: Icons.air,
                                title: "Wind",
                                value: "15 km/h",
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// 4 Day Forecast Title
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "4-Day Forecast",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    /// Forecast Cards
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: const [
                        ForecastCard(day: "Tue", temp: "30°C"),
                        ForecastCard(day: "Wed", temp: "28°C"),
                        ForecastCard(day: "Thu", temp: "29°C"),
                        ForecastCard(day: "Fri", temp: "31°C"),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class WeatherInfo extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const WeatherInfo({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 30, color: Colors.orange),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}

class ForecastCard extends StatelessWidget {
  final String day;
  final String temp;

  const ForecastCard({
    super.key,
    required this.day,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
          )
        ],
      ),
      child: Column(
        children: [
          Text(
            day,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          const Icon(Icons.wb_sunny, color: Colors.orange),
          const SizedBox(height: 8),
          Text(
            temp,
            style: const TextStyle(color: Colors.black),
          ),
        ],
      ),
    );
  }
}