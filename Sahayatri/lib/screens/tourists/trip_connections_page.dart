import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:sahayatri/i18n/strings.g.dart';
import 'package:sahayatri/models/destination_model.dart';
import 'package:sahayatri/models/trip_connection_model.dart';
import 'package:sahayatri/providers/auth_provider.dart';
import 'package:sahayatri/services/backend_api_service.dart';

class TripConnectionsPage extends StatefulWidget {
  const TripConnectionsPage({super.key});

  @override
  State<TripConnectionsPage> createState() => _TripConnectionsPageState();
}

class _TripConnectionsPageState extends State<TripConnectionsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<TripConnection> _activeTrips = [];
  List<TripConnection> _myCreatedTrips = [];
  List<TripConnection> _myJoinedTrips = [];
  Set<String> _joinedTripIds = {}; // Track joined trip IDs for quick lookup
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadTrips();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadTrips() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final results = await Future.wait([
        BackendApiService.getActiveTrips(forceRefresh: true),
        BackendApiService.getMyCreatedTrips(forceRefresh: true),
        BackendApiService.getMyJoinedTrips(forceRefresh: true),
      ]);

      setState(() {
        _activeTrips = results[0].map((e) => TripConnection.fromJson(e)).toList();
        _myCreatedTrips = results[1].map((e) => TripConnection.fromJson(e)).toList();
        _myJoinedTrips = results[2].map((e) => TripConnection.fromJson(e)).toList();
        // Build set of joined trip IDs for quick lookup
        _joinedTripIds = _myJoinedTrips.map((t) => t.id).toSet();
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }


  Future<void> _joinTrip(TripConnection trip) async {
    try {
      await BackendApiService.joinTrip(trip.id);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.t.trip_connections.joined_success),
          backgroundColor: Colors.green,
        ),
      );
      _loadTrips();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceAll('Exception: ', '')),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _cancelTrip(TripConnection trip) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.t.trip_connections.cancel_trip),
        content: Text(context.t.trip_connections.cancel_confirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.t.common.no),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(context.t.common.yes),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await BackendApiService.cancelTrip(trip.id);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.t.trip_connections.cancelled_success),
          backgroundColor: Colors.orange,
        ),
      );
      _loadTrips();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceAll('Exception: ', '')),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showCreateTripDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => CreateTripBottomSheet(
        onTripCreated: () {
          Navigator.pop(context);
          _loadTrips();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.t.trip_connections.title),
        centerTitle: true,
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: [
            Tab(text: context.t.trip_connections.active_trips),
            Tab(text: context.t.trip_connections.my_trips),
            Tab(text: context.t.trip_connections.joined),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showCreateTripDialog,
        backgroundColor: Colors.purple,
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          context.t.trip_connections.create_trip,
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? _buildErrorView()
              : TabBarView(
                  controller: _tabController,
                  children: [
                    _buildTripsList(_activeTrips, isActiveTab: true),
                    _buildTripsList(_myCreatedTrips, isMyTrips: true),
                    _buildTripsList(_myJoinedTrips, isJoinedTab: true),
                  ],
                ),
    );
  }

  Widget _buildErrorView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(_error ?? 'Error loading trips'),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _loadTrips,
            child: Text(context.t.common.retry),
          ),
        ],
      ),
    );
  }

  Widget _buildTripsList(
    List<TripConnection> trips, {
    bool isActiveTab = false,
    bool isMyTrips = false,
    bool isJoinedTab = false,
  }) {
    if (trips.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.group_off, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              context.t.trip_connections.no_trips,
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadTrips,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: trips.length,
        itemBuilder: (context, index) {
          final trip = trips[index];
          return _buildTripCard(
            trip,
            isActiveTab: isActiveTab,
            isMyTrips: isMyTrips,
            isJoinedTab: isJoinedTab,
          );
        },
      ),
    );
  }


  Widget _buildTripCard(
    TripConnection trip, {
    bool isActiveTab = false,
    bool isMyTrips = false,
    bool isJoinedTab = false,
  }) {
    final currentUserId = context.read<AuthProvider>().user?.uid;
    final isCreator = trip.creatorId == currentUserId;
    final dateFormat = DateFormat('MMM dd, yyyy');
    final timeFormat = DateFormat('hh:mm a');

    Color statusColor;
    switch (trip.status) {
      case 'ACTIVE':
        statusColor = Colors.green;
        break;
      case 'FULL':
        statusColor = Colors.orange;
        break;
      case 'CANCELLED':
        statusColor = Colors.red;
        break;
      case 'EXPIRED':
        statusColor = Colors.grey;
        break;
      default:
        statusColor = Colors.grey;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with status
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              children: [
                Icon(Icons.location_on, color: statusColor, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    trip.destinationName ?? 'Destination #${trip.destinationId}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    trip.status,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Trip details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Creator info
                Row(
                  children: [
                    const Icon(Icons.person, size: 16, color: Colors.grey),
                    const SizedBox(width: 8),
                    Text(
                      '${context.t.trip_connections.created_by}: ${trip.creatorName ?? "User"}',
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                    ),
                    if (isCreator) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.purple.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          context.t.trip_connections.you,
                          style: const TextStyle(
                            color: Colors.purple,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                // Date & Time
                Row(
                  children: [
                    Expanded(
                      child: _buildInfoChip(
                        Icons.calendar_today,
                        '${dateFormat.format(trip.startTime)} - ${dateFormat.format(trip.endTime)}',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _buildInfoChip(
                        Icons.access_time,
                        '${timeFormat.format(trip.startTime)} - ${timeFormat.format(trip.endTime)}',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Members count
                Row(
                  children: [
                    Icon(Icons.group, size: 20, color: Colors.purple),
                    const SizedBox(width: 8),
                    Text(
                      '${context.t.trip_connections.members}: ',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    Text(
                      trip.slotsDisplay,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: trip.isFull ? Colors.orange : Colors.green,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (trip.isFull)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          context.t.trip_connections.full,
                          style: const TextStyle(
                            color: Colors.orange,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    else
                      Text(
                        '(${trip.remainingSlots} ${context.t.trip_connections.slots_left})',
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                // Action buttons
                _buildActionButtons(trip, isCreator, isActiveTab, isJoinedTab),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(color: Colors.grey[700], fontSize: 13),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(
    TripConnection trip,
    bool isCreator,
    bool isActiveTab,
    bool isJoinedTab,
  ) {
    if (trip.isCancelled) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.red.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.cancel, color: Colors.red, size: 20),
            const SizedBox(width: 8),
            Text(
              context.t.trip_connections.trip_cancelled,
              style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      );
    }

    if (trip.isExpired) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.timer_off, color: Colors.grey, size: 20),
            const SizedBox(width: 8),
            Text(
              context.t.trip_connections.trip_expired,
              style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      );
    }

    // Check if user has already joined this trip
    final hasJoined = _joinedTripIds.contains(trip.id);

    return Row(
      children: [
        // Show "Joined" if user already joined (in active tab)
        if (isActiveTab && !isCreator && hasJoined)
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.green.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle, color: Colors.green, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    context.t.trip_connections.already_joined,
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        // Join button (only in active tab, not creator, not full, not already joined)
        if (isActiveTab && !isCreator && trip.isJoinable && !hasJoined)
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () => _joinTrip(trip),
              icon: const Icon(Icons.person_add),
              label: Text(context.t.trip_connections.join),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        // Cancel button (only for creator)
        if (isCreator && trip.status == 'ACTIVE') ...[
          if (isActiveTab && !isCreator && trip.isJoinable && !hasJoined)
            const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => _cancelTrip(trip),
              icon: const Icon(Icons.cancel),
              label: Text(context.t.trip_connections.cancel),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
        // Already joined indicator (in joined tab)
        if (isJoinedTab && !isCreator)
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle, color: Colors.green, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    context.t.trip_connections.already_joined,
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}


/// Bottom sheet for creating a new trip
class CreateTripBottomSheet extends StatefulWidget {
  final VoidCallback onTripCreated;

  const CreateTripBottomSheet({super.key, required this.onTripCreated});

  @override
  State<CreateTripBottomSheet> createState() => _CreateTripBottomSheetState();
}

class _CreateTripBottomSheetState extends State<CreateTripBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  List<Destination> _destinations = [];
  Destination? _selectedDestination;
  int _maxMembers = 3;
  DateTime _startDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay _startTime = const TimeOfDay(hour: 9, minute: 0);
  DateTime _endDate = DateTime.now().add(const Duration(days: 2));
  TimeOfDay _endTime = const TimeOfDay(hour: 18, minute: 0);
  bool _isLoading = false;
  bool _isLoadingDestinations = true;

  @override
  void initState() {
    super.initState();
    _loadDestinations();
  }

  Future<void> _loadDestinations() async {
    try {
      final data = await BackendApiService.getDestinations();
      setState(() {
        _destinations = data.map((e) => Destination.fromJson(e)).toList();
        _isLoadingDestinations = false;
      });
    } catch (e) {
      setState(() => _isLoadingDestinations = false);
    }
  }

  Future<void> _selectStartDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) {
      setState(() {
        _startDate = date;
        if (_endDate.isBefore(_startDate)) {
          _endDate = _startDate.add(const Duration(days: 1));
        }
      });
    }
  }

  Future<void> _selectStartTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _startTime,
    );
    if (time != null) {
      setState(() => _startTime = time);
    }
  }

  Future<void> _selectEndDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _endDate,
      firstDate: _startDate,
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) {
      setState(() => _endDate = date);
    }
  }

  Future<void> _selectEndTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _endTime,
    );
    if (time != null) {
      setState(() => _endTime = time);
    }
  }

  DateTime _combineDateTime(DateTime date, TimeOfDay time) {
    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  Future<void> _createTrip() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedDestination == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.t.trip_connections.select_destination)),
      );
      return;
    }

    final startDateTime = _combineDateTime(_startDate, _startTime);
    final endDateTime = _combineDateTime(_endDate, _endTime);

    if (endDateTime.isBefore(startDateTime)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.t.trip_connections.end_before_start)),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await BackendApiService.createTrip(
        destinationId: _selectedDestination!.id,
        maxMembers: _maxMembers,
        startTime: startDateTime,
        endTime: endDateTime,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.t.trip_connections.created_success),
          backgroundColor: Colors.green,
        ),
      );
      widget.onTripCreated();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceAll('Exception: ', '')),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM dd, yyyy');

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20,
        right: 20,
        top: 20,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  const Icon(Icons.group_add, color: Colors.purple, size: 28),
                  const SizedBox(width: 12),
                  Text(
                    context.t.trip_connections.create_trip,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Destination dropdown
              Text(
                context.t.trip_connections.destination,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              _isLoadingDestinations
                  ? const Center(child: CircularProgressIndicator())
                  : DropdownButtonFormField<Destination>(
                      value: _selectedDestination,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                      hint: Text(context.t.trip_connections.select_destination),
                      items: _destinations.map((dest) {
                        return DropdownMenuItem(
                          value: dest,
                          child: Text(dest.name),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() => _selectedDestination = value);
                      },
                    ),
              const SizedBox(height: 20),

              // Max members
              Text(
                context.t.trip_connections.max_members,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  IconButton(
                    onPressed: _maxMembers > 2
                        ? () => setState(() => _maxMembers--)
                        : null,
                    icon: const Icon(Icons.remove_circle_outline),
                    color: Colors.purple,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.purple.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '$_maxMembers',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _maxMembers < 20
                        ? () => setState(() => _maxMembers++)
                        : null,
                    icon: const Icon(Icons.add_circle_outline),
                    color: Colors.purple,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    context.t.trip_connections.people,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Start date & time
              Text(
                context.t.trip_connections.start_datetime,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _selectStartDate,
                      icon: const Icon(Icons.calendar_today, size: 18),
                      label: Text(dateFormat.format(_startDate)),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _selectStartTime,
                      icon: const Icon(Icons.access_time, size: 18),
                      label: Text(_startTime.format(context)),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // End date & time
              Text(
                context.t.trip_connections.end_datetime,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _selectEndDate,
                      icon: const Icon(Icons.calendar_today, size: 18),
                      label: Text(dateFormat.format(_endDate)),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _selectEndTime,
                      icon: const Icon(Icons.access_time, size: 18),
                      label: Text(_endTime.format(context)),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Create button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _createTrip,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          context.t.trip_connections.create_trip,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
