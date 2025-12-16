import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sahayatri/i18n/strings.g.dart';

import 'itinerary_view.dart';

class BookmarksPage extends StatefulWidget {
  const BookmarksPage({super.key});

  @override
  State<BookmarksPage> createState() => _BookmarksPageState();
}

class _BookmarksPageState extends State<BookmarksPage> {
  bool _isLoading = true;
  List<_SavedItinerary> _bookmarks = [];

  @override
  void initState() {
    super.initState();
    _loadBookmarks();
  }

  Future<void> _loadBookmarks() async {
    setState(() {
      _isLoading = true;
    });

    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys()
        .where((key) => key.startsWith('saved_itinerary_'))
        .toList()
      ..sort((a, b) => b.compareTo(a));

    final bookmarks = <_SavedItinerary>[];

    for (final key in keys) {
      final raw = prefs.getString(key);
      if (raw == null) continue;

      try {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          final days = decoded.cast<Map<String, dynamic>>();
          final title = _extractTitle(days) ?? 'Itinerary';
          final createdAt = _parseTimestampFromKey(key);
          bookmarks.add(
            _SavedItinerary(
              storageKey: key,
              rawJson: raw,
              title: title,
              dayCount: days.length,
              createdAt: createdAt,
            ),
          );
        }
      } catch (e) {
        debugPrint('Failed to decode bookmarked itinerary: $e');
      }
    }

    setState(() {
      _bookmarks = bookmarks;
      _isLoading = false;
    });
  }

  String? _extractTitle(List<Map<String, dynamic>> days) {
    if (days.isEmpty) return null;
    final title = days.first['title'];
    if (title is String && title.trim().isNotEmpty) {
      return title.trim();
    }
    return null;
  }

  DateTime? _parseTimestampFromKey(String key) {
    final suffix = key.replaceFirst('saved_itinerary_', '');
    final timestamp = int.tryParse(suffix);
    if (timestamp == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(timestamp);
  }

  Future<void> _deleteBookmark(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
    await _loadBookmarks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.t.bookmarks.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
            onPressed: _loadBookmarks,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _bookmarks.isEmpty
              ? const _EmptyState()
              : RefreshIndicator(
                  onRefresh: _loadBookmarks,
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: _bookmarks.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final bookmark = _bookmarks[index];
                      return _BookmarkCard(
                        itinerary: bookmark,
                        onDelete: () => _deleteBookmark(bookmark.storageKey),
                      );
                    },
                  ),
                ),
    );
  }
}

class _BookmarkCard extends StatelessWidget {
  final _SavedItinerary itinerary;
  final VoidCallback onDelete;

  const _BookmarkCard({
    required this.itinerary,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final subtitleParts = <String>[];
    subtitleParts.add('${itinerary.dayCount} day${itinerary.dayCount == 1 ? '' : 's'}');
    if (itinerary.createdAt != null) {
      subtitleParts.add(
        'Saved on ${_formatDate(itinerary.createdAt!)}',
      );
    }

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        title: Text(
          itinerary.title,
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitleParts.join(' • ')),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          tooltip: 'Remove bookmark',
          onPressed: () async {
            final confirm = await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                title: Text(context.t.bookmarks.remove_bookmark),
                content: Text(context.t.bookmarks.remove_confirm),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: Text(context.t.common.cancel),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: Text(context.t.bookmarks.remove),
                  ),
                ],
              ),
            );

            if (confirm == true) {
              onDelete();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(context.t.bookmarks.bookmark_removed)),
              );
            }
          },
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ItineraryViewScreen(
                itineraryContent: itinerary.rawJson,
              ),
            ),
          );
        },
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.bookmark_outline, size: 64, color: Colors.purple[200]),
          const SizedBox(height: 16),
          const Text(
            'No bookmarked itineraries yet',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          const Text(
            'Save an itinerary from the planner or chat to see it here.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _SavedItinerary {
  final String storageKey;
  final String rawJson;
  final String title;
  final int dayCount;
  final DateTime? createdAt;

  _SavedItinerary({
    required this.storageKey,
    required this.rawJson,
    required this.title,
    required this.dayCount,
    required this.createdAt,
  });
}
