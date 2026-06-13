import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:drift/drift.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../di/locator.dart';
import '../../data/models/database.dart';
import '../../data/services/email_service.dart'; // NEW: Imported the email service

// --- 1. THE STATE (The Shopping Cart) ---
// This class holds all the data we collect across the different screens.
class FeedbackState {
  final String name;
  final String email;
  final String contact;
  final String bugDescription;
  final bool isSubmitting;
  final bool isSuccess;
  final String? recoveredImagePath;

  FeedbackState({
    this.name = '',
    this.email = '',
    this.contact = '',
    this.bugDescription = '',
    this.isSubmitting = false,
    this.isSuccess = false,
    this.recoveredImagePath,
  });

  FeedbackState copyWith({
    String? name,
    String? email,
    String? contact,
    String? bugDescription,
    bool? isSubmitting,
    bool? isSuccess,
    String? recoveredImagePath,
  }) {
    return FeedbackState(
      name: name ?? this.name,
      email: email ?? this.email,
      contact: contact ?? this.contact,
      bugDescription: bugDescription ?? this.bugDescription,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSuccess: isSuccess ?? this.isSuccess,
      recoveredImagePath: recoveredImagePath ?? this.recoveredImagePath,
    );
  }
}

// --- 2. THE EVENTS ---
abstract class FeedbackEvent {}

class SaveUserDetailsEvent extends FeedbackEvent {
  final String name;
  final String email;
  final String contact;

  SaveUserDetailsEvent({
    required this.name,
    required this.email,
    required this.contact,
  });
}

class SaveBugDescriptionEvent extends FeedbackEvent {
  final String bugDescription;

  SaveBugDescriptionEvent({required this.bugDescription});
}

// Add this under your other events
class SaveRecoveredImageEvent extends FeedbackEvent {
  final String imagePath;
  SaveRecoveredImageEvent({required this.imagePath});
}

// UPDATED: Now receives the media paths from the UI
class SubmitFeedbackEvent extends FeedbackEvent {
  final List<String> mediaPaths;

  SubmitFeedbackEvent({required this.mediaPaths});
}

// --- 3. THE BLOC (The Manager) ---
class FeedbackBloc extends Bloc<FeedbackEvent, FeedbackState> {
  // Grab the Drift database instance globally via get_it!
  final AppDatabase _db = locator<AppDatabase>();

  FeedbackBloc() : super(FeedbackState()) {
    on<SaveUserDetailsEvent>((event, emit) {
      emit(
        state.copyWith(
          name: event.name,
          email: event.email,
          contact: event.contact,
        ),
      );
    });

    on<SaveBugDescriptionEvent>((event, emit) {
      emit(state.copyWith(bugDescription: event.bugDescription));
    });

    on<SaveRecoveredImageEvent>((event, emit) {
      emit(state.copyWith(recoveredImagePath: event.imagePath));
    });

    // The Final Database Submission Logic
    on<SubmitFeedbackEvent>((event, emit) async {
      // 1. Tell the UI we are currently saving (useful for showing loading spinners)
      emit(state.copyWith(isSubmitting: true));

      try {
        // NEW: Format the list of paths into a single string for the database
        final String mediaLinksString = event.mediaPaths.isEmpty 
            ? 'No media attached' 
            : event.mediaPaths.join(', ');

        // 2. Get the authenticated device owner's email from Firebase
        final deviceOwnerEmail =
            FirebaseAuth.instance.currentUser?.email ?? 'Unknown Owner';

        // 3. Insert the "shopping cart" data into the Drift Database
        await _db.into(_db.feedbackEntries).insert(
          FeedbackEntriesCompanion.insert(
            deviceOwner: deviceOwnerEmail,
            submitterName: state.name,
            submitterEmail: state.email,
            submitterContact: state.contact,
            bugDescription: state.bugDescription,
            // FIX: Dynamic media links saved to database
            mediaLinks: Value(mediaLinksString), 
            userDevice: 'Android/iOS',       
            createdAt: Value(DateTime.now()),
          ),
        );

        // --- NEW EMAIL LOGIC ---
        // Grab the service and send the email in the background
        final emailService = locator<EmailService>();
        await emailService.sendReceiptEmail(
          userEmail: state.email,
          userName: state.name, 
          bugDescription: state.bugDescription,
          mediaPaths: event.mediaPaths,
        );

        // 4. Success! Tell the UI to move to the Thank You screen
        emit(state.copyWith(isSubmitting: false, isSuccess: true));
      } catch (e) {
        // If it fails, stop the loader and print the error
        emit(state.copyWith(isSubmitting: false, isSuccess: false));
        print("Database Insert or Email Error: $e");
      }
    });
  }
}