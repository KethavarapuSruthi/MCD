import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/biometric_service.dart';
import 'package:local_auth/local_auth.dart' show BiometricType;

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  final _biometric = BiometricService();
  String? _message;
  bool _busy = false;
  IconData _icon = Icons.lock;
  String _hint = 'Use your fingerprint, face or phone PIN';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadType();
      _unlock();
    });
  }

  Future<void> _unlock() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _message = null;
    });

    final available = await _biometric.isAvailable();
    if (!available) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _message = 'Please set a screen lock (PIN, pattern or fingerprint) on your phone.';
      });
      return;
    }

    final ok = await _biometric.authenticate();
    if (!mounted) return;

    if (ok) {
      context.go('/'); 
    } else {
      setState(() {
        _busy = false;
        _message = 'Authentication failed. Please try again.';
      });
    }
  }

  Future<void> _loadType() async {
  final types = await _biometric.availableTypes();
  debugPrint('Biometrics on this phone: $types'); // check your console

  final hasFinger = types.contains(BiometricType.fingerprint);
  final hasFace = types.contains(BiometricType.face);

  IconData icon = Icons.lock;
  String hint = 'Use your fingerprint, face or phone PIN';
  if (hasFinger && !hasFace) {
    icon = Icons.fingerprint;
    hint = 'Use your fingerprint or phone PIN';
  } else if (hasFace && !hasFinger) {
    icon = Icons.face;
    hint = 'Use face unlock or phone PIN';
  }

  if (!mounted) return;
  setState(() {
    _icon = icon;
    _hint = hint;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(_icon, size: 80),
              const SizedBox(height: 16),
              const Text('Unlock MCD', style: TextStyle(fontSize: 20)),
              const SizedBox(height: 8),
              Text(_hint, textAlign: TextAlign.center),
              if (_message != null) ...[
                const SizedBox(height: 12),
                Text(_message!, textAlign: TextAlign.center),
              ],
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _busy ? null : _unlock,
                child: const Text('Unlock'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}