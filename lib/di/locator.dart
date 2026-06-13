import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:get_it/get_it.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import '../data/models/database.dart';
import '../data/services/auth_service.dart'; // <-- 1. Ensure this is imported
import '../data/services/biometric_service.dart';
import '../data/services/export_service.dart';
import '../data/services/email_service.dart';

final locator = GetIt.instance;

void setupLocator() {
  // ==========================================
  // REGISTER DATABASE
  // ==========================================
  locator.registerLazySingleton<AppDatabase>(() {
    final lazyDb = LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final file = File(p.join(dbFolder.path, 'feedback_app.sqlite'));
      return NativeDatabase.createInBackground(file);
    });
    return AppDatabase(lazyDb);
  });

  locator.registerLazySingleton(() => BiometricService());
  locator.registerLazySingleton(() => ExportService());
  locator.registerLazySingleton(() => EmailService());
  
  // ==========================================
  // REGISTER AUTH SERVICE
  // ==========================================
  // 2. Ensure this line exists so GetIt knows about the AuthService
  locator.registerLazySingleton<AuthService>(() => AuthService()); 
}