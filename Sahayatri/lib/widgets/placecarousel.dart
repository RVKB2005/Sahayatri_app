import 'package:flutter/material.dart';
import 'package:sahayatri/models/places.dart';
import 'package:sahayatri/services/placeservice.dart';
import 'package:sahayatri/i18n/strings.g.dart';


class ViewPage extends StatelessWidget {
  const ViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final places = PlaceService.getPlaces();

    return Scaffold(
      appBar: AppBar(title: Text(context.t.actions.view)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            PlaceCarousel(places: places),
            const SizedBox(height: 20),

            // Your buttons (Accommodation, Transport, Guide)
            Wrap(
              spacing: 16,
              runSpacing: 16,
              alignment: WrapAlignment.center,
              children: [
                _buildFeatureButton(Icons.home, "Accommodation"),
                _buildFeatureButton(Icons.directions_bus, "Transport"),
                _buildFeatureButton(Icons.signpost, "Guide"),
              ],
            ),
          ],
        ),
      ),

    );
  }

  Widget _buildFeatureButton(IconData icon, String title) {
    return SizedBox(
      // padding: const EdgeInsets.all(12)
      width: 180,
      height: 120,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.purple.shade200,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: () {},
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
            radius: 30,
            backgroundColor: Colors.purple.shade900,
            child: Icon(icon, size: 40, color: Colors.white)),
            const SizedBox(height: 8),
            Text(title, style: TextStyle(color: Colors.purple.shade900)),
          ],
        ),
      ),
    );
  }
}


class PlaceCarousel extends StatelessWidget {
  final List<Place> places;

  const PlaceCarousel({super.key, required this.places});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: places.length,
        itemBuilder: (context, index) {
          final place = places[index];
          return Container(
            width: 280,
            margin: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    place.imageUrl,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  place.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  place.tagline,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
