class AqiModel {
  final int aqiValue;
  final String stationName;
  final String city;
  final String country;
  final Map<String, double> pollutants;

  AqiModel({
    required this.aqiValue,
    required this.stationName,
    required this.city,
    required this.country,
    required this.pollutants,
  });

  factory AqiModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? {};
    final iaqi = data['iaqi'] ?? {};
    
    return AqiModel(
      aqiValue: data['aqi'] ?? 0,
      stationName: data['city']['name'] ?? 'Unknown Station',
      city: data['city']['name'] ?? 'Unknown City',
      country: data['city']['country'] ?? 'Unknown',
      pollutants: {
        'pm25': (iaqi['pm25']?['v'] ?? 0.0).toDouble(),
        'pm10': (iaqi['pm10']?['v'] ?? 0.0).toDouble(),
        'o3': (iaqi['o3']?['v'] ?? 0.0).toDouble(),
        'no2': (iaqi['no2']?['v'] ?? 0.0).toDouble(),
        'so2': (iaqi['so2']?['v'] ?? 0.0).toDouble(),
        'co': (iaqi['co']?['v'] ?? 0.0).toDouble(),
      },
    );
  }

  // Helper method to get AQI status
  String get aqiStatus {
    if (aqiValue <= 50) return 'Good';
    if (aqiValue <= 100) return 'Moderate';
    if (aqiValue <= 150) return 'Unhealthy for Sensitive Groups';
    if (aqiValue <= 200) return 'Unhealthy';
    if (aqiValue <= 300) return 'Very Unhealthy';
    return 'Hazardous';
  }

  // Helper method to get AQI color (improved visibility)
  String get aqiColor {
    if (aqiValue <= 50) return '#4CAF50'; // Material Green
    if (aqiValue <= 100) return '#FFC107'; // Material Amber
    if (aqiValue <= 150) return '#FF9800'; // Material Orange
    if (aqiValue <= 200) return '#F44336'; // Material Red
    if (aqiValue <= 300) return '#9C27B0'; // Material Purple
    return '#800080'; // Dark Purple (more visible than maroon)
  }

  // Helper method to get AQI background color (lighter version)
  String get aqiBackgroundColor {
    if (aqiValue <= 50) return '#E8F5E8'; // Light Green
    if (aqiValue <= 100) return '#FFF8E1'; // Light Amber
    if (aqiValue <= 150) return '#FFF3E0'; // Light Orange
    if (aqiValue <= 200) return '#FFEBEE'; // Light Red
    if (aqiValue <= 300) return '#F3E5F5'; // Light Purple
    return '#F3E5F5'; // Light Purple
  }

  // Helper method to get AQI text color (optimal contrast)
  String get aqiTextColor {
    if (aqiValue <= 50) return '#2E7D32'; // Dark Green
    if (aqiValue <= 100) return '#F57C00'; // Dark Amber
    if (aqiValue <= 150) return '#E65100'; // Dark Orange
    if (aqiValue <= 200) return '#C62828'; // Dark Red
    if (aqiValue <= 300) return '#6A1B9A'; // Dark Purple
    return '#4A148C'; // Very Dark Purple
  }

  // Helper method to get AQI description
  String get aqiDescription {
    if (aqiValue <= 50) return 'Air quality is satisfactory';
    if (aqiValue <= 100) return 'Air quality is acceptable';
    if (aqiValue <= 150) return 'Sensitive individuals may experience minor effects';
    if (aqiValue <= 200) return 'Everyone may begin to experience health effects';
    if (aqiValue <= 300) return 'Health warnings of emergency conditions';
    return 'Emergency conditions: everyone affected';
  }

  // Helper method to get primary pollutant
  String get primaryPollutant {
    if (pollutants['pm25']! > 35) return 'PM2.5';
    if (pollutants['pm10']! > 50) return 'PM10';
    if (pollutants['o3']! > 0.1) return 'O3';
    if (pollutants['no2']! > 0.1) return 'NO2';
    if (pollutants['so2']! > 0.05) return 'SO2';
    return 'PM2.5';
  }
}
