class WeatherModel {
  final String cityName;
  final double temperature;
  final String description;
  final String icon;
  final int humidity;
  final double windSpeed;
  final int pressure;
  final String country;

  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.country,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final weather = json['weather'][0];
    final main = json['main'];
    final wind = json['wind'] ?? {};
    final sys = json['sys'] ?? {};

    return WeatherModel(
      cityName: json['name'] ?? 'Unknown',
      temperature: (main['temp'] ?? 0).toDouble(),
      description: weather['description'] ?? 'Unknown',
      icon: weather['icon'] ?? '01d',
      humidity: main['humidity'] ?? 0,
      windSpeed: (wind['speed'] ?? 0).toDouble(),
      pressure: main['pressure'] ?? 0,
      country: sys['country'] ?? 'Unknown',
    );
  }

  // Helper method to get icon URL
  String get iconUrl => 'https://openweathermap.org/img/wn/$icon@2x.png';

  // Helper method to get temperature in Celsius
  String get temperatureCelsius => '${temperature.toStringAsFixed(1)}°C';

  // Helper method to get wind speed in km/h
  String get windSpeedKmh => '${(windSpeed * 3.6).toStringAsFixed(1)} km/h';

  // Helper method to get formatted description
  String get formattedDescription => description[0].toUpperCase() + description.substring(1);
}
