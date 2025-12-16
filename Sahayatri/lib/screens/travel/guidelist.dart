// lib/screens/travel/guidelist.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sahayatri/i18n/strings.g.dart';
import 'package:sahayatri/models/guide_model.dart';
import 'package:sahayatri/providers/guide_provider.dart';
import 'package:sahayatri/screens/travel/guideprofile.dart';

class GuideListScreen extends StatefulWidget {
  const GuideListScreen({super.key});

  @override
  State<GuideListScreen> createState() => _GuideListScreenState();
}

class _GuideListScreenState extends State<GuideListScreen> {
  final List<String> _selectedLanguages = [];
  final List<String> _selectedSpecializations = [];
  double _maxPrice = 1000;
  double _minRating = 0;

  @override
  void initState() {
    super.initState();
    // Load guides when the screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GuideProvider>().fetchGuides();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.t.guides.find_guide),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.purple),
            onPressed: _showFilterBottomSheet,
          ),
        ],
      ),
      body: Consumer<GuideProvider>(
        builder: (context, guideProvider, _) {
          if (guideProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (guideProvider.guides.isEmpty) {
            return Center(child: Text(context.t.guides.no_guides));
          }

          final filteredGuides = guideProvider.filteredGuides(
            minRating: _minRating,
            maxPrice: _maxPrice,
            languages: _selectedLanguages,
            specializations: _selectedSpecializations,
          );

          if (filteredGuides.isEmpty) {
            return Center(child: Text(context.t.guides.no_guides_match));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: filteredGuides.length,
            itemBuilder: (context, index) {
              final guide = filteredGuides[index];
              return _buildGuideCard(context, guide);
            },
          );
        },
      ),
    );
  }

  Widget _buildGuideCard(BuildContext context, Guide guide) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => GuideProfileScreen(guide: guide),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Guide Image
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: NetworkImage(guide.profileImage),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Guide Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      guide.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${guide.rating.toStringAsFixed(1)} (${guide.experienceYears} yrs exp)',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      guide.specializations.take(2).join(', '),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${guide.languages.take(2).join(', ')} ${guide.languages.length > 2 ? '+${guide.languages.length - 2}' : ''}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
              // Price
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '₹${guide.pricePerHour.toInt()}/hr',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      // Navigate to guide profile
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => GuideProfileScreen(guide: guide),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    child: Text(
                      context.t.actions.view,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.t.guides.filter_guides,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Rating Filter
                  Text(
                    context.t.guides.min_rating,
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  Row(
                    children: [
                      Text(_minRating.toStringAsFixed(1)),
                      Expanded(
                        child: Slider(
                          value: _minRating,
                          min: 0,
                          max: 5,
                          divisions: 10,
                          label: _minRating.toStringAsFixed(1),
                          onChanged: (value) {
                            setState(() {
                              _minRating = value;
                            });
                          },
                        ),
                      ),
                      const Icon(Icons.star, color: Colors.amber),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Price Filter
                  Text(
                    context.t.guides.max_price,
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  Row(
                    children: [
                      const Text('₹0'),
                      Expanded(
                        child: Slider(
                          value: _maxPrice,
                          min: 0,
                          max: 2000,
                          divisions: 20,
                          label: '₹${_maxPrice.toInt()}',
                          onChanged: (value) {
                            setState(() {
                              _maxPrice = value;
                            });
                          },
                        ),
                      ),
                      const Text('₹2000'),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Language Filter
                  Text(
                    context.t.guides.languages,
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  Wrap(
                    spacing: 8,
                    children: ['English', 'Hindi', 'Bengali', 'Tamil', 'Telugu'].map((language) {
                      final isSelected = _selectedLanguages.contains(language);
                      return FilterChip(
                        label: Text(language),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              _selectedLanguages.add(language);
                            } else {
                              _selectedLanguages.remove(language);
                            }
                          });
                        },
                        selectedColor: Colors.purple.withValues(red: 0.5, green: 0.0, blue: 0.5),
                        backgroundColor: Colors.grey[200],
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.purple : Colors.black87,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  // Specialization Filter
                  Text(
                    context.t.guides.specializations,
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  Wrap(
                    spacing: 8,
                    children: ['History', 'Trekking', 'Temples', 'Wildlife', 'Food'].map((spec) {
                      final isSelected = _selectedSpecializations.contains(spec);
                      return FilterChip(
                        label: Text(spec),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              _selectedSpecializations.add(spec);
                            } else {
                              _selectedSpecializations.remove(spec);
                            }
                          });
                        },
                        selectedColor: Colors.purple.withValues(red: 0.5, green: 0.0, blue: 0.5),
                        backgroundColor: Colors.grey[200],
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.purple : Colors.black87,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  // Apply Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        setState(() {});
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        context.t.guides.apply_filters,
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            );
          },
        );
      },
    );
  }
}