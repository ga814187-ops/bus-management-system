import 'package:collegebus/home.dart';
import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
import 'package:collegebus/actioncard.dart';
import 'package:collegebus/atcard.dart';
import 'package:collegebus/attencescreen.dart';
import 'package:collegebus/buscard.dart';
import 'package:collegebus/busschedule.dart';
import 'package:collegebus/complantescreen.dart';
import 'package:collegebus/qrscanner.dart';
import 'package:collegebus/rootmap.dart';
import 'package:collegebus/upcoming.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Student _currentStudent = Student(
    id: 'STU001',
    name: 'Rahul Sharma',
    enrollmentNo: 'CS2023001',
    department: 'Computer Science',
    semester: '6th Semester',
    busRoute: 'Route A - City Center',
    busStop: 'Main Bus Stand',
    profileImage: 'https://randomuser.me/api/portraits/men/32.jpg',
    attendance: 92,
    busPassValidUntil: DateTime.now().add(const Duration(days: 180)),
  );

  int _selectedIndex = 0;
  final PageController _pageController = PageController();
  int _notificationCount = 3;

  final List<Bus> _buses = [
    Bus(
      id: 'BUS101',
      busNumber: 'UP-32-AB-1234',
      busName: 'College Bus 101',
      driverName: 'Rajesh Kumar',
      driverContact: '+91 9876543210',
      routeName: 'City Center Route',
      currentLocation: 'Near Central Mall',
      nextStop: 'College Gate',
      estimatedArrival: '5 min',
      totalSeats: 45,
      availableSeats: 12,
      status: BusStatus.onTime,
      isLiveTracking: true,
    ),
    Bus(
      id: 'BUS102',
      busNumber: 'UP-32-CD-5678',
      busName: 'College Bus 102',
      driverName: 'Amit Singh',
      driverContact: '+91 9876543211',
      routeName: 'Suburban Route',
      currentLocation: 'Green Park',
      nextStop: 'Main Bus Stand',
      estimatedArrival: '15 min',
      totalSeats: 45,
      availableSeats: 25,
      status: BusStatus.delayed,
      isLiveTracking: true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    await Future.delayed(const Duration(milliseconds: 100));
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: _buildAppBar(),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: _selectedIndex == 0 ? _buildFloatingActionButton() : null,
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Welcome back,',
            style: TextStyle(
              fontSize: 12,
              color: const Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            _currentStudent.name,
            style: TextStyle(
              fontSize: 16,
              color: const Color(0xFF1E293B),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
      actions: [
        // Custom badge implementation
        Stack(
          children: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined, size: 24),
              color: const Color(0xFF64748B),
              onPressed: _showNotifications,
            ),
            if (_notificationCount > 0)
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: Text(
                    _notificationCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(width: 8),
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: GestureDetector(
            onTap: () {
              setState(() {
                _selectedIndex = 3;
                _pageController.jumpToPage(3);
              });
            },
            child: CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(_currentStudent.profileImage),
              backgroundColor: const Color(0xFFE2E8F0),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBody() {
    return PageView(
      controller: _pageController,
      onPageChanged: (index) {
        setState(() {
          _selectedIndex = index;
        });
      },
      physics: const BouncingScrollPhysics(),
      children: [
        _buildHomeTab(),
        _buildScheduleTab(),
        _buildAttendanceTab(),
        _buildProfileTab(),
      ],
    );
  }

  Widget _buildHomeTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStudentIdCard(),
          const SizedBox(height: 20),

          // Bus Status Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Your Bus Status',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Bus Cards
          // SizedBox(
          //   height: 200,
          //   child: ListView.builder(
          //     padding: const EdgeInsets.symmetric(horizontal: 16),
          //     scrollDirection: Axis.horizontal,
          //     itemCount: _buses.length,
          //     itemBuilder: (context, index) {
          //       return Padding(
          //         padding: EdgeInsets.only(
          //           right: index == _buses.length - 1 ? 0 : 12,
          //         ),
          //         child: BusCard(bus: _buses[index]),
          //       );
          //     },
          //   ),
          // ),
          const SizedBox(height: 24),

          // Quick Actions
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
          ),
          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.2,
              children: [
                QuickActionCard(
                  icon: Icons.qr_code_scanner,
                  title: 'Scan QR',
                  subtitle: 'Mark Attendance',
                  color: const Color(0xFF4F46E5),
                  onTap: _navigateToQRScanner,
                ),
                QuickActionCard(
                  icon: Icons.location_on,
                  title: 'Live Tracking',
                  subtitle: 'Bus Location',
                  color: const Color(0xFF10B981),
                  onTap: _navigateToRouteMap,
                ),
                QuickActionCard(
                  icon: Icons.schedule,
                  title: 'Schedule',
                  subtitle: 'View Timetable',
                  color: const Color(0xFFF59E0B),
                  onTap: _navigateToBusSchedule,
                ),
                QuickActionCard(
                  icon: Icons.report_problem,
                  title: 'Complaint',
                  subtitle: 'Report Issue',
                  color: const Color(0xFFEF4444),
                  onTap: _navigateToComplaint,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Today's Schedule
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Today's Schedule",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
          ),
          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                UpcomingScheduleCard(
                  time: '7:30 AM',
                  type: 'Morning Pickup',
                  location: 'Main Bus Stand',
                  status: 'On Time',
                  isCompleted: true,
                ),
                const SizedBox(height: 12),
                UpcomingScheduleCard(
                  time: '8:45 AM',
                  type: 'College Arrival',
                  location: 'Main Gate',
                  status: 'Arrived',
                  isCompleted: true,
                ),
                const SizedBox(height: 12),
                UpcomingScheduleCard(
                  time: '5:00 PM',
                  type: 'Evening Departure',
                  location: 'College Gate',
                  status: 'Scheduled',
                  isCompleted: false,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Attendance Summary
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Attendance Summary',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
          ),
          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: AttendanceCard(
              presentDays: 24,
              totalDays: 26,
              attendancePercentage: 92.3,
              onViewDetails: _navigateToAttendance,
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildScheduleTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Schedule Header
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF4F46E5).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.calendar_today,
                        color: Color(0xFF4F46E5),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            DateFormat('EEEE, MMMM d').format(DateTime.now()),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1E293B),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Weekly Schedule',
                            style: TextStyle(
                              fontSize: 14,
                              color: const Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.calendar_month,
                        color: Color(0xFF4F46E5),
                      ),
                      onPressed: _showCalendar,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Daily Schedule
            Text(
              'Daily Schedule',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 12),

            _buildScheduleItem('Morning Pickup', '7:30 AM', 'Main Bus Stand'),
            _buildScheduleItem('College Arrival', '8:45 AM', 'Main Gate'),
            _buildScheduleItem('Classes Start', '9:00 AM', 'Academic Block'),
            _buildScheduleItem('Lunch Break', '1:00 PM', 'Cafeteria'),
            _buildScheduleItem('Evening Departure', '5:00 PM', 'College Gate'),
            _buildScheduleItem('Home Drop', '6:15 PM', 'Main Bus Stand'),
            const SizedBox(height: 24),

            // Route Information
            Text(
              'Route Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 12),

            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4F46E5).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.route,
                            color: Color(0xFF4F46E5),
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Route A - City Center',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF1E293B),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Distance: 12 km | Time: 45 min',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: const Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Route Stops
                    _buildRouteStop('1. Main Bus Stand', '7:30 AM'),
                    _buildRouteStop('2. Central Mall', '7:45 AM'),
                    _buildRouteStop('3. Green Park', '8:00 AM'),
                    _buildRouteStop('4. College Gate', '8:45 AM'),
                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _navigateToRouteMap,
                        icon: const Icon(Icons.map, size: 20),
                        label: const Text('View Full Route Map'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4F46E5),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                      ),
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

  Widget _buildAttendanceTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Attendance Overview
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Overall Attendance',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 180,
                          height: 180,
                          child: CircularProgressIndicator(
                            value: 0.923,
                            strokeWidth: 12,
                            backgroundColor: const Color(0xFFE2E8F0),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Color(0xFF10B981),
                            ),
                          ),
                        ),
                        Column(
                          children: [
                            Text(
                              '92.3%',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF10B981),
                              ),
                            ),
                            Text(
                              'Attendance Rate',
                              style: TextStyle(
                                fontSize: 14,
                                color: const Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildAttendanceStat('Present', '24', Colors.green),
                        _buildAttendanceStat('Late', '2', Colors.orange),
                        _buildAttendanceStat('Absent', '1', Colors.red),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Monthly Attendance Chart
            Text(
              'Monthly Attendance',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 12),

            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'January 2024',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF1E293B),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '94% Attendance',
                            style: TextStyle(
                              fontSize: 12,
                              color: const Color(0xFF10B981),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _buildAttendanceBarChart(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Recent Attendance
            Text(
              'Recent Attendance',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 12),

            ...List.generate(7, (index) {
              final date = DateTime.now().subtract(Duration(days: index));
              final status = index % 3;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  elevation: 1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: status == 0
                            ? const Color(0xFF10B981).withOpacity(0.1)
                            : status == 1
                            ? const Color(0xFFF59E0B).withOpacity(0.1)
                            : const Color(0xFFEF4444).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        status == 0
                            ? Icons.check_circle
                            : status == 1
                            ? Icons.watch_later
                            : Icons.cancel,
                        color: status == 0
                            ? const Color(0xFF10B981)
                            : status == 1
                            ? const Color(0xFFF59E0B)
                            : const Color(0xFFEF4444),
                        size: 20,
                      ),
                    ),
                    title: Text(
                      DateFormat('EEEE, MMMM d').format(date),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                    subtitle: const Text(
                      'Morning: Present | Evening: Present',
                      style: TextStyle(fontSize: 12),
                    ),
                    trailing: Text(
                      status == 0 ? 'Present' : status == 1 ? 'Late' : 'Absent',
                      style: TextStyle(
                        fontSize: 14,
                        color: status == 0
                            ? const Color(0xFF10B981)
                            : status == 1
                            ? const Color(0xFFF59E0B)
                            : const Color(0xFFEF4444),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Header
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 60,
                          backgroundImage: NetworkImage(_currentStudent.profileImage),
                          backgroundColor: const Color(0xFFE2E8F0),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: _editProfile,
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFF4F46E5),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 3),
                              ),
                              child: const Icon(
                                Icons.edit,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _currentStudent.name,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _currentStudent.enrollmentNo,
                      style: TextStyle(
                        fontSize: 14,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Chip(
                      label: const Text('Active Bus Pass'),
                      backgroundColor: const Color(0xFF10B981).withOpacity(0.1),
                      labelStyle: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF10B981),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Student Information
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Student Information',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildInfoRow('Department', _currentStudent.department),
                    _buildInfoRow('Semester', _currentStudent.semester),
                    _buildInfoRow('Bus Route', _currentStudent.busRoute),
                    _buildInfoRow('Bus Stop', _currentStudent.busStop),
                    _buildInfoRow(
                      'Bus Pass Valid Until',
                      DateFormat('dd MMM yyyy').format(_currentStudent.busPassValidUntil),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Profile Actions
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildProfileAction(
                    Icons.qr_code_2,
                    'My QR Code',
                    'Scan for attendance',
                    Icons.chevron_right,
                    _navigateToQRScanner,
                  ),
                  _buildProfileAction(
                    Icons.directions_bus,
                    'Bus Details',
                    'View assigned bus information',
                    Icons.chevron_right,
                    _showBusDetails,
                  ),
                  _buildProfileAction(
                    Icons.history,
                    'Travel History',
                    'View past journeys',
                    Icons.chevron_right,
                    _showTravelHistory,
                  ),
                  _buildProfileAction(
                    Icons.settings,
                    'Settings',
                    'App preferences',
                    Icons.chevron_right,
                    _openSettings,
                  ),
                  _buildProfileAction(
                    Icons.help_center,
                    'Help & Support',
                    'FAQs and contact',
                    Icons.chevron_right,
                    _openHelp,
                  ),
                  _buildProfileAction(
                    Icons.logout,
                    'Logout',
                    'Sign out from app',
                    Icons.logout,
                    _logout,
                    isLogout: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentIdCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'STUDENT ID CARD',
                        style: TextStyle(
                          fontSize: 10,
                          color: const Color(0xFF64748B),
                          fontWeight: FontWeight.w500,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'University of Technology',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'ACTIVE',
                      style: TextStyle(
                        fontSize: 10,
                        color: const Color(0xFF10B981),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _currentStudent.name,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF1E293B),
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildIdInfoRow('Student ID', _currentStudent.id),
                        _buildIdInfoRow('Enrollment No', _currentStudent.enrollmentNo),
                        _buildIdInfoRow('Department', _currentStudent.department),
                        _buildIdInfoRow('Semester', _currentStudent.semester),
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),
                  GestureDetector(
                    onTap: _navigateToQRScanner,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: const Icon(
                        Icons.qr_code_2,
                        size: 60,
                        color: Color(0xFF4F46E5),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Morning Bus',
                          style: TextStyle(
                            fontSize: 12,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                        Text(
                          '7:30 AM',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF1E293B),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Evening Bus',
                          style: TextStyle(
                            fontSize: 12,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                        Text(
                          '5:00 PM',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF1E293B),
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: _navigateToQRScanner,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4F46E5),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Show QR',
                        style: TextStyle(fontSize: 12),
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

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 20,
            spreadRadius: 0,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home_outlined, 'Home', 0),
              _buildNavItem(Icons.schedule_outlined, 'Schedule', 1),
              _buildNavItem(Icons.check_circle_outline, 'Attendance', 2),
              _buildNavItem(Icons.person_outline, 'Profile', 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        setState(() {
          _selectedIndex = index;
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        });
      },
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 24,
              color: isSelected ? const Color(0xFF4F46E5) : const Color(0xFF94A3B8),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? const Color(0xFF4F46E5) : const Color(0xFF94A3B8),
              ),
            ),
            if (isSelected)
              Container(
                margin: const EdgeInsets.only(top: 4),
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  color: Color(0xFF4F46E5),
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: _navigateToQRScanner,
      backgroundColor: const Color(0xFF4F46E5),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      child: const Icon(Icons.qr_code_scanner, size: 24),
    );
  }

  Widget _buildScheduleItem(String title, String time, String location) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF4F46E5).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            Icons.schedule,
            color: const Color(0xFF4F46E5),
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF1E293B),
          ),
        ),
        subtitle: Text(
          location,
          style: const TextStyle(fontSize: 12),
        ),
        trailing: Text(
          time,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF4F46E5),
          ),
        ),
      ),
    );
  }

  Widget _buildRouteStop(String stop, String time) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: Color(0xFF4F46E5),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.location_on, color: Colors.white, size: 12),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              stop,
              style: TextStyle(
                fontSize: 14,
                color: const Color(0xFF1E293B),
              ),
            ),
          ),
          Text(
            time,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceStat(String label, String value, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: const Color(0xFF64748B),
          ),
        ),
      ],
    );
  }

  Widget _buildAttendanceBarChart() {
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final percentages = [0.8, 1.0, 0.6, 0.9, 0.7, 0.5, 1.0];

    return SizedBox(
      height: 150,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(days.length, (index) {
          return _buildBar(percentages[index], days[index]);
        }),
      ),
    );
  }

  Widget _buildBar(double percentage, String day) {
    final color = percentage >= 0.8
        ? const Color(0xFF10B981)
        : percentage >= 0.6
        ? const Color(0xFFF59E0B)
        : const Color(0xFFEF4444);

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 20,
          height: 100 * percentage,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          day,
          style: TextStyle(
            fontSize: 12,
            color: const Color(0xFF64748B),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: TextStyle(
                fontSize: 14,
                color: const Color(0xFF64748B),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF1E293B),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIdInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: const Color(0xFF64748B),
              ),
            ),
          ),
          Expanded(
            child: Text(
              ': $value',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF1E293B),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileAction(
      IconData icon,
      String title,
      String subtitle,
      IconData trailingIcon,
      VoidCallback onTap, {
        bool isLogout = false,
      }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isLogout
              ? const Color(0xFFEF4444).withOpacity(0.1)
              : const Color(0xFF4F46E5).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: isLogout ? const Color(0xFFEF4444) : const Color(0xFF4F46E5),
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: isLogout ? const Color(0xFFEF4444) : const Color(0xFF1E293B),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12),
      ),
      trailing: Icon(
        trailingIcon,
        color: isLogout ? const Color(0xFFEF4444) : const Color(0xFF64748B),
        size: 20,
      ),
      onTap: onTap,
    );
  }

  // Navigation Methods
  void _navigateToQRScanner() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const QRScannerScreen()),
    );
  }

  void _navigateToRouteMap() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RouteMapScreen()),
    );
  }

  void _navigateToBusSchedule() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const BusScheduleScreen()),
    );
  }

  void _navigateToAttendance() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AttendanceScreen()),
    );
  }

  void _navigateToComplaint() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ComplaintScreen()),
    );
  }

  void _showNotifications() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Notifications',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: [
              ListTile(
                leading: const Icon(Icons.info, color: Colors.blue),
                title: const Text('Bus delayed by 10 minutes'),
                subtitle: const Text('Today, 7:20 AM'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.check_circle, color: Colors.green),
                title: const Text('Attendance marked successfully'),
                subtitle: const Text('Yesterday, 8:00 AM'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.warning, color: Colors.orange),
                title: const Text('Bus maintenance scheduled'),
                subtitle: const Text('2 days ago'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _notificationCount = 0;
              });
              Navigator.pop(context);
            },
            child: const Text('Clear All'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showCalendar() {
    showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
  }

  void _editProfile() {
    // Implement edit profile
  }

  void _showBusDetails() {
    // Implement bus details
  }

  void _showTravelHistory() {
    // Implement travel history
  }

  void _openSettings() {
    // Implement settings
  }

  void _openHelp() {
    // Implement help and support
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Logout',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Implement logout logic
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

class DateFormat {
  DateFormat(String s);


  String format(DateTime busPassValidUntil) {
    return "${busPassValidUntil.day}-${busPassValidUntil.month}-${busPassValidUntil.year}";
  }
}

// Enums and classes
enum BusStatus {
  onTime,
  delayed,
  cancelled,
  arrived,
  departed,
}

class Bus {
  final String id;
  final String busNumber;
  final String busName;
  final String driverName;
  final String driverContact;
  final String routeName;
  final String currentLocation;
  final String nextStop;
  final String estimatedArrival;
  final int totalSeats;
  final int availableSeats;
  final BusStatus status;
  final bool isLiveTracking;

  Bus({
    required this.id,
    required this.busNumber,
    required this.busName,
    required this.driverName,
    required this.driverContact,
    required this.routeName,
    required this.currentLocation,
    required this.nextStop,
    required this.estimatedArrival,
    required this.totalSeats,
    required this.availableSeats,
    required this.status,
    required this.isLiveTracking,
  });
}

class Student {
  final String id;
  final String name;
  final String enrollmentNo;
  final String department;
  final String semester;
  final String busRoute;
  final String busStop;
  final String profileImage;
  final double attendance;
  final DateTime busPassValidUntil;

  Student({
    required this.id,
    required this.name,
    required this.enrollmentNo,
    required this.department,
    required this.semester,
    required this.busRoute,
    required this.busStop,
    required this.profileImage,
    required this.attendance,
    required this.busPassValidUntil,
  });
}