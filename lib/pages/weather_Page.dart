import 'package:flutter/material.dart';
import 'package:flutter_application_mini_weather/modles/services/weather_service.dart';
import 'package:flutter_application_mini_weather/modles/weather_model.dart';
import 'package:lottie/lottie.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  //api keys
  final _weatherService = WeatherService('1795d90556332dec42f6837b4b258afa');
  Weather? _weather;
  //fetch weather
  Future<void>fetchWeather() async { 
    //get the current city
    //get weather for city
    // try {
          String cityName = await _weatherService.getCurrentCity();

      final weather = await _weatherService.getWeather(cityName);
      setState(() {
        _weather = weather;
      });
    // }
    //any error
    // catch (e) {
    //   print(e);
    // }
  }

  // weather animations
  @override
  void initState() {
    super.initState();
    fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //cityname
          Text(_weather?.cityName ?? "loading city.."),
          //animation
          // Lottie.asset('assets/Weather-windy.json'),
          //temperature
          Text('${_weather?.temperature.round()} °C'),
        ],
      ),
    );
  }
}
