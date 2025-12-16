# Weather and Air Quality Integration Setup

## Overview
This implementation integrates real-time weather data from OpenWeatherMap and air quality data from AQICN into the Sahayatri travel app.

## 🚀 Quick Setup

### 1. Add Your API Keys
Edit the `.env` file in your project root and replace the placeholder values:

```env
# Weather and Air Quality API Keys
OPENWEATHERMAP_API_KEY=your_actual_openweathermap_api_key_here
AQICN_API_KEY=your_actual_aqicn_api_key_here

# Gemini AI API Key
GEMINI_API_KEY=your_actual_gemini_api_key_here
```

### 2. Get API Keys

#### OpenWeatherMap API Key
1. Visit [OpenWeatherMap](https://openweathermap.org/api)
2. Sign up for a free account
3. Navigate to API Keys section
4. Copy your API key to the `.env` file

#### AQICN API Key
1. Visit [AQICN API](https://aqicn.org/api/)
2. Request a free API token
3. Copy your token to the `.env` file

#### Gemini AI API Key
1. Visit [Google AI Studio](https://aistudio.google.com/app/apikey)
2. Sign in with your Google account
3. Create a new API key
4. Copy your API key to the `.env` file

### 3. Build and Run
```bash
flutter clean
flutter pub get
flutter run
```

## 📱 Features Implemented

### Weather Information
- **Current Temperature**: Real-time temperature in Celsius
- **Weather Description**: Current weather conditions (e.g., "Clear sky", "Few clouds")
- **Location**: City name and country
- **Additional Data**: Humidity, wind speed, pressure

### Air Quality Information
- **AQI Value**: Air Quality Index (0-500 scale)
- **AQI Status**: Color-coded status (Good, Moderate, Unhealthy, etc.)
- **Station Information**: Nearest monitoring station
- **Pollutant Data**: PM2.5, PM10, O3, NO2, SO2, CO levels

### AI Chat Integration
- **Gemini AI**: Powered by Google's Gemini AI model
- **Travel Assistant**: Provides information about Jharkhand tourism
- **Language Support**: Can respond in multiple languages
- **Itinerary Planning**: Helps create custom travel plans

### UI Features
- **Loading Indicators**: Progress bars while fetching data
- **Refresh Functionality**: Tap cards to refresh data
- **Error Handling**: User-friendly error messages
- **Color-coded AQI**: Visual indicators for air quality levels

## 🔧 Technical Implementation

### Files Created/Modified

1. **`lib/services/location_service.dart`**
   - Handles GPS location permissions and positioning
   - Provides current latitude/longitude

2. **`lib/models/weather_model.dart`**
   - Data model for OpenWeatherMap API response
   - Helper methods for temperature formatting

3. **`lib/models/aqi_model.dart`**
   - Data model for AQICN API response
   - AQI status and color coding logic

4. **`lib/services/api_service.dart`**
   - HTTP client for both APIs
   - Error handling and validation
   - Environment variable integration

5. **`lib/screens/tourists/home_page.dart`**
   - Enhanced UI with weather and AQI cards
   - Loading states and refresh functionality

6. **`lib/screens/tourists/chat_page.dart`**
   - Updated to use environment variables for Gemini API key
   - Secure API key management

7. **`android/app/src/main/AndroidManifest.xml`**
   - Added location and internet permissions

8. **`ios/Runner/Info.plist`**
   - Added location usage description

9. **`.env`**
   - Environment variables for API keys

## 🎨 UI Components

### Weather Card
- Shows current temperature with weather icon
- Displays weather description and location
- Orange color theme with refresh button

### AQI Card
- Shows AQI value with color-coded status
- Displays air quality level and station name
- Dynamic color based on AQI value:
  - 🟢 0-50: Good (Green)
  - 🟡 51-100: Moderate (Yellow)
  - 🟠 101-150: Unhealthy for Sensitive Groups (Orange)
  - 🔴 151-200: Unhealthy (Red)
  - 🟣 201-300: Very Unhealthy (Purple)
  - 🟤 301+: Hazardous (Maroon)

## 🚨 Error Handling

### Common Issues and Solutions

1. **"Please set your OpenWeatherMap API key"**
   - Add your API key to `.env` file
   - Restart the app

2. **"Location permissions denied"**
   - Grant location permissions in app settings
   - Enable GPS/location services

3. **"Weather data unavailable"**
   - Check internet connection
   - Verify API keys are correct
   - Ensure location services are enabled

4. **Network timeout**
   - Check internet connectivity
   - Try refreshing by tapping the cards

## 🔒 Security Notes

- API keys are stored in `.env` file (not committed to version control)
- Add `.env` to your `.gitignore` file
- Never expose API keys in client-side code

## 📊 API Rate Limits

- **OpenWeatherMap**: 60 calls/minute (free tier)
- **AQICN**: 1000 calls/day (free tier)
- **Gemini AI**: 60 requests/minute (free tier)

## 🧪 Testing

### Mock Data Development
To test without API keys, temporarily modify `ApiService` to return mock data.

### Debug Mode
Enable debug logging to see API responses and errors in the console.

## 🔄 Data Refresh

- **Auto-refresh**: Data loads when app starts
- **Manual refresh**: Tap weather or AQI cards
- **Background refresh**: Can be implemented with timers

## 🌍 Supported Locations

- **Weather**: Global coverage via OpenWeatherMap
- **AQI**: Limited to areas with monitoring stations via AQICN

## 📈 Future Enhancements

- Weather forecast (3-5 days)
- Historical weather data
- Air quality trends
- Weather alerts and notifications
- Integration with trip planning
