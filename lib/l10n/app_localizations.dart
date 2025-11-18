import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// The application name
  ///
  /// In es, this message translates to:
  /// **'yuva'**
  String get appName;

  /// Greeting message
  ///
  /// In es, this message translates to:
  /// **'Hola, {name}'**
  String hello(String name);

  /// Get started button
  ///
  /// In es, this message translates to:
  /// **'Comenzar'**
  String get getStarted;

  /// Next button
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get next;

  /// First onboarding screen title
  ///
  /// In es, this message translates to:
  /// **'Relájate, tu hogar queda brillante'**
  String get onboardingTitle1;

  /// Second onboarding screen title
  ///
  /// In es, this message translates to:
  /// **'Reserva en minutos'**
  String get onboardingTitle2;

  /// Third onboarding screen title
  ///
  /// In es, this message translates to:
  /// **'Encuentra personas de confianza para aseo en casa'**
  String get onboardingTitle3;

  /// First onboarding screen description
  ///
  /// In es, this message translates to:
  /// **'Disfruta de un hogar limpio sin preocupaciones'**
  String get onboardingDesc1;

  /// Second onboarding screen description
  ///
  /// In es, this message translates to:
  /// **'Proceso simple y rápido para agendar tu servicio'**
  String get onboardingDesc2;

  /// Third onboarding screen description
  ///
  /// In es, this message translates to:
  /// **'Conectamos con profesionales verificados cerca de ti'**
  String get onboardingDesc3;

  /// Continue with email button
  ///
  /// In es, this message translates to:
  /// **'Continuar con correo'**
  String get continueWithEmail;

  /// Continue as guest button
  ///
  /// In es, this message translates to:
  /// **'Continuar como invitado'**
  String get continueAsGuest;

  /// Login button
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión'**
  String get login;

  /// Sign up button
  ///
  /// In es, this message translates to:
  /// **'Crear cuenta'**
  String get signup;

  /// Email field label
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get email;

  /// Password field label
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get password;

  /// Name field label
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get name;

  /// Already have account text
  ///
  /// In es, this message translates to:
  /// **'¿Ya tienes cuenta?'**
  String get alreadyHaveAccount;

  /// Don't have account text
  ///
  /// In es, this message translates to:
  /// **'¿No tienes cuenta?'**
  String get dontHaveAccount;

  /// Home navigation label
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get home;

  /// Search navigation label
  ///
  /// In es, this message translates to:
  /// **'Buscar'**
  String get search;

  /// My bookings navigation label
  ///
  /// In es, this message translates to:
  /// **'Mis reservas'**
  String get myBookings;

  /// Profile navigation label
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get profile;

  /// Search field placeholder
  ///
  /// In es, this message translates to:
  /// **'Buscar servicios de limpieza...'**
  String get searchPlaceholder;

  /// Search filters section title
  ///
  /// In es, this message translates to:
  /// **'Filtros de búsqueda'**
  String get searchFilters;

  /// Price range filter
  ///
  /// In es, this message translates to:
  /// **'Rango de precio'**
  String get priceRange;

  /// Rating display
  ///
  /// In es, this message translates to:
  /// **'{rating} ({count} reseñas)'**
  String rating(String rating, int count);

  /// Availability filter
  ///
  /// In es, this message translates to:
  /// **'Disponibilidad'**
  String get availability;

  /// Search results placeholder
  ///
  /// In es, this message translates to:
  /// **'Resultados de búsqueda aparecerán aquí'**
  String get searchResults;

  /// Categories section title
  ///
  /// In es, this message translates to:
  /// **'Categorías'**
  String get categories;

  /// Featured cleaners section title
  ///
  /// In es, this message translates to:
  /// **'Destacados'**
  String get featuredCleaners;

  /// Empty bookings message
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes reservas'**
  String get noBookingsYet;

  /// Empty bookings description
  ///
  /// In es, this message translates to:
  /// **'Cuando reserves un servicio, lo verás aquí con el estado y los detalles.'**
  String get noBookingsDescription;

  /// Explore options button
  ///
  /// In es, this message translates to:
  /// **'Explorar opciones'**
  String get exploreOptions;

  /// Language label
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get language;

  /// Spanish language name
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get spanish;

  /// English language name
  ///
  /// In es, this message translates to:
  /// **'English'**
  String get english;

  /// Logout button
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get logout;

  /// One-time cleaning category
  ///
  /// In es, this message translates to:
  /// **'Aseo puntual'**
  String get categoryOnetime;

  /// Weekly cleaning category
  ///
  /// In es, this message translates to:
  /// **'Aseo semanal'**
  String get categoryWeekly;

  /// Deep cleaning category
  ///
  /// In es, this message translates to:
  /// **'Limpieza profunda'**
  String get categoryDeep;

  /// Moving cleaning category
  ///
  /// In es, this message translates to:
  /// **'Mudanza'**
  String get categoryMoving;

  /// Price per hour
  ///
  /// In es, this message translates to:
  /// **'{price}/hora'**
  String perHour(String price);

  /// Years of experience
  ///
  /// In es, this message translates to:
  /// **'{years} años de experiencia'**
  String yearsExperience(int years);

  /// No description provided for @newBooking.
  ///
  /// In es, this message translates to:
  /// **'Nueva reserva'**
  String get newBooking;

  /// No description provided for @bookingSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Visualiza y sigue el estado de tus servicios agendados.'**
  String get bookingSubtitle;

  /// No description provided for @stepChooseService.
  ///
  /// In es, this message translates to:
  /// **'Elige el servicio'**
  String get stepChooseService;

  /// No description provided for @stepPropertyDetails.
  ///
  /// In es, this message translates to:
  /// **'Detalles de la propiedad'**
  String get stepPropertyDetails;

  /// No description provided for @stepFrequencyDate.
  ///
  /// In es, this message translates to:
  /// **'Frecuencia y fecha'**
  String get stepFrequencyDate;

  /// No description provided for @stepAddressNotes.
  ///
  /// In es, this message translates to:
  /// **'Dirección y notas'**
  String get stepAddressNotes;

  /// No description provided for @stepPriceEstimate.
  ///
  /// In es, this message translates to:
  /// **'Precio estimado'**
  String get stepPriceEstimate;

  /// No description provided for @stepSummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen'**
  String get stepSummary;

  /// No description provided for @progressLabel.
  ///
  /// In es, this message translates to:
  /// **'Paso {step}'**
  String progressLabel(String step);

  /// No description provided for @chooseServiceHint.
  ///
  /// In es, this message translates to:
  /// **'Selecciona el tipo de limpieza que necesitas.'**
  String get chooseServiceHint;

  /// No description provided for @propertyTypeTitle.
  ///
  /// In es, this message translates to:
  /// **'Tipo de propiedad'**
  String get propertyTypeTitle;

  /// No description provided for @sizeCategoryTitle.
  ///
  /// In es, this message translates to:
  /// **'Tamaño'**
  String get sizeCategoryTitle;

  /// No description provided for @bedrooms.
  ///
  /// In es, this message translates to:
  /// **'Habitaciones'**
  String get bedrooms;

  /// No description provided for @bathrooms.
  ///
  /// In es, this message translates to:
  /// **'Baños'**
  String get bathrooms;

  /// No description provided for @frequencyTitle.
  ///
  /// In es, this message translates to:
  /// **'Frecuencia'**
  String get frequencyTitle;

  /// No description provided for @dateAndTime.
  ///
  /// In es, this message translates to:
  /// **'Fecha y hora'**
  String get dateAndTime;

  /// No description provided for @durationHours.
  ///
  /// In es, this message translates to:
  /// **'Duración (horas)'**
  String get durationHours;

  /// No description provided for @addressLabel.
  ///
  /// In es, this message translates to:
  /// **'Dirección'**
  String get addressLabel;

  /// No description provided for @addressPlaceholder.
  ///
  /// In es, this message translates to:
  /// **'Ej: Calle 34 #12-45, Apto 402'**
  String get addressPlaceholder;

  /// No description provided for @notesLabel.
  ///
  /// In es, this message translates to:
  /// **'Notas'**
  String get notesLabel;

  /// No description provided for @notesPlaceholder.
  ///
  /// In es, this message translates to:
  /// **'Instrucciones adicionales (portería, mascotas, acceso...)'**
  String get notesPlaceholder;

  /// No description provided for @estimatedPriceLabel.
  ///
  /// In es, this message translates to:
  /// **'Precio estimado'**
  String get estimatedPriceLabel;

  /// No description provided for @pricePending.
  ///
  /// In es, this message translates to:
  /// **'Calculando...'**
  String get pricePending;

  /// No description provided for @priceDisclaimer.
  ///
  /// In es, this message translates to:
  /// **'El precio final puede cambiar cuando un profesional acepte tu solicitud.'**
  String get priceDisclaimer;

  /// No description provided for @whatAffectsPrice.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo calculamos el precio?'**
  String get whatAffectsPrice;

  /// No description provided for @priceFactors.
  ///
  /// In es, this message translates to:
  /// **'Consideramos el tipo de servicio, tamaño del espacio, frecuencia y duración estimada.'**
  String get priceFactors;

  /// No description provided for @summaryTitle.
  ///
  /// In es, this message translates to:
  /// **'Resumen de tu reserva'**
  String get summaryTitle;

  /// No description provided for @back.
  ///
  /// In es, this message translates to:
  /// **'Atrás'**
  String get back;

  /// No description provided for @confirmBooking.
  ///
  /// In es, this message translates to:
  /// **'Confirmar reserva'**
  String get confirmBooking;

  /// No description provided for @selectServiceFirst.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un tipo de servicio para continuar.'**
  String get selectServiceFirst;

  /// No description provided for @serviceStandard.
  ///
  /// In es, this message translates to:
  /// **'Limpieza completa'**
  String get serviceStandard;

  /// No description provided for @serviceStandardDesc.
  ///
  /// In es, this message translates to:
  /// **'Rutina general para dejar cada espacio fresco.'**
  String get serviceStandardDesc;

  /// No description provided for @serviceDeepClean.
  ///
  /// In es, this message translates to:
  /// **'Limpieza profunda'**
  String get serviceDeepClean;

  /// No description provided for @serviceDeepCleanDesc.
  ///
  /// In es, this message translates to:
  /// **'Atención detallada en cocina, baños y zonas de alto uso.'**
  String get serviceDeepCleanDesc;

  /// No description provided for @serviceMoveOut.
  ///
  /// In es, this message translates to:
  /// **'Limpieza de mudanza'**
  String get serviceMoveOut;

  /// No description provided for @serviceMoveOutDesc.
  ///
  /// In es, this message translates to:
  /// **'Deja todo listo al entregar o recibir un espacio.'**
  String get serviceMoveOutDesc;

  /// No description provided for @serviceOffice.
  ///
  /// In es, this message translates to:
  /// **'Oficina/Local'**
  String get serviceOffice;

  /// No description provided for @serviceOfficeDesc.
  ///
  /// In es, this message translates to:
  /// **'Limpieza ligera para oficinas o locales pequeños.'**
  String get serviceOfficeDesc;

  /// No description provided for @propertyApartment.
  ///
  /// In es, this message translates to:
  /// **'Apartamento'**
  String get propertyApartment;

  /// No description provided for @propertyHouse.
  ///
  /// In es, this message translates to:
  /// **'Casa'**
  String get propertyHouse;

  /// No description provided for @propertySmallOffice.
  ///
  /// In es, this message translates to:
  /// **'Oficina pequeña'**
  String get propertySmallOffice;

  /// No description provided for @sizeSmall.
  ///
  /// In es, this message translates to:
  /// **'Pequeño'**
  String get sizeSmall;

  /// No description provided for @sizeMedium.
  ///
  /// In es, this message translates to:
  /// **'Mediano'**
  String get sizeMedium;

  /// No description provided for @sizeLarge.
  ///
  /// In es, this message translates to:
  /// **'Grande'**
  String get sizeLarge;

  /// No description provided for @frequencyOnce.
  ///
  /// In es, this message translates to:
  /// **'Una sola vez'**
  String get frequencyOnce;

  /// No description provided for @frequencyWeekly.
  ///
  /// In es, this message translates to:
  /// **'Semanal'**
  String get frequencyWeekly;

  /// No description provided for @frequencyBiweekly.
  ///
  /// In es, this message translates to:
  /// **'Quincenal'**
  String get frequencyBiweekly;

  /// No description provided for @frequencyMonthly.
  ///
  /// In es, this message translates to:
  /// **'Mensual'**
  String get frequencyMonthly;

  /// No description provided for @dateLabel.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get dateLabel;

  /// No description provided for @frequencyLabel.
  ///
  /// In es, this message translates to:
  /// **'Frecuencia'**
  String get frequencyLabel;

  /// No description provided for @durationLabel.
  ///
  /// In es, this message translates to:
  /// **'Duración'**
  String get durationLabel;

  /// No description provided for @roomsLabel.
  ///
  /// In es, this message translates to:
  /// **'Espacios'**
  String get roomsLabel;

  /// No description provided for @roomsCount.
  ///
  /// In es, this message translates to:
  /// **'{bedrooms} hab / {bathrooms} baños'**
  String roomsCount(int bedrooms, int bathrooms);

  /// No description provided for @bookingSuccessTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Solicitud enviada!'**
  String get bookingSuccessTitle;

  /// No description provided for @bookingSuccessSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Recibirás notificaciones cuando {service} sea aceptado.'**
  String bookingSuccessSubtitle(String service);

  /// No description provided for @viewMyBookings.
  ///
  /// In es, this message translates to:
  /// **'Ver mis reservas'**
  String get viewMyBookings;

  /// No description provided for @bookingDetailTitle.
  ///
  /// In es, this message translates to:
  /// **'Detalle de la reserva'**
  String get bookingDetailTitle;

  /// No description provided for @noNotesPlaceholder.
  ///
  /// In es, this message translates to:
  /// **'Sin notas adicionales'**
  String get noNotesPlaceholder;

  /// No description provided for @assignedCleanerPlaceholder.
  ///
  /// In es, this message translates to:
  /// **'Profesional asignado'**
  String get assignedCleanerPlaceholder;

  /// No description provided for @assignedCleanerHint.
  ///
  /// In es, this message translates to:
  /// **'Aquí verás quién tome tu servicio y su perfil cuando esté disponible.'**
  String get assignedCleanerHint;

  /// No description provided for @upcomingBookings.
  ///
  /// In es, this message translates to:
  /// **'Próximas'**
  String get upcomingBookings;

  /// No description provided for @pastBookings.
  ///
  /// In es, this message translates to:
  /// **'Pasadas'**
  String get pastBookings;

  /// No description provided for @serviceTypeLabel.
  ///
  /// In es, this message translates to:
  /// **'Tipo de servicio'**
  String get serviceTypeLabel;

  /// No description provided for @statusPending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get statusPending;

  /// No description provided for @statusInProgress.
  ///
  /// In es, this message translates to:
  /// **'En progreso'**
  String get statusInProgress;

  /// No description provided for @statusCompleted.
  ///
  /// In es, this message translates to:
  /// **'Completado'**
  String get statusCompleted;

  /// No description provided for @statusCancelled.
  ///
  /// In es, this message translates to:
  /// **'Cancelado'**
  String get statusCancelled;

  /// No description provided for @editProfile.
  ///
  /// In es, this message translates to:
  /// **'Editar perfil'**
  String get editProfile;

  /// No description provided for @editProfileTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar información'**
  String get editProfileTitle;

  /// No description provided for @settings.
  ///
  /// In es, this message translates to:
  /// **'Configuración'**
  String get settings;

  /// No description provided for @notifications.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones'**
  String get notifications;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Recibe alertas de tus servicios'**
  String get notificationsSubtitle;

  /// No description provided for @marketingOptIn.
  ///
  /// In es, this message translates to:
  /// **'Ofertas y promociones'**
  String get marketingOptIn;

  /// No description provided for @marketingSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Recibe novedades y descuentos'**
  String get marketingSubtitle;

  /// No description provided for @myReviews.
  ///
  /// In es, this message translates to:
  /// **'Mis reseñas'**
  String get myReviews;

  /// No description provided for @myReviewsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Revisa tus calificaciones anteriores'**
  String get myReviewsSubtitle;

  /// No description provided for @viewAllReviews.
  ///
  /// In es, this message translates to:
  /// **'Ver todas las reseñas'**
  String get viewAllReviews;

  /// No description provided for @noReviewsYet.
  ///
  /// In es, this message translates to:
  /// **'Aún no has dejado reseñas'**
  String get noReviewsYet;

  /// No description provided for @noReviewsDescription.
  ///
  /// In es, this message translates to:
  /// **'Cuando completes un servicio podrás calificarlo aquí.'**
  String get noReviewsDescription;

  /// No description provided for @rateServiceTitle.
  ///
  /// In es, this message translates to:
  /// **'Calificar servicio'**
  String get rateServiceTitle;

  /// No description provided for @ratingPromptTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo fue tu experiencia?'**
  String get ratingPromptTitle;

  /// No description provided for @ratingPromptSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tu opinión nos ayuda a mejorar la calidad del servicio.'**
  String get ratingPromptSubtitle;

  /// No description provided for @ratingOptionalComment.
  ///
  /// In es, this message translates to:
  /// **'Comentario (opcional)'**
  String get ratingOptionalComment;

  /// No description provided for @ratingCommentHint.
  ///
  /// In es, this message translates to:
  /// **'Cuéntanos sobre tu experiencia con el servicio...'**
  String get ratingCommentHint;

  /// No description provided for @submitRating.
  ///
  /// In es, this message translates to:
  /// **'Enviar calificación'**
  String get submitRating;

  /// No description provided for @updateRating.
  ///
  /// In es, this message translates to:
  /// **'Actualizar calificación'**
  String get updateRating;

  /// No description provided for @ratingSuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Gracias por tu calificación!'**
  String get ratingSuccess;

  /// No description provided for @genericError.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error. Intenta nuevamente.'**
  String get genericError;

  /// No description provided for @bookingRatedLabel.
  ///
  /// In es, this message translates to:
  /// **'Calificado: {stars} estrellas'**
  String bookingRatedLabel(String stars);

  /// No description provided for @bookingAwaitingRating.
  ///
  /// In es, this message translates to:
  /// **'Toca para calificar este servicio'**
  String get bookingAwaitingRating;

  /// No description provided for @rateNow.
  ///
  /// In es, this message translates to:
  /// **'Calificar'**
  String get rateNow;

  /// No description provided for @viewRating.
  ///
  /// In es, this message translates to:
  /// **'Ver'**
  String get viewRating;

  /// No description provided for @saveChanges.
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get saveChanges;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @profileUpdated.
  ///
  /// In es, this message translates to:
  /// **'Perfil actualizado exitosamente'**
  String get profileUpdated;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
