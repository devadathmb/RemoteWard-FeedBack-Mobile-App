import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../di/locator.dart';
import '../../data/services/auth_service.dart';

// ==========================================
// 1. EVENTS (What the UI tells the BLoC)
// ==========================================
abstract class AuthEvent {}

class SignInRequested extends AuthEvent {}
class SignOutRequested extends AuthEvent {}

// ==========================================
// 2. STATES (What the BLoC tells the UI)
// ==========================================
abstract class AuthState {}

class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class AuthAuthenticated extends AuthState {
  final User user;
  AuthAuthenticated(this.user);
}
class AuthUnauthenticated extends AuthState {}
class AuthError extends AuthState {
  final String error;
  AuthError(this.error);
}

// ==========================================
// 3. THE BLOC (The Brain)
// ==========================================
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  // Grab our globally available AuthService using get_it
  final AuthService _authService = locator<AuthService>();

  AuthBloc() : super(AuthInitial()) {
    
    // When the UI sends a SignInRequested event...
    on<SignInRequested>((event, emit) async {
      emit(AuthLoading()); // Tell the UI to show a loading spinner
      
      try {
        final userCredential = await _authService.signInWithGoogle();
        
        if (userCredential != null && userCredential.user != null) {
          // Success! Tell the UI we are logged in.
          emit(AuthAuthenticated(userCredential.user!));
        } else {
          // User canceled the login dialog
          emit(AuthUnauthenticated());
        }
      } catch (e) {
        // Something broke. Tell the UI to show an error message.
        emit(AuthError(e.toString()));
      }
    });

    // When the UI sends a SignOutRequested event...
    on<SignOutRequested>((event, emit) async {
      emit(AuthLoading());
      await _authService.signOut();
      emit(AuthUnauthenticated());
    });
  }
}