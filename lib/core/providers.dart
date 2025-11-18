import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yuva/data/models/user.dart';
import 'package:yuva/data/repositories/auth_repository.dart';
import 'package:yuva/data/repositories/booking_repository.dart';
import 'package:yuva/data/repositories/category_repository.dart';
import 'package:yuva/data/repositories/cleaner_repository.dart';
import 'package:yuva/data/repositories/ratings_repository.dart';
import 'package:yuva/data/repositories_dummy/booking_repository_dummy.dart';
import 'package:yuva/data/repositories_dummy/dummy_auth_repository.dart';
import 'package:yuva/data/repositories_dummy/dummy_category_repository.dart';
import 'package:yuva/data/repositories_dummy/dummy_cleaner_repository.dart';
import 'package:yuva/data/repositories_dummy/dummy_ratings_repository.dart';
import 'package:yuva/data/services/booking_price_calculator.dart';

import 'settings_controller.dart';

// Repository Providers (use dummy implementations for Phase 1/2)
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return DummyAuthRepository();
});

final cleanerRepositoryProvider = Provider<CleanerRepository>((ref) {
  return DummyCleanerRepository();
});

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  return DummyCategoryRepository();
});

final bookingRepositoryProvider = Provider<BookingRepository>((ref) {
  return DummyBookingRepository();
});

final bookingPriceCalculatorProvider = Provider<BookingPriceCalculator>((ref) {
  return const BookingPriceCalculator();
});

final ratingsRepositoryProvider = Provider<RatingsRepository>((ref) {
  return DummyRatingsRepository();
});

// Auth State Provider
final currentUserProvider = StateProvider<User?>((ref) => null);

// App settings (locale + toggles)
final appSettingsProvider =
    StateNotifierProvider<AppSettingsController, AppSettings>((ref) => AppSettingsController());
