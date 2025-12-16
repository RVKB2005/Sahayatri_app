import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:add_2_calendar/add_2_calendar.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sahayatri/i18n/strings.g.dart';

class ItineraryViewScreen extends StatefulWidget {
  final String itineraryContent;
  final List<ItineraryDay>? initialDays;

  const ItineraryViewScreen({
    super.key,
    required this.itineraryContent,
    this.initialDays,
  });

  @override
  State<ItineraryViewScreen> createState() => _ItineraryViewState();
}

class _ItineraryViewState extends State<ItineraryViewScreen> {
  late List<ItineraryDay> days;
  bool isEditMode = false;

  @override
  void initState() {
    super.initState();
    _parseItinerary();
  }

  Future<void> _saveAsPdf() async {
    try {
      final document = pw.Document();

      document.addPage(
        pw.MultiPage(
          margin: const pw.EdgeInsets.all(32),
          build: (context) {
            return [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'Sahayatri Travel Plan',
                    style: pw.TextStyle(
                      fontSize: 22,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 6),
                  pw.Text(
                    '${days.length} Day Itinerary',
                    style: pw.TextStyle(fontSize: 14),
                  ),
                  pw.SizedBox(height: 16),
                  ...days.map(
                    (day) => pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          'Day ${day.day}: ${day.title}',
                          style: pw.TextStyle(
                            fontSize: 16,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        pw.SizedBox(height: 8),
                        ...day.activities.map(
                          (activity) => pw.Container(
                            margin: const pw.EdgeInsets.only(bottom: 12),
                            child: pw.Column(
                              crossAxisAlignment:
                                  pw.CrossAxisAlignment.start,
                              children: [
                                pw.Text(
                                  '${activity.time} • ${activity.title}',
                                  style: pw.TextStyle(fontSize: 12),
                                ),
                                pw.SizedBox(height: 4),
                                pw.Text(
                                  activity.description,
                                  style: pw.TextStyle(fontSize: 11),
                                ),
                                pw.SizedBox(height: 4),
                                pw.Text(
                                  'Location: ${activity.location} | Duration: ${activity.duration}',
                                  style: pw.TextStyle(fontSize: 10),
                                ),
                              ],
                            ),
                          ),
                        ),
                        pw.Divider(),
                      ],
                    ),
                  ),
                ],
              ),
            ];
          },
        ),
      );

      final pdfBytes = await document.save();
      final filename =
          'sahayatri_itinerary_${DateTime.now().millisecondsSinceEpoch}.pdf';

      await Printing.sharePdf(bytes: pdfBytes, filename: filename);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('📄 PDF saved and ready to share!'),
            duration: Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      debugPrint('PDF export error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('❌ Could not create PDF. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _parseItinerary() {
    if (widget.initialDays != null && widget.initialDays!.isNotEmpty) {
      days = widget.initialDays!
          .map((day) => ItineraryDay.fromJson(day.toJson()))
          .toList();
      return;
    }

    try {
      String content = widget.itineraryContent.trim();
      if (content.startsWith('```json')) {
        content = content.replaceAll('```json', '').replaceAll('```', '');
      }

      if (content.startsWith('[') || content.startsWith('{')) {
        final dynamic decoded = jsonDecode(content);
        if (decoded is List) {
          days = decoded
              .map(
                (item) => ItineraryDay.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ),
              )
              .toList();
          return;
        } else if (decoded is Map<String, dynamic>) {
          days = [ItineraryDay.fromJson(decoded)];
          return;
        }
      }
    } catch (e) {
      debugPrint('Error parsing itinerary JSON: $e');
    }

    // Fallback to mock data if parsing fails or content is not JSON
    days = [
      ItineraryDay(
        day: 1,
        title: "Arrival & City Exploration",
        activities: [
          Activity(
            time: "09:00 AM",
            title: "Arrival at Ranchi",
            description:
                "Pickup from Birsa Munda Airport and transfer to hotel.",
            location: "Ranchi Airport",
            duration: "1 hr",
          ),
          Activity(
            time: "11:00 AM",
            title: "Check-in & Refresh",
            description: "Check into your hotel and freshen up.",
            location: "Hotel",
            duration: "1 hr",
          ),
          Activity(
            time: "01:00 PM",
            title: "Lunch at Kaveri",
            description: "Enjoy authentic North Indian thali.",
            location: "Main Road, Ranchi",
            duration: "1.5 hrs",
          ),
          Activity(
            time: "03:00 PM",
            title: "Tagore Hill",
            description:
                "Visit the scenic hill dedicated to Rabindranath Tagore.",
            location: "Morabadi",
            duration: "2 hrs",
          ),
        ],
      ),
      ItineraryDay(
        day: 2,
        title: "Waterfalls & Nature",
        activities: [
          Activity(
            time: "08:00 AM",
            title: "Breakfast",
            description: "Start your day with a hearty breakfast.",
            location: "Hotel",
            duration: "1 hr",
          ),
          Activity(
            time: "09:30 AM",
            title: "Dassam Falls",
            description: "Witness the spectacular waterfall.",
            location: "Taimara",
            duration: "3 hrs",
          ),
          Activity(
            time: "01:30 PM",
            title: "Picnic Lunch",
            description: "Enjoy a packed lunch amidst nature.",
            location: "Dassam Falls",
            duration: "1 hr",
          ),
        ],
      ),
    ];
  }

  Future<void> _saveItinerary() async {
    final prefs = await SharedPreferences.getInstance();
    final itineraryJson = jsonEncode(days.map((d) => d.toJson()).toList());
    await prefs.setString(
      'saved_itinerary_${DateTime.now().millisecondsSinceEpoch}',
      itineraryJson,
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ Itinerary bookmarked successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _addActivity() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.t.itinerary.add_coming_soon)));
  }

  Future<void> _addItineraryToCalendar() async {
    try {
      bool allAdded = true;
      int failedCount = 0;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('📅 Adding activities to Google Calendar...'),
          duration: Duration(seconds: 2),
        ),
      );

      for (final day in days) {
        for (final activity in day.activities) {
          try {
            final event = Event(
              title: '🗓️ Day ${day.day}: ${activity.title}',
              description:
                  '📍 Location: ${activity.location}\n'
                  '⏱️ Duration: ${activity.duration}\n'
                  '📝 ${activity.description}\n\n'
                  '📱 Generated by Sahayatri Travel App\n'
                  '🌍 Jharkhand Tourism Adventure',
              location: activity.location,
              startDate: _parseDateTime(day.day, activity.time),
              endDate: _parseDateTime(
                day.day,
                activity.time,
              ).add(Duration(hours: _parseDuration(activity.duration))),
              allDay: false,
              iosParams: IOSParams(reminder: const Duration(hours: 2)),
              androidParams: AndroidParams(emailInvites: []),
            );

            final result = await Add2Calendar.addEvent2Cal(event);

            if (!result) {
              allAdded = false;
              failedCount++;
            }
          } catch (e) {
            allAdded = false;
            failedCount++;
            debugPrint('Error adding ${activity.title}: $e');
          }
        }
      }

      if (allAdded && failedCount == 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              '✅ All itinerary activities added to Google Calendar successfully!',
            ),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 4),
          ),
        );
      } else if (failedCount <
          days.fold(0, (sum, day) => sum + day.activities.length)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '⚠️ $failedCount activities could not be added. Please check Google Calendar.',
            ),
            backgroundColor: Colors.orange,
            duration: Duration(seconds: 4),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Row(
              children: [
                Icon(Icons.info_outline, color: Colors.white),
                SizedBox(width: 8),
                Expanded(
                  child: Text('Opening Google Calendar in browser instead...'),
                ),
              ],
            ),
            backgroundColor: Colors.blue,
            duration: Duration(seconds: 3),
          ),
        );
        await _openGoogleCalendarWeb();
      }
    } catch (e) {
      debugPrint('Calendar error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Row(
            children: [
              Icon(Icons.info_outline, color: Colors.white),
              SizedBox(width: 8),
              Expanded(child: Text('Opening Google Calendar in browser...')),
            ],
          ),
          backgroundColor: Colors.blue,
          duration: Duration(seconds: 3),
        ),
      );
      await _openGoogleCalendarWeb();
    }
  }

  Future<void> _openGoogleCalendarWeb() async {
    try {
      final activities = <String>[];
      for (final day in days) {
        for (final activity in day.activities) {
          activities.add(
            'Day ${day.day}: ${activity.title} (${activity.time}) - ${activity.location}',
          );
        }
      }

      final activitiesText = activities.join('%0A');

      final googleCalendarUrl =
          'https://calendar.google.com/calendar/render?action=TEMPLATE'
          '&text=🌍 Sahayatri Itinerary - Jharkhand Adventure'
          '&details=📅 Complete Itinerary%0A%0A$activitiesText%0A%0A'
          '📱 Generated by Sahayatri Travel App%0A'
          '🗺️ Explore the beautiful landscapes and cultural heritage of Jharkhand'
          '&location=Jharkhand, India';

      final uri = Uri.parse(googleCalendarUrl);

      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              '❌ Could not open Google Calendar. Please add events manually.',
            ),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 4),
          ),
        );
      }
    } catch (e) {
      debugPrint('Google Calendar web error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            '⚠️ Please add the itinerary to Google Calendar manually.',
          ),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 4),
        ),
      );
    }
  }

  DateTime _parseDateTime(int day, String time) {
    try {
      final timeParts = time.split(' ');
      final hourMin = timeParts[0].split(':');
      final hour = int.parse(hourMin[0]);
      final minute = int.parse(hourMin[1]);
      final period = timeParts[1]; // AM or PM

      int hour24 = hour;
      if (period == 'PM' && hour != 12) {
        hour24 += 12;
      } else if (period == 'AM' && hour == 12) {
        hour24 = 0;
      }

      final now = DateTime.now();
      final date = now.add(Duration(days: day - 1));

      return DateTime(date.year, date.month, date.day, hour24, minute);
    } catch (e) {
      return DateTime.now();
    }
  }

  int _parseDuration(String duration) {
    try {
      if (duration.toLowerCase().contains('hour') ||
          duration.toLowerCase().contains('hr')) {
        final parts = duration.split(' ');
        return double.parse(parts[0]).round();
      } else if (duration.toLowerCase().contains('minute') ||
          duration.toLowerCase().contains('min')) {
        final parts = duration.split(' ');
        final minutes = int.parse(parts[0]);
        return (minutes / 60).round();
      }
    } catch (e) {
      return 1;
    }
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(context.t.itinerary.title),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(isEditMode ? Icons.check : Icons.edit),
            tooltip: isEditMode ? 'Finish Editing' : 'Edit Itinerary',
            onPressed: () {
              setState(() {
                isEditMode = !isEditMode;
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.bookmark_border),
            tooltip: 'Save Itinerary',
            onPressed: _saveItinerary,
          ),
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            tooltip: 'Save as PDF',
            onPressed: _saveAsPdf,
          ),
          IconButton(
            icon: const Icon(Icons.calendar_today),
            tooltip: 'Add to Calendar',
            onPressed: _addItineraryToCalendar,
          ),
        ],
      ),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: ItineraryTimeline(
              days: days,
              isEditMode: isEditMode,
              onEditActivity: (dayIndex, index) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(context.t.itinerary.edit_coming_soon)),
                );
              },
              onDeleteActivity: (dayIndex, index) {
                setState(() {
                  days[dayIndex].activities.removeAt(index);
                });
              },
              onReorder: (dayIndex, oldIndex, newIndex) {
                setState(() {
                  if (oldIndex < newIndex) {
                    newIndex -= 1;
                  }
                  final item = days[dayIndex].activities.removeAt(oldIndex);
                  days[dayIndex].activities.insert(newIndex, item);
                });
              },
            ),
          ),
        ],
      ),
      floatingActionButton: isEditMode
          ? FloatingActionButton.extended(
              onPressed: _addActivity,
              icon: const Icon(Icons.add),
              label: Text(context.t.itinerary.add_activity),
              backgroundColor: Colors.purple,
            )
          : null,
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Jharkhand Adventure',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.purple[800],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${days.length} Days • Flexible Plan',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}

class ItineraryTimeline extends StatelessWidget {
  final List<ItineraryDay> days;
  final bool isEditMode;
  final Function(int, int)? onEditActivity;
  final Function(int, int)? onDeleteActivity;
  final Function(int, int, int)? onReorder;
  final bool isScrollable;

  const ItineraryTimeline({
    super.key,
    required this.days,
    this.isEditMode = false,
    this.onEditActivity,
    this.onDeleteActivity,
    this.onReorder,
    this.isScrollable = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!isScrollable) {
      return Column(
        children: List.generate(
          days.length,
          (index) => _buildDaySection(context, days[index], index),
        ),
      );
    }

    return ListView.builder(
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 80),
      itemCount: days.length,
      itemBuilder: (context, index) {
        return _buildDaySection(context, days[index], index);
      },
    );
  }

  Widget _buildDaySection(
    BuildContext context,
    ItineraryDay day,
    int dayIndex,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.purple[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Day ${day.day}',
                  style: TextStyle(
                    color: Colors.purple[800],
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  day.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (isEditMode && onReorder != null)
          ReorderableListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: day.activities.length,
            onReorder: (oldIndex, newIndex) =>
                onReorder!(dayIndex, oldIndex, newIndex),
            itemBuilder: (context, index) {
              return _buildTimelineItem(
                day.activities[index],
                index,
                day.activities.length,
                dayIndex,
                key: ValueKey('${day.day}-$index'),
              );
            },
          )
        else
          Column(
            children: List.generate(
              day.activities.length,
              (index) => _buildTimelineItem(
                day.activities[index],
                index,
                day.activities.length,
                dayIndex,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTimelineItem(
    Activity activity,
    int index,
    int total,
    int dayIndex, {
    Key? key,
  }) {
    final isLast = index == total - 1;

    return IntrinsicHeight(
      key: key,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Timeline Line
          SizedBox(
            width: 60,
            child: Column(
              children: [
                const SizedBox(height: 24), // Top spacing
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.purple, width: 3),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(width: 2, color: Colors.purple[100]),
                  ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24, right: 20),
              child: _buildActivityCard(activity, dayIndex, index),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityCard(Activity activity, int dayIndex, int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: isEditMode && onEditActivity != null
              ? () => onEditActivity!(dayIndex, index)
              : null,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      activity.time,
                      style: TextStyle(
                        color: Colors.purple[700],
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    if (isEditMode && onDeleteActivity != null)
                      Row(
                        children: [
                          Icon(
                            Icons.drag_handle,
                            color: Colors.grey[400],
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          InkWell(
                            onTap: () => onDeleteActivity!(dayIndex, index),
                            child: const Icon(
                              Icons.close,
                              color: Colors.red,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  activity.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  activity.description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: Colors.grey[500],
                    ),
                    const SizedBox(width: 4),
                    Text(
                      activity.location,
                      style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    ),
                    const SizedBox(width: 16),
                    Icon(Icons.access_time, size: 14, color: Colors.grey[500]),
                    const SizedBox(width: 4),
                    Text(
                      activity.duration,
                      style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ItineraryDay {
  int day;
  String title;
  List<Activity> activities;

  ItineraryDay({
    required this.day,
    required this.title,
    required this.activities,
  });

  factory ItineraryDay.fromJson(Map<String, dynamic> json) {
    return ItineraryDay(
      day: json['day'] as int,
      title: json['title'] as String,
      activities: (json['activities'] as List)
          .map((e) => Activity.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'title': title,
      'activities': activities.map((e) => e.toJson()).toList(),
    };
  }
}

class Activity {
  String time;
  String title;
  String description;
  String location;
  String duration;

  Activity({
    required this.time,
    required this.title,
    required this.description,
    required this.location,
    required this.duration,
  });

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      time: json['time'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      location: json['location'] as String,
      duration: json['duration'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'time': time,
      'title': title,
      'description': description,
      'location': location,
      'duration': duration,
    };
  }
}
