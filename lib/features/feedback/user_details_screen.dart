import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';


import 'feedback_bloc.dart';
import 'bug_description_screen.dart';
import '../../di/locator.dart';
import '../../data/services/biometric_service.dart';
import '../../data/services/export_service.dart';
import '../authentication/auth_bloc.dart';
import '../authentication/login_screen.dart';

class UserDetailsScreen extends StatefulWidget {
  const UserDetailsScreen({super.key});

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _contactController = TextEditingController();
  
  String _completePhoneNumber = '';

  // 🔴 NEW: Manual error state controller for the phone field
  String? _phoneErrorText;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _contactController.dispose();
    super.dispose();
  }
  
  @override
  void initState() {
    super.initState();
    _retrieveLostCameraData();
  }

  // 🔴 NEW: The Production Recovery Logic
  Future<void> _retrieveLostCameraData() async {
    // 1. Android is the only platform that aggressively kills apps for the camera
    if (!Platform.isAndroid) return;

    final picker = ImagePicker();
    final response = await picker.retrieveLostData();

    // 2. If no data was lost, just do nothing
    if (response.isEmpty || response.file == null) return;

    // 3. We successfully recovered the photo!
    if (mounted) {
      // Save it securely in the BLoC
      context.read<FeedbackBloc>().add(SaveRecoveredImageEvent(imagePath: response.file!.path));

      // Alert the user about what just happened
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('App restarted due to low memory. Photo recovered! Please re-enter your details.'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 6),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: IconButton(
            icon: _buildProfileAvatar(),
            onPressed: () => _showProfileDialog(context),
          ),
        ),
        title: const Text('Submitter Details'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            tooltip: 'Export Feedback',
            onPressed: () async {
              final biometricService = locator<BiometricService>();
              final exportService = locator<ExportService>();
              final isAuthenticated = await biometricService.authenticate();

              if (isAuthenticated) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Exporting data...')),
                );

                final String? path = await exportService.exportFeedbackToCsv();

                if (!context.mounted) return;

                if (path != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Success! Saved to: $path'),
                      backgroundColor: Colors.green,
                      duration: const Duration(seconds: 4),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Export failed. Check logs.'),
                      backgroundColor: Colors.red[400],
                    ),
                  );
                }
              } else {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Authentication required to export data.'),
                    backgroundColor: Colors.orange,
                  ),
                );
              }
            },
          ),
        ],
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Who is submitting this feedback?',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 24),
                      TextFormField(
                        controller: _nameController,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Full Name',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter a name.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        onFieldSubmitted: (_) =>
                            FocusScope.of(context).nextFocus(),
                        decoration: const InputDecoration(
                          labelText: 'Email Address',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.email),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter an email address.';
                          }
                          final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                          if (!emailRegex.hasMatch(value)) {
                            return 'Please enter a valid email.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      IntlPhoneField(
                        controller: _contactController,
                        autovalidateMode: AutovalidateMode.disabled,
                        keyboardType: TextInputType.phone,
                        showDropdownIcon: false,
                        flagsButtonPadding: const EdgeInsets.only(left: 6),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        // REMOVED CONST: We need decoration to rebuild dynamically now
                        decoration: InputDecoration(
                          labelText: 'Contact Number',
                          border: const OutlineInputBorder(
                            borderSide: BorderSide(),
                          ),
                          prefixIcon: const Icon(Icons.contact_phone),
                          errorText: _phoneErrorText,
                        ),
                        initialCountryCode: 'IN',
                        onChanged: (phone) {
                          // Clean up the error border as soon as they start typing!
                          if (_phoneErrorText != null) {
                            setState(() {
                              _phoneErrorText = null;
                            });
                          }
                          _completePhoneNumber = phone.completeNumber;
                        },
                        // We deleted our custom validator here!
                        // The library will handle invalid length checks internally,
                        // and our button handles the empty check.
                      ),
                      const Spacer(),
                      const SizedBox(height: 32),
                      ElevatedButton(
                        onPressed: () {
                          // 1. Manually check the phone field for emptiness FIRST
                          setState(() {
                            if (_contactController.text.trim().isEmpty) {
                              _phoneErrorText =
                                  'Please enter a contact number.';
                            } else {
                              _phoneErrorText = null;
                            }
                          });

                          // 2. Trigger the form validators (Name, Email, and Phone Length)
                          bool isFormValid = _formKey.currentState!.validate();

                          // 3. Only proceed if ALL rules are met
                          if (isFormValid && _phoneErrorText == null) {
                            context.read<FeedbackBloc>().add(
                              SaveUserDetailsEvent(
                                name: _nameController.text,
                                email: _emailController.text,
                                contact: _completePhoneNumber,
                              ),
                            );
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const BugDescriptionScreen(),
                              ),
                            );
                          }
                        },
                        child: const Text('Next: Bug Description'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  // Helper 1: Builds the circular avatar for the AppBar
  Widget _buildProfileAvatar() {
    final user = FirebaseAuth.instance.currentUser;
    final photoUrl = user?.photoURL;

    return CircleAvatar(
      radius: 16,
      backgroundColor: Colors.cyan.shade100,
      backgroundImage: photoUrl != null ? NetworkImage(photoUrl) : null,
      child: photoUrl == null 
          ? const Icon(Icons.person, size: 20, color: Colors.cyan) 
          : null,
    );
  }

  // Helper 2: Shows the popup dialog with details and logout
  void _showProfileDialog(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          contentPadding: const EdgeInsets.all(24),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Large Profile Picture
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.cyan.shade100,
                backgroundImage: user?.photoURL != null ? NetworkImage(user!.photoURL!) : null,
                child: user?.photoURL == null 
                    ? const Icon(Icons.person, size: 40, color: Colors.cyan) 
                    : null,
              ),
              const SizedBox(height: 16),
              
              // Display Name
              Text(
                user?.displayName ?? 'Device Owner',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              
              // Email Address
              Text(
                user?.email ?? 'Unknown Email',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              
              // Logout Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade50,
                    foregroundColor: Colors.red,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout', style: TextStyle(fontWeight: FontWeight.bold)),
                  onPressed: () {
                    // 1. Close the dialog first
                    Navigator.pop(dialogContext);
                    
                    // 2. Tell the BLoC to clear the session
                    context.read<AuthBloc>().add(SignOutRequested());
                    
                    // 3. Route back to the Login Screen and clear navigation stack
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                      (route) => false,
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
