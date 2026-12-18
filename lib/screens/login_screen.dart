import 'package:flutter/material.dart';

import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../contract/services.dart';
import '../theme.dart';
import 'doctors_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

  class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _error;
  bool _busy = false;

  @override
  void initState() {
  super.initState();
  if (ServiceScope.of(context).auth.currentEmail != null) {
  WidgetsBinding.instance.addPostFrameCallback((_) => _openDoctors());
  }
  }

  @override
  void dispose() {
  _emailController.dispose();
  _passwordController.dispose();
  super.dispose();
  }

  void _openDoctors() {
  Navigator.of(context).pushReplacement(
  MaterialPageRoute(builder: (_) => const DoctorsScreen()),
  );
  }
  Future<void> _submit({required bool register}) async {
    final auth = ServiceScope.of(context).auth;
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (register) {
        await auth.register(email, password);
      } else {
        await auth.signIn(email, password);
      }
      if (!mounted) return;
      _openDoctors();
    } on AuthFailure catch (e) {
      if (!mounted) return;
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.local_hospital, size: 64, color: primaryColor),
                const SizedBox(height: 8),
                const Text(
                  'MediBook',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const Text(
                  'Student ID: 22p0176',
                  textAlign: TextAlign.center,
                  style: secondaryStyle,
                ),
                const SizedBox(height: 32),
                TextFormField(
                  key: K.email,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Email'),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  key: K.password,
                  controller: _passwordController,
                  obscureText: true, // hidden text
                  decoration: const InputDecoration(labelText: 'Password'),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  key: K.signIn,
                  onPressed: _busy ? null : () => _submit(register: false),
                  child: const Text('Sign in'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  key: K.register,
                  onPressed: _busy ? null : () => _submit(register: true),
                  child: const Text('Create account'),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _error!,
                    key: K.loginError,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
  }