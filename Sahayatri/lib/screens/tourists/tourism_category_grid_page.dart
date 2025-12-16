import 'package:flutter/material.dart';
import 'package:sahayatri/i18n/strings.g.dart';
import 'package:sahayatri/services/mock_data_service.dart';
import 'package:sahayatri/services/backend_api_service.dart';
import 'package:sahayatri/models/destination_model.dart';
import 'package:sahayatri/screens/tourists/destination_detail_page.dart';

class TourismCategoryGridPage extends StatefulWidget {
  final String? category;

  const TourismCategoryGridPage({super.key, this.category});

  @override
  State<TourismCategoryGridPage> createState() => _TourismCategoryGridPageState();
}

class _TourismCategoryGridPageState extends State<TourismCategoryGridPage> {
  List<Destination> _destinations = [];
  List<Destination> _filteredDestinations = [];
  bool _isLoading = true;
  String? _error;
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    debugPrint('TourismCategoryGridPage opened with category: ${widget.category}');
    _loadDestinations();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    _filterDestinations(_searchController.text);
  }

  void _filterDestinations(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredDestinations = _destinations;
      } else {
        _filteredDestinations = _destinations.where((dest) {
          final nameLower = dest.name.toLowerCase();
          final locationLower = dest.location.toLowerCase();
          final categoryLower = dest.category.toLowerCase();
          final searchLower = query.toLowerCase();
          return nameLower.contains(searchLower) ||
              locationLower.contains(searchLower) ||
              categoryLower.contains(searchLower);
        }).toList();
      }
    });
    debugPrint('Search query: "$query" - Found ${_filteredDestinations.length} results');
  }

  Future<void> _loadDestinations() async {
    debugPrint('Loading destinations from backend...');
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final destinationsData = await BackendApiService.getDestinations();
      debugPrint('Fetched ${destinationsData.length} destinations from backend');

      List<Destination> allDestinations = destinationsData
          .map((data) => Destination.fromJson(data))
          .toList();

      // Filter by category if specified
      if (widget.category != null && 
          widget.category != 'Destinations' && 
          widget.category != 'Nature') {
        allDestinations = allDestinations.where((dest) {
          return dest.category.toLowerCase().contains(widget.category!.toLowerCase());
        }).toList();
        debugPrint('Filtered to ${allDestinations.length} destinations for category: ${widget.category}');
      }

      setState(() {
        _destinations = allDestinations;
        _filteredDestinations = allDestinations;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Error loading destinations: $e');
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
      // Fallback to mock data
      _loadMockData();
    }
  }

  void _loadMockData() {
    debugPrint('Falling back to mock data');
    List<Map<String, dynamic>> mockItems;
    
    if (widget.category == 'Food') {
      mockItems = MockDataService.restaurants;
    } else if (widget.category == 'Stay') {
      mockItems = MockDataService.hotels;
    } else if (widget.category != null && widget.category != 'Destinations') {
      mockItems = MockDataService.places.where((place) {
        final placeCategory = place['category'] as String?;
        return placeCategory != null &&
            placeCategory.toLowerCase().contains(widget.category!.toLowerCase());
      }).toList();
    } else {
      mockItems = MockDataService.places;
    }

    final destinations = mockItems.map((place) => Destination(
      id: int.tryParse(place['id']?.toString().replaceAll('p', '') ?? '0') ?? 0,
      name: place['name'] ?? '',
      location: place['location'] ?? place['address'] ?? '',
      category: place['category'] ?? '',
      latitude: place['coordinates']?['lat']?.toDouble() ?? 0.0,
      longitude: place['coordinates']?['lng']?.toDouble() ?? 0.0,
      description: place['description'] ?? '',
      rating: (place['rating'] ?? 4.5).toDouble(),
      imageUrl: place['image'],
    )).toList();

    setState(() {
      _destinations = destinations;
      _filteredDestinations = destinations;
      _isLoading = false;
    });
  }

  String get _title {
    if (widget.category == 'Food') return context.t.category_grid.food_cuisine;
    if (widget.category == 'Stay') return context.t.category_grid.stays_hotels;
    if (widget.category != null && widget.category != 'Destinations') return widget.category!;
    return context.t.category_grid.all_destinations;
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
        _filteredDestinations = _destinations;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: context.t.category_grid.search_destinations,
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  border: InputBorder.none,
                ),
                style: const TextStyle(color: Colors.black, fontSize: 16),
              )
            : Text(_title),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: _toggleSearch,
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_filteredDestinations.isEmpty && !_isSearching) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.location_off, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              context.t.category_grid.no_destinations,
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  'Error: $_error',
                  style: TextStyle(fontSize: 12, color: Colors.red[400]),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _loadDestinations,
              icon: const Icon(Icons.refresh),
              label: Text(context.t.actions.retry),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      );
    }

    if (_filteredDestinations.isEmpty && _isSearching) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              '${context.t.explore.no_results} "${_searchController.text}"',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            Text(
              context.t.category_grid.try_different,
              style: TextStyle(fontSize: 14, color: Colors.grey[400]),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadDestinations,
      color: Colors.purple,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Results count
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                '${_filteredDestinations.length} destination${_filteredDestinations.length != 1 ? 's' : ''} found',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ),
            // Grid
            Expanded(
              child: GridView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: _filteredDestinations.length,
                itemBuilder: (context, index) {
                  return _buildDestinationCard(_filteredDestinations[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildDestinationCard(Destination destination) {
    final imageProvider = destination.displayImage.startsWith('http')
        ? NetworkImage(destination.displayImage) as ImageProvider
        : AssetImage(destination.displayImage);

    return GestureDetector(
      onTap: () {
        debugPrint('Tapped on destination: ${destination.name}');
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DestinationDetailPage(destination: destination),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: Image(
                      image: imageProvider,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Colors.grey[300],
                        child: const Center(
                          child: Icon(Icons.image_not_supported, size: 40),
                        ),
                      ),
                    ),
                  ),
                  // Gradient overlay
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.3),
                          ],
                        ),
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
                          color: Colors.purple.withOpacity(0.9),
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
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 12, color: Colors.grey),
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
                        const Icon(Icons.star, size: 14, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(
                          destination.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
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
}
