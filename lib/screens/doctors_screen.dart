import 'package:flutter/material.dart';

import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../models/doctor.dart';
import '../theme.dart';
import 'appointments_screen.dart';
import 'booking_screen.dart';
import 'login_screen.dart';

class DoctorsScreen extends StatefulWidget {
  const DoctorsScreen({super.key});

  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

  class _DoctorsScreenState extends State<DoctorsScreen> {
  List<Doctor> _doctors = [];
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
  super.initState();
  _loadDoctors();
  }

  Future<void> _loadDoctors() async {
  setState(() {
  _loading = true;
  _failed = false;
  });
  try {
  final doctors = await ServiceScope.of(context).api.fetchDoctors();
  if (!mounted) return;
  setState(() {
  _doctors = doctors;
  _loading = false;
  });
  } catch (e) {
  if (!mounted) return;
  setState(() {
  _failed = true;
  _loading = false;
  });
  }
  }

  Future<void> _logout() async {
  await ServiceScope.of(context).auth.signOut();
  if (!mounted) return;
  // Back to Login and remove every screen behind it
  Navigator.of(context).pushAndRemoveUntil(
  MaterialPageRoute(builder: (_) => const LoginScreen()),
  (route) => false,
  );
  }
  void _openBooking(Doctor doctor) {

  Navigator.of(context).push(
  MaterialPageRoute(
  builder: (_) => BookingScreen(
  doctorId: doctor.id,
  doctorName: doctor.name,
  city: doctor.city,
  ),
  ),
  );
  }
  @override
  Widget build(BuildContext context) {
    final email = ServiceScope.of(context).auth.currentEmail ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctors'),
        actions: [
          IconButton(
            key: K.openAppointments,
            icon: const Icon(Icons.calendar_month),
            tooltip: 'My appointments',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AppointmentsScreen()),
            ),
          ),
          IconButton(
            key: K.logout,
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: _logout,
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text('Hello, $email', key: K.greeting, style: secondaryStyle),
          ),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator(key: K.doctorsLoading));
    }
    if (_failed) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Could not load doctors. Check your internet connection.',
                key: K.doctorsError,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: _loadDoctors, child: const Text('Retry')),
            ],
          ),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: _doctors.length,
      itemBuilder: (context, index) {
        final doctor = _doctors[index];
        return Card(
          key: K.doctorCard(doctor.id),
          child: ListTile(
            onTap: () => _openBooking(doctor),
            leading: const CircleAvatar(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              child: Icon(Icons.person),
            ),
            title: Text(doctor.name, style: nameStyle),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(doctor.city, style: secondaryStyle),
                Text(doctor.phone, style: secondaryStyle),
              ],
            ),
          ),
        );
      },
    );
  }
  }