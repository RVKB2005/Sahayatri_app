import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sahayatri/screens/tourists/emergency.dart';
import 'package:sahayatri/screens/tourists/explore_page.dart';
import 'package:sahayatri/screens/tourists/stay_food_page.dart';
import 'package:sahayatri/screens/tourists/profile_page.dart';
import 'package:sahayatri/screens/tourists/destination_detail_page.dart';

import 'package:provider/provider.dart';
import 'package:sahayatri/models/user_model.dart';
import 'package:sahayatri/providers/auth_provider.dart';
import 'package:sahayatri/screens/tourists/ai_itinerary_planner.dart';
import 'package:sahayatri/screens/travel/guidelist.dart';
import 'package:sahayatri/providers/guide_provider.dart';
import 'package:sahayatri/services/location_service.dart';
import 'package:sahayatri/services/api_service.dart';
import 'package:sahayatri/models/weather_model.dart';
import 'package:sahayatri/models/aqi_model.dart';
import 'package:sahayatri/services/mock_data_service.dart';
import 'package:sahayatri/services/backend_api_service.dart';
import 'package:sahayatri/models/destination_model.dart';
import 'package:sahayatri/screens/tourists/tourism_category_grid_page.dart';
import 'package:sahayatri/i18n/strings.g.dart';
import 'package:sahayatri/widgets/language_picker.dart';
import 'package:sahayatri/screens/tourists/trip_connections_page.dart';

import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _tempDisplay = '--°C';
  String _aqiDisplay = '--';
  WeatherModel? _weather;
  AqiModel? _aqi;
  bool _isLoading = false;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late ScrollController _scrollController;
  bool _isScrolled = false;
  final GlobalKey _galleryKey = GlobalKey();
  
  // Destinations from database
  List<Destination> _destinations = [];
  bool _isLoadingDestinations = false;

  void _scrollToGallery() {
    Scrollable.ensureVisible(
      _galleryKey.currentContext!,
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
    );
  }

  // Helper methods for personalization
  String _getPersonalizedGreeting(BuildContext context, String userName) {
    final hour = DateTime.now().hour;
    final firstName = userName.split(' ').first;

    if (hour < 12) return context.t.home.good_morning(name: firstName);
    if (hour < 17) return context.t.home.good_afternoon(name: firstName);
    return context.t.home.good_evening(name: firstName);
  }

  // Helper method to translate event data
  Map<String, dynamic> _getTranslatedEvent(BuildContext context, Map<String, dynamic> event) {
    final translatedEvent = Map<String, dynamic>.from(event);
    final eventId = event['id'] as String?;
    
    if (eventId == 'e1') {
      translatedEvent['name'] = context.t.home.event_sarhul;
      translatedEvent['description'] = context.t.home.event_sarhul_desc;
    } else if (eventId == 'e2') {
      translatedEvent['name'] = context.t.home.event_karma;
      translatedEvent['description'] = context.t.home.event_karma_desc;
    }
    
    return translatedEvent;
  }

  List<String> _getPersonalizedRecommendations(List<String>? userInterests) {
    if (userInterests == null || userInterests.isEmpty) {
      return ['Popular Destinations', 'Trending Events', 'Local Experiences'];
    }

    final recommendations = <String>[];
    for (final interest in userInterests) {
      switch (interest.toLowerCase()) {
        case 'nature':
          recommendations.addAll([
            'National Parks',
            'Waterfalls',
            'Wildlife Sanctuaries',
          ]);
          break;
        case 'culture':
          recommendations.addAll([
            'Tribal Villages',
            'Heritage Sites',
            'Cultural Events',
          ]);
          break;
        case 'adventure':
          recommendations.addAll([
            'Trekking Routes',
            'Adventure Sports',
            'Camping Sites',
          ]);
          break;
        case 'spiritual':
          recommendations.addAll([
            'Ancient Temples',
            'Spiritual Retreats',
            'Religious Festivals',
          ]);
          break;
        case 'food':
          recommendations.addAll([
            'Local Cuisine',
            'Food Festivals',
            'Traditional Recipes',
          ]);
          break;
        case 'history':
          recommendations.addAll([
            'Historical Monuments',
            'Museums',
            'Archaeological Sites',
          ]);
          break;
      }
    }
    return recommendations.take(6).toList();
  }

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
    _loadWeatherAndAqiData();
    _loadDestinations();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.offset > 50 && !_isScrolled) {
      setState(() => _isScrolled = true);
    } else if (_scrollController.offset <= 50 && _isScrolled) {
      setState(() => _isScrolled = false);
    }
  }

  Future<void> _loadWeatherAndAqiData() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Get current location
      final position = await LocationService.getCurrentLocation();

      // Fetch weather and AQI data simultaneously
      final results = await Future.wait([
        ApiService.fetchWeather(position.latitude, position.longitude),
        ApiService.fetchAqi(position.latitude, position.longitude),
      ]);

      setState(() {
        _weather = results[0] as WeatherModel;
        _aqi = results[1] as AqiModel;
        _tempDisplay = _weather!.temperatureCelsius;
        _aqiDisplay = _aqi!.aqiValue.toString();
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      // Show error message in snackbar
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Weather data unavailable: ${e.toString()}'),
            backgroundColor: Colors.orange,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  Future<void> _loadDestinations() async {
    setState(() {
      _isLoadingDestinations = true;
    });

    try {
      final destinationsData = await BackendApiService.getDestinations();
      setState(() {
        _destinations = destinationsData
            .map((data) => Destination.fromJson(data))
            .toList();
        debugPrint('Destinations: $_destinations');
        _isLoadingDestinations = false;
      });
    } catch (e) {
      setState(() {
        _isLoadingDestinations = false;
      });
      debugPrint('Failed to load destinations: $e');
      // Fallback to mock data if API fails
      setState(() {
        _destinations = MockDataService.places
            .map((place) => Destination(
                  id: int.tryParse(place['id']?.toString().replaceAll('p', '') ?? '0') ?? 0,
                  name: place['name'] ?? '',
                  location: place['location'] ?? '',
                  category: place['category'] ?? '',
                  latitude: place['coordinates']?['lat']?.toDouble() ?? 0.0,
                  longitude: place['coordinates']?['lng']?.toDouble() ?? 0.0,
                  description: place['description'] ?? '',
                  rating: (place['rating'] ?? 4.5).toDouble(),
                  imageUrl: place['image'],
                ))
            .toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final UserModel? user = authProvider.user;

    if (user == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (Navigator.canPop(context)) {
          Navigator.popUntil(context, (route) => route.isFirst);
        }
        Navigator.pushReplacementNamed(context, '/login');
      });

      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.grey[50],
      drawer: _buildModernDrawer(context, user),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AIItineraryPlannerScreen(),
            ),
          );
        },
        backgroundColor: Colors.purple,
        icon: const Icon(Icons.auto_awesome, color: Colors.white),
        label: const Text('AI Planner', style: TextStyle(color: Colors.white)),
      ),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // Modern App Bar with Personalization
          SliverAppBar(
            expandedHeight: 120,
            floating: true,
            elevation: 0,
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
            pinned: _isScrolled,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
              title: Text(
                _getPersonalizedGreeting(context, user.fullName),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.purple.withOpacity(0.1), Colors.white],
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (builder) => EmergencyPage()),
                  );
                },
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.emergency,
                    color: Colors.red,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () => LanguagePicker.show(context),
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.purple.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.language,
                    color: Colors.purple,
                    size: 20,
                  ),
                ),
                tooltip: 'Change Language',
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfilePage(),
                    ),
                  );
                },
                icon: CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.purple.withOpacity(0.1),
                  child: const Icon(
                    Icons.person,
                    color: Colors.purple,
                    size: 18,
                  ),
                ),
              ),
              const SizedBox(width: 16),
            ],
          ),

          // Quick Stats Cards
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Flexible(flex: 1, child: _buildCompactWeatherCard()),
                  const SizedBox(width: 12),
                  Flexible(flex: 1, child: _buildCompactAqiCard()),
                ],
              ),
            ),
          ),

          // Personalized Recommendations
          /*SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.auto_awesome,
                        color: Colors.purple,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Recommended for You',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          // Show all recommendations
                        },
                        child: const Text(
                          'See all',
                          style: TextStyle(color: Colors.purple),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 120,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.only(left: 16, right: 16),
                      itemCount: _getPersonalizedRecommendations([]).length,
                      itemBuilder: (context, index) {
                        final recommendation = _getPersonalizedRecommendations(
                          [],
                        )[index];
                        return InkWell(
                          onTap: () => _handleRecommendationTap(recommendation),
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            width: 120,
                            margin: const EdgeInsets.only(right: 12),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.purple.withOpacity(0.1),
                                  Colors.white,
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Colors.purple.withOpacity(0.2),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    _getRecommendationIcon(recommendation),
                                    color: Colors.purple,
                                    size: 20,
                                  ),
                                  const SizedBox(height: 8),
                                  Flexible(
                                    child: Text(
                                      recommendation,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.purple.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: const Text(
                                      'Explore',
                                      style: TextStyle(
                                        fontSize: 9,
                                        color: Colors.purple,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),*/

          // Quick Actions
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.t.dashboard.quick_actions,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 4,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.85,
                    children: [
                      _buildQuickAction(Icons.map, context.t.common.bottom_nav.explore, Colors.blue, () {
                        debugPrint('Explore clicked - navigating to all destinations');
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const TourismCategoryGridPage(
                              category: 'Destinations',
                            ),
                          ),
                        );
                      }),
                      _buildQuickAction(
                        Icons.person_search,
                        context.t.guides.title,
                        Colors.green,
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ChangeNotifierProvider(
                                create: (context) => GuideProvider(),
                                child: const GuideListScreen(),
                              ),
                            ),
                          );
                        },
                      ),
                      _buildQuickAction(
                        Icons.hotel,
                        context.t.stay_food.title,
                        Colors.orange,
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const StayFoodPage(),
                            ),
                          );
                        },
                      ),
                      _buildQuickAction(
                        Icons.camera_alt,
                        context.t.home.gallery,
                        Colors.pink,
                        () {
                          _scrollToGallery();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Popular Destinations
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.place, color: Colors.red, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        context.t.explore.popular,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      if (_isLoadingDestinations)
                        const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      else
                        IconButton(
                          icon: const Icon(Icons.refresh, size: 20),
                          onPressed: _loadDestinations,
                          color: Colors.purple,
                        ),
                      TextButton(
                        onPressed: () {
                          debugPrint('View all clicked - navigating to all destinations');
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const TourismCategoryGridPage(
                                    category: 'Destinations',
                                  ),
                            ),
                          );
                        },
                        child: Text(
                          context.t.dashboard.view_all,
                          style: const TextStyle(color: Colors.purple),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 200,
                    child: _isLoadingDestinations
                        ? const Center(child: CircularProgressIndicator())
                        : _destinations.isEmpty
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.location_off,
                                        size: 48, color: Colors.grey[400]),
                                    const SizedBox(height: 8),
                                    Text(
                                      context.t.home.no_destinations,
                                      style: TextStyle(color: Colors.grey[600]),
                                    ),
                                    TextButton(
                                      onPressed: _loadDestinations,
                                      child: Text(context.t.common.retry),
                                    ),
                                  ],
                                ),
                              )
                            : ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: _destinations.length > 10
                                    ? 10
                                    : _destinations.length,
                                itemBuilder: (context, index) {
                                  return _buildDestinationCard(
                                    _destinations[index],
                                  );
                                },
                              ),
                  ),
                ],
              ),
            ),
          ),

          // Categories Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.t.explore.categories,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                    child: GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 1.6,
                      children: [
                        _buildCategoryCard(
                          Icons.nature,
                          context.t.home.category_nature,
                          'Nature',
                          Colors.green,
                        ),
                        _buildCategoryCard(
                          Icons.temple_hindu,
                          context.t.home.category_spiritual,
                          'Spiritual',
                          Colors.orange,
                        ),
                        _buildCategoryCard(
                          Icons.museum,
                          context.t.home.category_culture,
                          'Culture',
                          Colors.purple,
                        ),
                        _buildCategoryCard(
                          Icons.restaurant,
                          context.t.home.category_food,
                          'Food',
                          Colors.red,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Upcoming Events
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.t.home.upcoming_events,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ...MockDataService.marketplace['Events']!.take(3).map((
                    event,
                  ) {
                    return _buildModernEventCard(_getTranslatedEvent(context, event));
                  }),
                ],
              ),
            ),
          ),

          // Gallery Section
          SliverToBoxAdapter(
            key: _galleryKey,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.t.home.gallery,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: MockDataService.galleryMedia.length,
                      itemBuilder: (context, index) {
                        return _buildGalleryCard(
                          MockDataService.galleryMedia[index],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Connect with Jharkhand
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.t.home.connect_with_jharkhand,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildSimpleLinkButton(
                        label: context.t.home.social_instagram,
                        url: 'https://www.instagram.com/jharkhandtourism/',
                      ),
                      _buildSimpleLinkButton(
                        label: context.t.home.social_twitter,
                        url: 'https://x.com/VisitJharkhand',
                      ),
                      _buildSimpleLinkButton(
                        label: context.t.home.social_youtube,
                        url: 'https://www.youtube.com/@JharkhandTourism',
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 100), // Bottom padding for FAB
          ),
        ],
      ),
    );
  }

  // Handle recommendation taps
  void _handleRecommendationTap(String recommendation) {
    switch (recommendation.toLowerCase()) {
      case 'national parks':
      case 'waterfalls':
      case 'wildlife sanctuaries':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const TourismCategoryGridPage(category: 'Nature'),
          ),
        );
        break;
      case 'tribal villages':
      case 'heritage sites':
      case 'cultural events':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const TourismCategoryGridPage(category: 'Culture'),
          ),
        );
        break;
      case 'ancient temples':
      case 'spiritual retreats':
      case 'religious festivals':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const TourismCategoryGridPage(category: 'Spiritual'),
          ),
        );
        break;
      case 'local cuisine':
      case 'food festivals':
      case 'traditional recipes':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const TourismCategoryGridPage(category: 'Food'),
          ),
        );
        break;
      case 'historical monuments':
      case 'museums':
      case 'archaeological sites':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const TourismCategoryGridPage(category: 'History'),
          ),
        );
        break;
      case 'trekking routes':
      case 'adventure sports':
      case 'camping sites':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const TourismCategoryGridPage(category: 'Adventure'),
          ),
        );
        break;
      default:
        // Navigate to explore page for generic recommendations
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ExplorePage()),
        );
    }
  }

  // Helper method to get icons for recommendations
  IconData _getRecommendationIcon(String recommendation) {
    switch (recommendation.toLowerCase()) {
      case 'national parks':
      case 'waterfalls':
      case 'wildlife sanctuaries':
      case 'trekking routes':
      case 'camping sites':
        return Icons.nature;
      case 'tribal villages':
      case 'heritage sites':
      case 'cultural events':
      case 'historical monuments':
      case 'museums':
      case 'archaeological sites':
        return Icons.museum;
      case 'ancient temples':
      case 'spiritual retreats':
      case 'religious festivals':
        return Icons.temple_hindu;
      case 'local cuisine':
      case 'food festivals':
      case 'traditional recipes':
        return Icons.restaurant;
      case 'adventure sports':
        return Icons.hiking;
      default:
        return Icons.explore;
    }
  }

  // Modern Quick Action Widget with Animations
  Widget _buildQuickAction(
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      child: GestureDetector(
        onTap: () {
          // Add haptic feedback
          HapticFeedback.lightImpact();
          onTap();
        },
        child: TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 150),
          tween: Tween(begin: 1.0, end: 1.0),
          builder: (context, scale, child) {
            return Transform.scale(
              scale: scale,
              child: Container(
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: color.withOpacity(0.2)),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(icon, color: color, size: 22),
                      ),
                      const SizedBox(height: 6),
                      Flexible(
                        child: Text(
                          label,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: color,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Modern Place Card Widget
  Widget _buildModernPlaceCard(Map<String, dynamic> place) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                image: DecorationImage(
                  image: AssetImage(place['image'] ?? 'assets/jharkhand.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.3)],
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place['name'] ?? 'Unknown',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 12,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          place['location'] ?? '',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 12, color: Colors.orange),
                      const SizedBox(width: 4),
                      Text(
                        (place['rating'] ?? 4.5).toString(),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Destination Card Widget for database destinations
  Widget _buildDestinationCard(Destination destination) {
    final imageProvider = destination.displayImage.startsWith('http')
        ? NetworkImage(destination.displayImage) as ImageProvider
        : AssetImage(destination.displayImage);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DestinationDetailPage(destination: destination),
          ),
        );
      },
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                image: DecorationImage(
                  image: imageProvider,
                  fit: BoxFit.cover,
                  onError: (exception, stackTrace) {},
                ),
              ),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.3)
                        ],
                      ),
                    ),
                  ),
                  if (destination.category.isNotEmpty)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.purple.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          destination.category,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    destination.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 12,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          destination.location,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 12, color: Colors.orange),
                      const SizedBox(width: 4),
                      Text(
                        destination.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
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

  // Modern Category Card Widget
  Widget _buildCategoryCard(
    IconData icon,
    String title,
    String categoryKey,
    Color color,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                TourismCategoryGridPage(category: categoryKey),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
          ),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Explore →',
                style: TextStyle(fontSize: 11, color: color.withOpacity(0.7)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Modern Event Card Widget
  Widget _buildModernEventCard(Map<String, dynamic> event) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(16),
              ),
              image: DecorationImage(
                image: AssetImage(event['image'] ?? 'assets/festival1.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event['name'] ?? 'Event',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    event['description'] ?? '',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.purple.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          event['date'] ?? '',
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.purple,
                          ),
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 12,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimpleLinkButton({required String label, required String url}) {
    return InkWell(
      onTap: () async {
        try {
          final uri = Uri.parse(url);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          } else {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Could not launch $url'),
                  backgroundColor: Colors.red,
                ),
              );
            }
          }
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error launching link: $e'),
                backgroundColor: Colors.red,
              ),
            );
          }
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.purple.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.purple.withOpacity(0.3)),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.purple,
          ),
        ),
      ),
    );
  }

  // Modern Drawer Widget
  Widget _buildModernDrawer(BuildContext context, UserModel user) {
    return Container(
      width: 280,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6A1B9A), Color(0xFF8E24AA), Color(0xFFAB47BC)],
        ),
      ),
      child: Column(
        children: [
          // Header Section
          Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        image: const DecorationImage(
                          image: AssetImage('assets/tourism_logo.jpg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'SAHAYATRI',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            user.fullName,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            user.userType,
                            style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.white,
                        size: 16,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        user.country,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Menu Items
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 20),
                children: [
                  _buildDrawerItem(
                    icon: Icons.home,
                    title: context.t.common.home,
                    onTap: () => Navigator.pop(context),
                    isActive: true,
                  ),
                  _buildDrawerItem(
                    icon: Icons.explore,
                    title: context.t.common.bottom_nav.explore,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ExplorePage(),
                        ),
                      );
                    },
                  ),
                  _buildDrawerItem(
                    icon: Icons.person_search,
                    title: context.t.guides.find_guide,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChangeNotifierProvider(
                            create: (context) => GuideProvider(),
                            child: const GuideListScreen(),
                          ),
                        ),
                      );
                    },
                  ),
                  _buildDrawerItem(
                    icon: Icons.auto_awesome,
                    title: context.t.ai_planner.title,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const AIItineraryPlannerScreen(),
                        ),
                      );
                    },
                  ),
                  _buildDrawerItem(
                    icon: Icons.group,
                    title: context.t.trip_connections.title,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TripConnectionsPage(),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 32, indent: 20, endIndent: 20),
                  _buildDrawerItem(
                    icon: Icons.emergency,
                    title: context.t.home.sos,
                    color: Colors.red,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EmergencyPage(),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 32, indent: 20, endIndent: 20),
                  _buildDrawerItem(
                    icon: Icons.settings,
                    title: context.t.common.settings,
                    onTap: () => Navigator.pop(context),
                  ),
                  _buildDrawerItem(
                    icon: Icons.info,
                    title: context.t.common.about,
                    onTap: () => Navigator.pop(context),
                  ),
                  _buildDrawerItem(
                    icon: Icons.logout,
                    title: context.t.common.logout,
                    color: Colors.orange,
                    onTap: () async {
                      Navigator.pop(context);
                      await context.read<AuthProvider>().signOut();
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? color,
    bool isActive = false,
  }) {
    final itemColor =
        color ?? (isActive ? Colors.purple : Colors.grey[700] ?? Colors.grey);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
      decoration: BoxDecoration(
        color: isActive ? Colors.purple.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isActive
                ? Colors.purple.withOpacity(0.2)
                : itemColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: itemColor, size: 20),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: itemColor,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
          ),
        ),
        trailing: isActive
            ? Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(2),
                ),
              )
            : Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
        onTap: onTap,
      ),
    );
  }

  // 🔹 Compact Weather Card Widget
  Widget _buildCompactWeatherCard() {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.blue.withOpacity(0.1), Colors.blue.withOpacity(0.05)],
        ),
        border: Border.all(color: Colors.blue.withOpacity(0.2)),
      ),
      child: InkWell(
        onTap: _isLoading
            ? null
            : () {
                // Refresh weather data
                _loadWeatherAndAqiData();
              },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.wb_sunny, color: Colors.blue, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _tempDisplay,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Weather',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    if (_weather?.cityName != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        _weather!.cityName,
                        style: TextStyle(fontSize: 10, color: Colors.grey[500]),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              if (!_isLoading)
                Icon(Icons.refresh, size: 16, color: Colors.grey[600]),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Compact AQI Card Widget
  Widget _buildCompactAqiCard() {
    Color aqiBgColor = Colors.grey[100]!;
    Color aqiTextColor = Colors.grey[700]!;
    String aqiStatus = 'Unknown';

    if (_aqi != null) {
      final bgColorHex = _aqi!.aqiBackgroundColor.replaceAll('#', '0xFF');
      final textColorHex = _aqi!.aqiTextColor.replaceAll('#', '0xFF');
      aqiBgColor = Color(int.parse(bgColorHex));
      aqiTextColor = Color(int.parse(textColorHex));
      aqiStatus = _aqi!.aqiStatus;
    }

    return Container(
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: aqiBgColor,
        border: Border.all(color: aqiTextColor.withOpacity(0.2)),
      ),
      child: InkWell(
        onTap: _isLoading
            ? null
            : () {
                // Refresh AQI data
                _loadWeatherAndAqiData();
              },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: aqiTextColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.air, color: aqiTextColor, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _aqiDisplay,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: aqiTextColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Air Quality',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      aqiStatus,
                      style: TextStyle(
                        fontSize: 10,
                        color: aqiTextColor.withOpacity(0.7),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              if (!_isLoading)
                Icon(
                  Icons.refresh,
                  size: 16,
                  color: aqiTextColor.withOpacity(0.6),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Category widget
  Widget categoryIcon(IconData icon, String label, String categoryKey) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                TourismCategoryGridPage(category: categoryKey),
          ),
        );
      },
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildGalleryCard(Map<String, dynamic> media) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.black,
        image: DecorationImage(
          image: AssetImage(media['thumbnail'] ?? 'assets/jharkhand.png'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.3),
            BlendMode.darken,
          ),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () async {
            final url = Uri.parse(media['url']);
            if (await canLaunchUrl(url)) {
              await launchUrl(url, mode: LaunchMode.externalApplication);
            }
          },
          child: Stack(
            children: [
              Center(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Icon(
                    media['type'] == 'youtube'
                        ? Icons.play_arrow
                        : media['type'] == 'instagram'
                        ? Icons.camera_alt
                        : Icons.alternate_email,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
              ),
              Positioned(
                bottom: 16,
                left: 16,
                right: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      media['title'] ?? '',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: media['type'] == 'youtube'
                            ? Colors.red
                            : media['type'] == 'instagram'
                            ? Colors.pink
                            : Colors.black,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        media['type'].toString().toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
