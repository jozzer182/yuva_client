// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'yuva';

  @override
  String hello(String name) {
    return 'Hello, $name';
  }

  @override
  String get getStarted => 'Get started';

  @override
  String get next => 'Next';

  @override
  String get onboardingTitle1 => 'Relax, your home will shine';

  @override
  String get onboardingTitle2 => 'Book in minutes';

  @override
  String get onboardingTitle3 => 'Find trusted people for home cleaning';

  @override
  String get onboardingDesc1 => 'Enjoy a clean home without worries';

  @override
  String get onboardingDesc2 =>
      'Simple and fast process to schedule your service';

  @override
  String get onboardingDesc3 =>
      'We connect with verified professionals near you';

  @override
  String get continueWithEmail => 'Continue with email';

  @override
  String get continueAsGuest => 'Continue as guest';

  @override
  String get login => 'Log in';

  @override
  String get signup => 'Sign up';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get name => 'Name';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get home => 'Home';

  @override
  String get search => 'Search';

  @override
  String get myBookings => 'My bookings';

  @override
  String get profile => 'Profile';

  @override
  String get searchPlaceholder => 'Search cleaning services...';

  @override
  String get searchFilters => 'Search filters';

  @override
  String get priceRange => 'Price range';

  @override
  String rating(String rating, int count) {
    return '$rating ($count reviews)';
  }

  @override
  String get availability => 'Availability';

  @override
  String get searchResults => 'Search results will appear here';

  @override
  String get categories => 'Categories';

  @override
  String get featuredCleaners => 'Featured';

  @override
  String get noBookingsYet => 'No bookings yet';

  @override
  String get noBookingsDescription =>
      'When you book a service, you will see it here with the status and details.';

  @override
  String get exploreOptions => 'Explore options';

  @override
  String get language => 'Language';

  @override
  String get spanish => 'Español';

  @override
  String get english => 'English';

  @override
  String get logout => 'Log out';

  @override
  String get categoryOnetime => 'One-time cleaning';

  @override
  String get categoryWeekly => 'Weekly cleaning';

  @override
  String get categoryDeep => 'Deep cleaning';

  @override
  String get categoryMoving => 'Moving cleaning';

  @override
  String perHour(String price) {
    return '$price/hour';
  }

  @override
  String yearsExperience(int years) {
    return '$years years of experience';
  }

  @override
  String get newBooking => 'New booking';

  @override
  String get bookingSubtitle =>
      'View and track the status of your scheduled services.';

  @override
  String get stepChooseService => 'Choose service';

  @override
  String get stepPropertyDetails => 'Property details';

  @override
  String get stepFrequencyDate => 'Frequency and date';

  @override
  String get stepAddressNotes => 'Address and notes';

  @override
  String get stepPriceEstimate => 'Price estimate';

  @override
  String get stepSummary => 'Summary';

  @override
  String progressLabel(String step) {
    return 'Step $step';
  }

  @override
  String get chooseServiceHint => 'Pick the cleaning service you need.';

  @override
  String get propertyTypeTitle => 'Property type';

  @override
  String get sizeCategoryTitle => 'Size';

  @override
  String get bedrooms => 'Bedrooms';

  @override
  String get bathrooms => 'Bathrooms';

  @override
  String get frequencyTitle => 'Frequency';

  @override
  String get dateAndTime => 'Date & time';

  @override
  String get durationHours => 'Duration (hours)';

  @override
  String get addressLabel => 'Address';

  @override
  String get addressPlaceholder => 'e.g., 123 Main St, Apt 4B';

  @override
  String get notesLabel => 'Notes';

  @override
  String get notesPlaceholder => 'Gate codes, elevator, pets, instructions...';

  @override
  String get estimatedPriceLabel => 'Estimated price';

  @override
  String get pricePending => 'Calculating...';

  @override
  String get priceDisclaimer =>
      'Final price may change when a professional accepts your request.';

  @override
  String get whatAffectsPrice => 'What affects the price?';

  @override
  String get priceFactors =>
      'We consider service type, space size, frequency, and estimated duration.';

  @override
  String get summaryTitle => 'Booking summary';

  @override
  String get back => 'Back';

  @override
  String get confirmBooking => 'Confirm booking';

  @override
  String get selectServiceFirst => 'Select a service type to continue.';

  @override
  String get serviceStandard => 'Standard clean';

  @override
  String get serviceStandardDesc => 'General routine to refresh every space.';

  @override
  String get serviceDeepClean => 'Deep clean';

  @override
  String get serviceDeepCleanDesc =>
      'Detailed focus on kitchen, bathrooms, and heavy-use areas.';

  @override
  String get serviceMoveOut => 'Move-out clean';

  @override
  String get serviceMoveOutDesc =>
      'Leave everything ready when moving out or in.';

  @override
  String get serviceOffice => 'Office/Shop';

  @override
  String get serviceOfficeDesc => 'Light clean for small offices or shops.';

  @override
  String get propertyApartment => 'Apartment';

  @override
  String get propertyHouse => 'House';

  @override
  String get propertySmallOffice => 'Small office';

  @override
  String get sizeSmall => 'Small';

  @override
  String get sizeMedium => 'Medium';

  @override
  String get sizeLarge => 'Large';

  @override
  String get frequencyOnce => 'One time';

  @override
  String get frequencyWeekly => 'Weekly';

  @override
  String get frequencyBiweekly => 'Biweekly';

  @override
  String get frequencyMonthly => 'Monthly';

  @override
  String get dateLabel => 'Date';

  @override
  String get frequencyLabel => 'Frequency';

  @override
  String get durationLabel => 'Duration';

  @override
  String get roomsLabel => 'Spaces';

  @override
  String roomsCount(int bedrooms, int bathrooms) {
    return '$bedrooms bed / $bathrooms bath';
  }

  @override
  String get bookingSuccessTitle => 'Request sent!';

  @override
  String bookingSuccessSubtitle(String service) {
    return 'We\'ll notify you when $service is accepted.';
  }

  @override
  String get viewMyBookings => 'View my bookings';

  @override
  String get bookingDetailTitle => 'Booking detail';

  @override
  String get noNotesPlaceholder => 'No extra notes';

  @override
  String get assignedCleanerPlaceholder => 'Assigned professional';

  @override
  String get assignedCleanerHint =>
      'You\'ll see the assigned cleaner and profile here once available.';

  @override
  String get upcomingBookings => 'Upcoming';

  @override
  String get pastBookings => 'Past';

  @override
  String get serviceTypeLabel => 'Service type';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusInProgress => 'In progress';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get editProfileTitle => 'Edit information';

  @override
  String get settings => 'Settings';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsSubtitle => 'Receive alerts about your services';

  @override
  String get marketingOptIn => 'Offers and promotions';

  @override
  String get marketingSubtitle => 'Get news and discounts';

  @override
  String get myReviews => 'My reviews';

  @override
  String get myReviewsSubtitle => 'Review your past ratings';

  @override
  String get viewAllReviews => 'View all reviews';

  @override
  String get noReviewsYet => 'No reviews yet';

  @override
  String get noReviewsDescription =>
      'When you complete a service, you can rate it here.';

  @override
  String get rateServiceTitle => 'Rate service';

  @override
  String get ratingPromptTitle => 'How was your experience?';

  @override
  String get ratingPromptSubtitle =>
      'Your feedback helps us improve service quality.';

  @override
  String get ratingOptionalComment => 'Comment (optional)';

  @override
  String get ratingCommentHint => 'Tell us about your service experience...';

  @override
  String get submitRating => 'Submit rating';

  @override
  String get updateRating => 'Update rating';

  @override
  String get ratingSuccess => 'Thank you for your rating!';

  @override
  String get genericError => 'An error occurred. Please try again.';

  @override
  String bookingRatedLabel(String stars) {
    return 'Rated: $stars stars';
  }

  @override
  String get bookingAwaitingRating => 'Tap to rate this service';

  @override
  String get rateNow => 'Rate';

  @override
  String get viewRating => 'View';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get cancel => 'Cancel';

  @override
  String get profileUpdated => 'Profile updated successfully';
}
