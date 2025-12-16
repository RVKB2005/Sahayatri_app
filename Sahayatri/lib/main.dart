import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:sahayatri/screens/splash_screen.dart';
import 'package:sahayatri/screens/auth/login_screen.dart';
import 'package:sahayatri/screens/vendors/dashboard.dart';
import 'package:sahayatri/screens/travel/guidelist.dart';
import 'package:sahayatri/screens/vendors/vendor_registration.dart';
import 'package:sahayatri/screens/guide/guide_certification_hub.dart';
import 'package:sahayatri/widgets/main_layout.dart';
import 'package:sahayatri/services/api_cache_service.dart';
import 'package:sahayatri/services/voice_service.dart';
import 'package:sahayatri/services/command_handler.dart';
import 'package:sahayatri/services/translation_manager.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/theme_provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'i18n/strings.g.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'dart:io' show Platform;
import 'package:flutter/services.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables
  try {
    await dotenv.load(fileName: ".env");
    debugPrint('Environment variables loaded successfully');
    debugPrint('Available env vars: ${dotenv.env.keys.toList()}');
  } catch (e) {
    debugPrint('Error loading .env file: $e');
  }

  // Initialize Hive for offline caching
  await ApiCacheService.init();
  debugPrint('Hive cache initialized');

  // Initialize translation manager (uses Hive for caching)
  final translationManager = TranslationManager();
  await translationManager.init();
  debugPrint('Translation manager initialized');

  final mapsKey = dotenv.env['GOOGLE_MAPS_API_KEY'];
  if (mapsKey != null && mapsKey.isNotEmpty) {
    if (Platform.isIOS) {
      const platform = MethodChannel('com.example.sahayatri/config');
      try {
        await platform.invokeMethod('setGoogleMapsApiKey', {
          'apiKey': mapsKey,
        });
      } on PlatformException catch (e) {
        debugPrint('Failed to pass Google Maps API key to native: ${e.message}');
      }
    }
  } else {
    debugPrint('Google Maps API key not found in .env');
  }

  final connectivityResult = await Connectivity().checkConnectivity();
  if (connectivityResult == ConnectivityResult.none) {
    debugPrint('No internet connection');
  }

  // Initialize voice service
  final voiceService = VoiceService();
  await voiceService.init();
  debugPrint('Voice service initialized: ${voiceService.isAvailable}');

  runApp(
    TranslationProvider(
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
          ChangeNotifierProvider.value(value: voiceService),
          ChangeNotifierProvider.value(value: translationManager),
          Provider<CommandHandler>(create: (_) => CommandHandler()),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

// Helper widget to handle app routing
class AppRouter extends StatefulWidget {
  const AppRouter({super.key});

  @override
  State<AppRouter> createState() => _AppRouterState();
}

class _AppRouterState extends State<AppRouter> {
  @override
  void initState() {
    super.initState();
    // Check auth state when app starts
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AuthProvider>(context, listen: false).checkAuthState();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    
    // Show loading indicator while checking auth state
    if (authProvider.isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    // Check if user is logged in
    final isLoggedIn = authProvider.user != null;
    
    // If user is logged in, go to MainLayout (bottom nav container), otherwise show login
    return isLoggedIn ? const MainLayout() : const LoginScreen();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  // Helper method to handle back button press

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'SahaYatri',
          theme: themeProvider.lightTheme,
          darkTheme: themeProvider.darkTheme,
          themeMode: themeProvider.themeMode,
          locale: LocaleSettings.currentLocale.flutterLocale,
          supportedLocales: AppLocaleUtils.supportedLocales,
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          // Use onGenerateRoute for better route management
          onGenerateRoute: (settings) {
            // This handles back button behavior
            return MaterialPageRoute(
              builder: (context) => const AppRouter(),
              settings: settings,
            );
          },
          // Keep these routes for direct navigation if needed
          routes: {
            '/': (context) => const SplashScreen(),
            '/login': (context) => const LoginScreen(),
            '/dashboard': (context) => const VendorDashboardScreen(),
            '/onboard': (context) => const VendorRegistrationPage(),
            '/main': (context) => const MainLayout(),
            '/travel/guides': (context) => const GuideListScreen(),
            '/guide/certification': (context) => const GuideCertificationHub(),
          },
        );
      },
    );
  }
}
