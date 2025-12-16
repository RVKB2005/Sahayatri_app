import 'package:flutter/material.dart';
import 'package:sahayatri/i18n/strings.g.dart';
import 'package:sahayatri/services/mock_data_service.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon(Icons.shopping_cart_outlined, color: Colors.black, size: 24),
            SizedBox(width: 10),
            Text(
              context.t.explore.appbar_title,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 19,
              ),
            ),
            Spacer(),
            // Icon(Icons.settings_outlined, color: Colors.black, size: 24),
          ],
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              Container(
                decoration: BoxDecoration(
                  color: Colors.purple[300],
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: context.t.explore.search_hint,
                    hintStyle: TextStyle(color: Colors.white, fontSize: 16),
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: Colors.white),
                  ),
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
              SizedBox(height: 24),
              // Popular Destinations
              Text(
                context.t.explore.popular,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
              ),
              SizedBox(height: 13),
              SizedBox(
                height: 180,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: MockDataService.places.length,
                  itemBuilder: (context, index) {
                    final place = MockDataService.places[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: popularCard(
                        image: place['image'],
                        title: place['name'],
                        subtitle: place['description'],
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 70),
              Text(
                context.t.explore.quick_links,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 9),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  quickLink(
                    Icons.location_on_outlined,
                    context.t.explore.quick_map,
                  ),
                  SizedBox(width: 34),
                  quickLink(
                    Icons.bookmark_outline,
                    context.t.explore.quick_saved,
                  ),
                  SizedBox(width: 34),
                  quickLink(
                    Icons.event_outlined,
                    context.t.explore.quick_events,
                  ),
                ],
              ),
              SizedBox(height: 18),
              // Recommended for You
              Text(
                context.t.explore.recommended,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 11),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: MockDataService.places.length,
                itemBuilder: (context, index) {
                  final place = MockDataService.places[index];
                  return recommendedCard(
                    image: place['image'],
                    name: place['name'],
                    description: place['description'],
                  );
                },
              ),
              SizedBox(height: 14),
            ],
          ),
        ),
      ),
    );
  }

  Widget popularCard({
    required String image,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.all(2.0),
      child: Container(
        width: 170,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.grey[200],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Image.asset(
                image,
                height: 90, // 👈 taller image
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 9, top: 6, right: 9),
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.black,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 9,
                top: 2,
                right: 9,
                bottom: 8,
              ),
              child: Text(
                subtitle,
                style: const TextStyle(fontSize: 13, color: Colors.black54),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget quickLink(IconData icon, String label) {
    return Column(
      // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Icon(icon, color: Colors.purple, size: 35),
        SizedBox(height: 10),
        Text(
          label,
          style: TextStyle(
            color: Colors.black87,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget recommendedCard({
    required String image,
    required String name,
    required String description,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(14),
      ),
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              image,
              height: 90,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 9),
          Text(
            name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black,
              fontSize: 20,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(height: 3),
          Text(
            description,
            style: TextStyle(color: Colors.black54, fontSize: 15),
          ),
        ],
      ),
    );
  }
}
