import 'package:flutter/material.dart';

import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../models/appointment.dart';
import '../theme.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
List<Appointment> _appointments = [];
bool _loading = true;

@override
void initState() {
super.initState();
_loadAppointments();
}

Future<void> _loadAppointments() async {
// Already sorted by the store (date then time, newest first)
final list = await ServiceScope.of(context).store.getAll();
if (!mounted) return;
setState(() {
_appointments = list;
_loading = false;
});
}

Future<void> _delete(Appointment appointment) async {
// Ask first; returns true only when "Delete" is pressed
final confirmed = await showDialog<bool>(
context: context,
builder: (dialogContext) => AlertDialog(
title: const Text('Delete booking?'),
content: Text('Delete the booking for ${appointment.patientName}?'),
actions: [
TextButton(
key: K.cancelDelete,
onPressed: () => Navigator.of(dialogContext).pop(false),
child: const Text('Cancel'),
),
TextButton(
key: K.confirmDelete,
onPressed: () => Navigator.of(dialogContext).pop(true),
child: const Text('Delete', style: TextStyle(color: Colors.red)),
),
],
),
);
if (confirmed != true || !mounted) return;

await ServiceScope.of(context).store.delete(appointment.id!);
await _loadAppointments();
}

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: const Text('My appointments')),
    body: _buildBody(),
  );
}

Widget _buildBody() {
  if (_loading) {
    return const Center(child: CircularProgressIndicator());
  }
  if (_appointments.isEmpty) {
    return const Center(
      child: Text('No bookings yet.', key: K.emptyAppointments, style: secondaryStyle),
    );
  }
  return ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text('Total: ${_appointments.length}', style: secondaryStyle),
      ),
      for (final a in _appointments)
        Card(
          key: K.appointmentCard(a.id!),
          child: ListTile(
            title: Text(a.patientName, style: nameStyle),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(a.doctorName, style: secondaryStyle),
                Text('${a.date} · ${a.time}', style: secondaryStyle),
              ],
            ),
            trailing: IconButton(
              key: K.appointmentDelete(a.id!),
              icon: const Icon(Icons.delete, color: Colors.red),
              tooltip: 'Delete',
              onPressed: () => _delete(a),
            ),
          ),
        ),
    ],
  );
}
}