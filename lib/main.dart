// I, Ahmed Mohamed Talaat (22p0176), did this exam alone, without help from other students,and used AI only as allowed in section 8.1 and declared in my AI chat history.
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'data/sqflite_appointment_store.dart';
import 'firebase_options.dart';
import 'services/firebase_auth_service.dart';
import 'services/http_doctor_api.dart';

Future<void> main() async {
  // Needed before using plugins (Firebase, sqflite) before runApp
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(MediBookApp(
    auth: FirebaseAuthService(),
    api: HttpDoctorApi(),
    store: SqfliteAppointmentStore(),
  ));
}