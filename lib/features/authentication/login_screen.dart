import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_bloc.dart';

import '../feedback/user_details_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyan[50],
      body: SafeArea(
        child: BlocConsumer<AuthBloc, AuthState>(
          // 1. The LISTENER: Handles navigation and popups
          listener: (context, state) {
            if (state is AuthAuthenticated) {
              // Show a welcome message
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Welcome, ${state.user.displayName}!')),
              );
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const UserDetailsScreen()),
              );
            } else if (state is AuthError) {
              // Show the error message
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.error),
                  backgroundColor: Colors.redAccent,
                ),
              );
            }
          },
          // 2. The BUILDER: Handles what the user actually sees
          builder: (context, state) {
            // Show a clean loading spinner while talking to Google
            if (state is AuthLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            // The default Login UI
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(
                    Icons.feedback_rounded,
                    size: 80,
                    color: Colors.cyan,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Remoteward\nFeedback',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Please sign in to continue.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 48),

                  // The Google Sign-In Button
                  ElevatedButton.icon(
                    onPressed: () {
                      // Fire the event to the BLoC!
                      context.read<AuthBloc>().add(SignInRequested());
                    },
                    icon: const Icon(Icons.login),
                    label: const Text(
                      'Sign in with Google',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Colors.cyan[600],
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
