/// Generated file. Do not edit.
///
/// Original: lib/i18n
/// To regenerate, run: `dart run slang`
///
/// Locales: 6
/// Strings: 2923 (487 per locale)
///
/// Built on 2025-12-09 at 10:11 UTC

// coverage:ignore-file
// ignore_for_file: type=lint

import 'package:flutter/widgets.dart';
import 'package:slang/builder/model/node.dart';
import 'package:slang_flutter/slang_flutter.dart';
export 'package:slang_flutter/slang_flutter.dart';

const AppLocale _baseLocale = AppLocale.en;

/// Supported locales, see extension methods below.
///
/// Usage:
/// - LocaleSettings.setLocale(AppLocale.en) // set locale
/// - Locale locale = AppLocale.en.flutterLocale // get flutter locale from enum
/// - if (LocaleSettings.currentLocale == AppLocale.en) // locale check
enum AppLocale with BaseAppLocale<AppLocale, Translations> {
	en(languageCode: 'en', build: Translations.build),
	hi(languageCode: 'hi', build: _StringsHi.build),
	khr(languageCode: 'khr', build: _StringsKhr.build),
	mun(languageCode: 'mun', build: _StringsMun.build),
	ngp(languageCode: 'ngp', build: _StringsNgp.build),
	sat(languageCode: 'sat', build: _StringsSat.build);

	const AppLocale({required this.languageCode, this.scriptCode, this.countryCode, required this.build}); // ignore: unused_element

	@override final String languageCode;
	@override final String? scriptCode;
	@override final String? countryCode;
	@override final TranslationBuilder<AppLocale, Translations> build;

	/// Gets current instance managed by [LocaleSettings].
	Translations get translations => LocaleSettings.instance.translationMap[this]!;
}

/// Method A: Simple
///
/// No rebuild after locale change.
/// Translation happens during initialization of the widget (call of t).
/// Configurable via 'translate_var'.
///
/// Usage:
/// String a = t.someKey.anotherKey;
/// String b = t['someKey.anotherKey']; // Only for edge cases!
Translations get t => LocaleSettings.instance.currentTranslations;

/// Method B: Advanced
///
/// All widgets using this method will trigger a rebuild when locale changes.
/// Use this if you have e.g. a settings page where the user can select the locale during runtime.
///
/// Step 1:
/// wrap your App with
/// TranslationProvider(
/// 	child: MyApp()
/// );
///
/// Step 2:
/// final t = Translations.of(context); // Get t variable.
/// String a = t.someKey.anotherKey; // Use t variable.
/// String b = t['someKey.anotherKey']; // Only for edge cases!
class TranslationProvider extends BaseTranslationProvider<AppLocale, Translations> {
	TranslationProvider({required super.child}) : super(settings: LocaleSettings.instance);

	static InheritedLocaleData<AppLocale, Translations> of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context);
}

/// Method B shorthand via [BuildContext] extension method.
/// Configurable via 'translate_var'.
///
/// Usage (e.g. in a widget's build method):
/// context.t.someKey.anotherKey
extension BuildContextTranslationsExtension on BuildContext {
	Translations get t => TranslationProvider.of(this).translations;
}

/// Manages all translation instances and the current locale
class LocaleSettings extends BaseFlutterLocaleSettings<AppLocale, Translations> {
	LocaleSettings._() : super(utils: AppLocaleUtils.instance);

	static final instance = LocaleSettings._();

	// static aliases (checkout base methods for documentation)
	static AppLocale get currentLocale => instance.currentLocale;
	static Stream<AppLocale> getLocaleStream() => instance.getLocaleStream();
	static AppLocale setLocale(AppLocale locale, {bool? listenToDeviceLocale = false}) => instance.setLocale(locale, listenToDeviceLocale: listenToDeviceLocale);
	static AppLocale setLocaleRaw(String rawLocale, {bool? listenToDeviceLocale = false}) => instance.setLocaleRaw(rawLocale, listenToDeviceLocale: listenToDeviceLocale);
	static AppLocale useDeviceLocale() => instance.useDeviceLocale();
	@Deprecated('Use [AppLocaleUtils.supportedLocales]') static List<Locale> get supportedLocales => instance.supportedLocales;
	@Deprecated('Use [AppLocaleUtils.supportedLocalesRaw]') static List<String> get supportedLocalesRaw => instance.supportedLocalesRaw;
	static void setPluralResolver({String? language, AppLocale? locale, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver}) => instance.setPluralResolver(
		language: language,
		locale: locale,
		cardinalResolver: cardinalResolver,
		ordinalResolver: ordinalResolver,
	);
}

/// Provides utility functions without any side effects.
class AppLocaleUtils extends BaseAppLocaleUtils<AppLocale, Translations> {
	AppLocaleUtils._() : super(baseLocale: _baseLocale, locales: AppLocale.values);

	static final instance = AppLocaleUtils._();

	// static aliases (checkout base methods for documentation)
	static AppLocale parse(String rawLocale) => instance.parse(rawLocale);
	static AppLocale parseLocaleParts({required String languageCode, String? scriptCode, String? countryCode}) => instance.parseLocaleParts(languageCode: languageCode, scriptCode: scriptCode, countryCode: countryCode);
	static AppLocale findDeviceLocale() => instance.findDeviceLocale();
	static List<Locale> get supportedLocales => instance.supportedLocales;
	static List<String> get supportedLocalesRaw => instance.supportedLocalesRaw;
}

// translations

// Path: <root>
class Translations implements BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	// Translations
	late final _StringsLoginEn login = _StringsLoginEn._(_root);
	late final _StringsHomeEn home = _StringsHomeEn._(_root);
	late final _StringsMapEn map = _StringsMapEn._(_root);
	late final _StringsExploreEn explore = _StringsExploreEn._(_root);
	late final _StringsDashboardEn dashboard = _StringsDashboardEn._(_root);
	late final _StringsEmergencyEn emergency = _StringsEmergencyEn._(_root);
	late final _StringsProfileEn profile = _StringsProfileEn._(_root);
	late final _StringsCommonEn common = _StringsCommonEn._(_root);
	late final _StringsDestinationEn destination = _StringsDestinationEn._(_root);
	late final _StringsItineraryEn itinerary = _StringsItineraryEn._(_root);
	late final _StringsStayFoodEn stay_food = _StringsStayFoodEn._(_root);
	late final _StringsMarketplaceEn marketplace = _StringsMarketplaceEn._(_root);
	late final _StringsChatEn chat = _StringsChatEn._(_root);
	late final _StringsBookmarksEn bookmarks = _StringsBookmarksEn._(_root);
	late final _StringsDialogsEn dialogs = _StringsDialogsEn._(_root);
	late final _StringsWeatherEn weather = _StringsWeatherEn._(_root);
	late final _StringsErrorsEn errors = _StringsErrorsEn._(_root);
	late final _StringsActionsEn actions = _StringsActionsEn._(_root);
	late final _StringsAiPlannerEn ai_planner = _StringsAiPlannerEn._(_root);
	late final _StringsVendorEn vendor = _StringsVendorEn._(_root);
	late final _StringsOnboardingEn onboarding = _StringsOnboardingEn._(_root);
	late final _StringsGuidesEn guides = _StringsGuidesEn._(_root);
	late final _StringsCategoryGridEn category_grid = _StringsCategoryGridEn._(_root);
	late final _StringsInterestsListEn interests_list = _StringsInterestsListEn._(_root);
	late final _StringsSignupEn signup = _StringsSignupEn._(_root);
	late final _StringsLanguagePickerEn language_picker = _StringsLanguagePickerEn._(_root);
	late final _StringsArvrEn arvr = _StringsArvrEn._(_root);
	late final _StringsPriceEn price = _StringsPriceEn._(_root);
	late final _StringsTripConnectionsEn trip_connections = _StringsTripConnectionsEn._(_root);
}

// Path: login
class _StringsLoginEn {
	_StringsLoginEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'Login';
	String get mobile => 'Enter Mobile Number';
	String get email => 'E-mail address';
	String get password => 'Password';
	String get forgot_password => 'Forget Password ?';
	String get login_button => 'Login';
	String get signup_prompt => 'Don\'t have an account?';
	String get signup_cta => 'Sign up';
	String get role_prompt => 'Select Your role to continue';
	String get tourist => 'Tourist';
	String get vendor => 'Vendor';
	String get welcome_header => 'Welcome...';
	String get dept_header => 'Jharkhand Tourism Department';
	String get language => 'Language';
	String get enter_credentials => 'Please enter your email and password';
	String get login_error => 'An error occurred during login';
	String get invalid_credentials => 'Invalid email or password';
	String get too_many_attempts => 'Too many login attempts. Please try again later';
}

// Path: home
class _StringsHomeEn {
	_StringsHomeEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get welcome => 'Welcome to SahaYatri';
	String get greeting => 'Sahayatri';
	String get guest => 'Guest';
	String get explore_title => 'Explore Jharkhand';
	String get explore_subtitle => 'AI-powered digital tourism';
	String get explore_cta => 'Explore Now';
	String get current_temp => 'Current temp';
	String get aqi => 'AQI';
	String get destinations => 'Destinations';
	String get see_all => 'See all';
	String get category_nature => 'Nature';
	String get category_cultural => 'Cultural';
	String get category_adventure => 'Adventure';
	String get category_food => 'Food';
	String get category_spiritual => 'Spiritual';
	String get category_culture => 'Culture';
	String get arvr_title => 'AR/VR Experience\nStep into virtual Jharkhand';
	String get arvr_cta => '360° VIEW';
	String get upcoming_events => 'Upcoming Events';
	String get sos => 'SOS';
	String get recommended_for_you => 'Recommended for You';
	String get gallery => 'Gallery';
	String get connect_with_jharkhand => 'Connect with Jharkhand';
	String get explore_arrow => 'Explore →';
	String get weather => 'Weather';
	String get air_quality => 'Air Quality';
	String get no_destinations => 'No destinations available';
	String get social_instagram => 'Instagram';
	String get social_twitter => 'Twitter';
	String get social_youtube => 'YouTube';
	String good_morning({required Object name}) => 'Good morning, ${name}! ☀️';
	String good_afternoon({required Object name}) => 'Good afternoon, ${name}! 🌤️';
	String good_evening({required Object name}) => 'Good evening, ${name}! 🌙';
	String get event_sarhul => 'Sarhul Festival';
	String get event_sarhul_desc => 'The most popular tribal festival celebrating nature and the Sal tree.';
	String get event_karma => 'Karma Puja';
	String get event_karma_desc => 'A festival of nature and harvest, celebrating the Karma tree.';
}

// Path: map
class _StringsMapEn {
	_StringsMapEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'SahaYatri Map';
	String get search_hint => 'Search places...';
	String get error_location_denied => 'Could not access location';
	String get tooltip_current_location => 'Go to Current Location';
	String get all_destinations => 'All Destinations';
	String get load_failed => 'Failed to load destinations: {error}';
}

// Path: explore
class _StringsExploreEn {
	_StringsExploreEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get appbar_title => 'Explore Jharkhand';
	String get search_hint => 'Search destinations';
	String get popular => 'Popular Destinations';
	String get quick_links => 'Quick Links';
	String get quick_map => 'Map';
	String get quick_hotels => 'Hotels';
	String get quick_transport => 'Transport';
	String get quick_events => 'Events';
	String get quick_services => 'Services';
	String get quick_saved => 'Saved';
	String get categories => 'Categories';
	String get category_all => 'All';
	String get category_temples => 'Temples';
	String get category_waterfalls => 'Waterfalls';
	String get category_hills => 'Hills';
	String get category_wildlife => 'Wildlife';
	String get category_museums => 'Museums';
	String get no_results => 'No destinations found';
	String get try_different => 'Try a different search';
	String get recommended => 'Recommended';
	String get card_betla_sub => 'National Park known for tigers and diverse wildlife';
	String get card_rajrappa_sub => 'Ancient Shakti Peeth on the banks of Damodar River';
}

// Path: dashboard
class _StringsDashboardEn {
	_StringsDashboardEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'Dashboard';
	String get welcome_back => 'Welcome back';
	String get profile_completion => 'Profile Completion';
	String get complete_profile => 'Complete your profile to get better recommendations';
	String get edit_profile => 'Edit Profile';
	String get stats => 'Statistics';
	String get total_listings => 'Total Listings';
	String get total_sales => 'Total Sales';
	String get active_listings => 'Active Listings';
	String get pending_orders => 'Pending Orders';
	String get average_rating => 'Average Rating';
	String get active_bookings => 'Active Bookings';
	String get monthly_revenue => 'Monthly Revenue';
	String get revenue_this_month => 'Revenue this month';
	String get last_updated => 'Last updated';
	String get performance => 'Performance';
	String get view_analytics => 'View Analytics';
	String get order_completion_rate => 'Order Completion Rate';
	String get week_1 => 'Week 1';
	String get week_2 => 'Week 2';
	String get week_3 => 'Week 3';
	String get week_4 => 'Week 4';
	String get quick_actions => 'Quick Actions';
	String get add_listing => 'Add Listing';
	String get manage_bookings => 'Manage Bookings';
	String get promote_business => 'Promote Business';
	String get view_reviews => 'View Reviews';
	String get recent_activity => 'Recent Activity';
	String get recent_bookings => 'Recent Bookings';
	String get recent_reviews => 'Recent Reviews';
	String get no_recent_activity => 'No recent activity';
	String get notifications => 'Notifications';
	String get view_all => 'View All';
	String get mark_all_read => 'Mark All as Read';
	String get no_notifications => 'No new notifications';
}

// Path: emergency
class _StringsEmergencyEn {
	_StringsEmergencyEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'Emergency Services';
	String get subtitle => 'Get help quickly in case of emergency';
	String get header => 'Emergency Services';
	String get subheader => 'Get help quickly in case of emergency';
	String get call_services => 'Call Emergency Services';
	String get notify_contacts => 'Notify Emergency Contacts';
	String get contacts_header => 'Emergency Contacts';
	String get police => 'Police';
	String get medical => 'Medical';
	String get fire_department => 'Fire Department';
	String get ambulance_services => 'Ambulance Services';
	String get disaster_management => 'Disaster Management';
	String get ambulance => 'Ambulance';
	String get fire => 'Fire Brigade';
	String get hospital => 'Hospital';
	String get tourist_police => 'Tourist Police';
	String get helpline => 'Helpline';
	String get women_helpline => 'Women Helpline';
	String get child_helpline => 'Child Helpline';
	String get disaster => 'Disaster Management';
	String get emergency_contacts => 'Emergency Contacts';
	String get tourist_helpline => 'Tourist Helpline';
	String get personal_contacts => 'Personal Contacts';
	String get call_now => 'Call Now';
	String get important_note => 'Important Note';
	String get emergency_note => 'In case of emergency, dial 112 for immediate assistance';
	String get contact_picker_soon => 'Contact picker coming soon!';
}

// Path: profile
class _StringsProfileEn {
	_StringsProfileEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'Profile';
	String get edit_profile => 'Edit Profile';
	String get personal_info => 'Personal Information';
	String get full_name => 'Full Name';
	String get email => 'Email';
	String get phone => 'Phone';
	String get date_of_birth => 'Date of Birth';
	String get gender => 'Gender';
	String get nationality => 'Nationality';
	String get address => 'Address';
	String get account => 'Account';
	String get country => 'Country';
	String get joined => 'Joined';
	String get preferences => 'Preferences';
	String get language => 'Language';
	String get currency => 'Currency';
	String get notifications => 'Notifications';
	String get email_notifications => 'Email Notifications';
	String get push_notifications => 'Push Notifications';
	String get security => 'Security';
	String get change_password => 'Change Password';
	String get two_factor_auth => 'Two-Factor Authentication';
	String get privacy_settings => 'Privacy Settings';
	String get account_settings => 'Account Settings';
	String get logout => 'Logout';
	String get sign_out => 'Sign Out';
	String get delete_account => 'Delete Account';
	String get save_changes => 'Save Changes';
	String get cancel => 'Cancel';
	String get empty => 'No data available';
	String get settings_edit_profile => 'Edit Profile';
	String get settings_change_password => 'Change Password';
	String get settings_notifications => 'Notifications';
	String get settings_about => 'About';
	String get male => 'Male';
	String get female => 'Female';
	String get other => 'Other';
	String get prefer_not_to_say => 'Prefer not to say';
}

// Path: common
class _StringsCommonEn {
	_StringsCommonEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get ok => 'OK';
	String get cancel => 'Cancel';
	String get yes => 'Yes';
	String get no => 'No';
	String get save => 'Save';
	String get delete => 'Delete';
	String get edit => 'Edit';
	String get add => 'Add';
	String get search => 'Search';
	String get filter => 'Filter';
	String get sort => 'Sort';
	String get refresh => 'Refresh';
	String get loading => 'Loading...';
	String get error => 'Error';
	String get success => 'Success';
	String get warning => 'Warning';
	String get info => 'Information';
	String get close => 'Close';
	String get back => 'Back';
	String get next => 'Next';
	String get previous => 'Previous';
	String get submit => 'Submit';
	String get retry => 'Retry';
	String get skip => 'Skip';
	String get continue_action => 'Continue';
	String get finish => 'Finish';
	String get home => 'Home';
	String get settings => 'Settings';
	String get profile => 'Profile';
	String get help => 'Help';
	String get about => 'About';
	String get feedback => 'Feedback';
	String get rate_us => 'Rate Us';
	String get share => 'Share';
	String get logout => 'Logout';
	String get login => 'Login';
	String get register => 'Register';
	String get welcome => 'Welcome';
	String get goodbye => 'Goodbye';
	String get thank_you => 'Thank you';
	String get please_wait => 'Please wait...';
	String get no_internet => 'No internet connection';
	String get server_error => 'Server error. Please try again.';
	String get something_went_wrong => 'Something went wrong';
	String get try_again => 'Please try again';
	late final _StringsCommonBottomNavEn bottom_nav = _StringsCommonBottomNavEn._(_root);
}

// Path: destination
class _StringsDestinationEn {
	_StringsDestinationEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get about => 'About';
	String get opening_hours => 'Opening Hours';
	String get open_24_7 => 'Open 24/7';
	String get entry_fee => 'Entry Fee';
	String get free_entry => 'Free Entry';
	String get adult => 'Adult';
	String get child => 'Child';
	String get foreigner => 'Foreigner';
	String get id_required => 'ID Required';
	String get id_proof_required => 'ID Proof Required';
	String get id_proof_note => 'Please carry a valid government ID for entry';
	String get location_details => 'Location Details';
	String get address => 'Address';
	String get coordinates => 'Coordinates';
	String get map => 'Map';
	String get get_directions => 'Get Directions';
	String get add_to_trip => 'Add to Trip';
	String get reviews => 'Reviews';
	String get write_review => 'Write a Review';
	String get your_rating => 'Your Rating';
	String get review_placeholder => 'Share your experience...';
	String get submit_review => 'Submit Review';
	String get update_review => 'Update Review';
	String get no_reviews => 'No reviews yet';
	String get be_first_review => 'Be the first to review!';
	String get helpful => 'Helpful';
	String get report => 'Report';
	String get edit_review => 'Edit your review above';
	String get select_rating => 'Please select a rating';
	String get review_submitted => 'Review submitted!';
	String get review_updated => 'Review updated!';
	String get open_in_maps => 'Open in Maps';
	String get you => 'You';
}

// Path: itinerary
class _StringsItineraryEn {
	_StringsItineraryEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'Your Itinerary Plan';
	String get add_activity => 'Add Activity';
	String get edit_activity => 'Edit Activity';
	String get delete_activity => 'Delete Activity';
	String get day => 'Day';
	String get morning => 'Morning';
	String get afternoon => 'Afternoon';
	String get evening => 'Evening';
	String get night => 'Night';
	String get duration => 'Duration';
	String get notes => 'Notes';
	String get save_itinerary => 'Save Itinerary';
	String get share_itinerary => 'Share Itinerary';
	String get download_pdf => 'Download PDF';
	String get add_to_calendar => 'Add to Calendar';
	String get opening_calendar => 'Opening Google Calendar...';
	String get feature_coming_soon => 'Feature coming soon';
	String get select_dates_first => 'Please select your travel dates first.';
	String get trip_added_success => 'Trip added to Google Calendar successfully!';
	String get calendar_opened_success => 'Google Calendar opened successfully!';
	String get add_manually_title => 'Add to Google Calendar Manually';
	String get add_manually_step1 => '1. Open Google Calendar app or go to calendar.google.com';
	String get add_manually_step2 => '2. Click on "+" to create new event';
	String get add_manually_step3 => '3. Use these details:';
	String get event_title => 'Title: Sahayatri Trip - Jharkhand Adventure';
	String get event_location => 'Location: Jharkhand, India';
	String get event_copied => 'Event details copied to clipboard!';
	String get pdf_saved => 'PDF saved and ready to share!';
	String get pdf_error => 'Could not create PDF. Please try again.';
	String get bookmarked_success => 'Itinerary bookmarked successfully!';
	String get add_coming_soon => 'Add feature coming soon';
	String get edit_coming_soon => 'Edit feature coming soon';
	String get adding_to_calendar => 'Adding activities to Google Calendar...';
	String get all_added_success => 'All itinerary activities added to Google Calendar successfully!';
	String get some_failed => '{count} activities could not be added. Please check Google Calendar.';
	String get opening_browser => 'Opening Google Calendar in browser...';
	String get calendar_error => 'Could not open Google Calendar. Please add events manually.';
	String get add_manually_warning => 'Please add the itinerary to Google Calendar manually.';
	String get jharkhand_adventure => 'Jharkhand Adventure';
	String get sahayatri_travel_plan => 'Sahayatri Travel Plan';
	String get save_as_pdf => 'Save as PDF';
}

// Path: stay_food
class _StringsStayFoodEn {
	_StringsStayFoodEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'Stay & Food';
	String get hotels => 'Hotels';
	String get restaurants => 'Restaurants';
	String get homestays => 'Homestays';
	String get resorts => 'Resorts';
	String get no_items => 'No items found';
	String get book_now => 'Book Now';
	String get view_details => 'View Details';
	String get price_per_night => 'per night';
	String get opening_booking => 'Opening booking page...';
}

// Path: marketplace
class _StringsMarketplaceEn {
	_StringsMarketplaceEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'Jharkhand Tourism Marketplace';
	String get handicrafts => 'Handicrafts';
	String get souvenirs => 'Souvenirs';
	String get local_products => 'Local Products';
	String get add_to_cart => 'Add to Cart';
	String get cart_coming_soon => 'Cart feature coming soon!';
	String get buy_now => 'Buy Now';
	String get price => 'Price';
	String get featured_items => 'Featured items';
	String get popular_handicrafts => 'Popular Handicrafts';
	String get view_cart => 'View Cart';
	String get search_placeholder => 'Search for handicrafts, events, stay....';
	String get events => 'Events';
	String get homestays => 'Homestays';
	String get casting => 'Casting';
	String get add => 'ADD';
	String get added_to_cart => '{name} added to cart!';
}

// Path: chat
class _StringsChatEn {
	_StringsChatEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'AI Assistant';
	String get type_message => 'Type your message...';
	String get send => 'Send';
	String get view_fullscreen => 'View Full Screen & Save';
	String get clear_chat => 'Clear Chat';
	String get ai_thinking => 'AI is thinking...';
	String get chatbot_title => 'Sahayatri ChatBot';
	String get generated_itinerary => 'Generated Itinerary';
	String get ask_placeholder => 'Ask about Jharkhand tourism...';
}

// Path: bookmarks
class _StringsBookmarksEn {
	_StringsBookmarksEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'Bookmarked Itineraries';
	String get remove_bookmark => 'Remove bookmark?';
	String get remove_confirm => 'This itinerary will be removed from bookmarks.';
	String get remove => 'Remove';
	String get bookmark_removed => 'Bookmark removed';
	String get empty_title => 'No bookmarked itineraries yet';
	String get empty_subtitle => 'Save an itinerary from the planner or chat to see it here.';
}

// Path: dialogs
class _StringsDialogsEn {
	_StringsDialogsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get exit_app => 'Exit App?';
	String get exit_confirm => 'Do you want to exit the app?';
	String get select_language => 'Select Language';
	String get confirm => 'Confirm';
	String get are_you_sure => 'Are you sure?';
}

// Path: weather
class _StringsWeatherEn {
	_StringsWeatherEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get current_temp => 'Current Temperature';
	String get feels_like => 'Feels like';
	String get humidity => 'Humidity';
	String get wind_speed => 'Wind Speed';
	String get weather_unavailable => 'Weather data unavailable';
}

// Path: errors
class _StringsErrorsEn {
	_StringsErrorsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get load_failed => 'Failed to load';
	String get network_error => 'Network error';
	String get try_again => 'Please try again';
	String get could_not_launch => 'Could not launch';
	String get error_launching => 'Error launching link';
	String get weather_unavailable => 'Weather data unavailable: {error}';
	String get could_not_launch_url => 'Could not launch {url}';
	String get error_launching_link => 'Error launching link: {error}';
	String get generic_error => 'Error: {error}';
}

// Path: actions
class _StringsActionsEn {
	_StringsActionsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get view => 'View';
	String get view_all => 'View All';
	String get see_all => 'See All';
	String get retry => 'Retry';
	String get refresh => 'Refresh';
	String get share => 'Share';
	String get save => 'Save';
	String get cancel => 'Cancel';
	String get confirm => 'Confirm';
	String get done => 'Done';
	String get apply => 'Apply';
	String get clear => 'Clear';
	String get register => 'Register';
	String get continue_btn => 'Continue';
	String get next => 'Next';
	String get previous => 'Previous';
	String get get_started => 'Get Started';
	String get close => 'Close';
	String get copy_details => 'Copy Details';
}

// Path: ai_planner
class _StringsAiPlannerEn {
	_StringsAiPlannerEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'AI Itinerary Planner';
	String get describe_trip => 'Describe your ideal trip';
	String get trip_placeholder => 'E.g., I want to explore waterfalls and temples in 3 days...';
	String get generate => 'Generate Itinerary';
	String get generating => 'Generating your perfect itinerary...';
	String get regenerate => 'Regenerate';
	String get save_plan => 'Save Plan';
	String get step_of => 'Step {current} of {total}';
	String get select_dates => 'Select your travel dates';
	String get choose_interests => 'Choose your interests';
	String get set_budget => 'Set your budget & review';
	String get select_travel_dates => 'Select Your Travel Dates';
	String get choose_when => 'Choose when you want to travel';
	String get start_date => 'Start Date';
	String get end_date => 'End Date';
	String get select_start_date => 'Select start date';
	String get select_end_date => 'Select end date';
	String get select_interests => 'Select Your Interests';
	String get select_multiple => 'Choose what you enjoy doing (select multiple)';
	String get set_your_budget => 'Set Your Budget';
	String get enter_budget => 'Enter your approximate budget for the trip';
	String get budget_inr => 'Budget (INR)';
	String get enter_your_budget => 'Enter your budget';
	String get trip_summary => 'Trip Summary';
	String get dates => 'Dates';
	String get interests => 'Interests';
	String get budget => 'Budget';
	String get add_to_calendar => 'Add to Calendar';
	String get calendar_success => 'Trip added to Google Calendar successfully!';
	String get calendar_opened => 'Google Calendar opened successfully!';
	String get select_both_dates => 'Please select both start and end dates.';
	String get select_one_interest => 'Please select at least one interest.';
	String get add_manually => 'Add to Google Calendar Manually';
	String get add_manually_desc => 'Please add the event manually';
	String get open_calendar => 'Open Google Calendar app or go to calendar.google.com';
	String get click_create => 'Click on "+" to create new event';
	String get use_details => 'Use these details';
	String get event_copied => 'Event details copied to clipboard!';
}

// Path: vendor
class _StringsVendorEn {
	_StringsVendorEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get registration => 'Vendor Registration';
	String get business_name => 'Business Name';
	String get business_category => 'Business Category';
	String get select_category => 'Select your business category';
	String get business_address => 'Business Address';
	String get business_phone => 'Business Phone';
	String get business_email => 'Business Email';
	String get submit_registration => 'Submit Registration';
	String get name => 'Name';
	String get phone => 'Phone';
	String get email => 'Email';
	String get category => 'Category';
	String get enter_name => 'Enter your full name';
	String get enter_phone => 'Enter your phone number';
	String get enter_email => 'Enter your email address';
	String get category_artisan => 'Artisan';
	String get category_homestay => 'Homestay';
	String get category_food => 'Food Provider';
	String get category_guide => 'Cultural Guide';
	String get business => 'Business';
	String get business_type => 'Business type';
	String get select_business_type => 'Select your business type';
	String get bank => 'Bank';
	String get account_holder_name => 'Account Holder Name';
	String get account_number => 'Account Number';
	String get ifsc_code => 'IFSC Code';
	String get upi_id => 'UPI ID';
	String get select_role => 'Select Your Role';
	String get choose_role => 'Choose a role to continue';
	String get understand_role => 'Let\'s start by understanding what you do.';
	String get what_role => 'What role best describes you?';
}

// Path: onboarding
class _StringsOnboardingEn {
	_StringsOnboardingEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get welcome_title => 'Welcome to SahaYatri';
	String get welcome_subtitle => 'Your AI-powered travel companion for Jharkhand';
	String get explore_title => 'Explore Jharkhand';
	String get explore_subtitle => 'Discover hidden gems and popular destinations';
	String get guide_title => 'Find Local Guides';
	String get guide_subtitle => 'Connect with verified local guides';
	String get plan_title => 'Plan Your Trip';
	String get plan_subtitle => 'Create personalized itineraries with AI';
	String get get_started => 'Get Started';
	String get select_interests => 'Select Your Interests';
	String get interests_subtitle => 'Help us personalize your experience';
	String get your_interests => 'Your Interests';
	String get what_do_you_love => 'What do you love?';
	String get select_few_interests => 'Select a few interests to help us personalize your experience.';
	String get interest_nature => 'Nature';
	String get interest_culture => 'Culture';
	String get interest_adventure => 'Adventure';
	String get interest_spiritual => 'Spiritual';
	String get interest_wildlife => 'Wildlife';
	String get interest_food => 'Food';
	String get interest_history => 'History';
	String get interest_trekking => 'Trekking';
	String get find_guides => 'Find Expert Guides';
	String get connect_guides => 'Connect with verified local guides for a personalized experience.';
	String get stay_safe => 'Stay Safe';
	String get safety_features => 'Integrated SOS and safety features for a worry-free journey.';
	String get discover_culture => 'Discover Culture';
	String get immerse_heritage => 'Immerse yourself in the rich tribal heritage and festivals.';
}

// Path: guides
class _StringsGuidesEn {
	_StringsGuidesEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'Find Guides';
	String get find_guide => 'Find a Guide';
	String get search_hint => 'Search guides...';
	String get no_guides => 'No guides available';
	String get no_guides_match => 'No guides match your filters';
	String get book_now => 'Book Now';
	String get per_day => 'per day';
	String get per_hour => '/hr';
	String get languages => 'Languages';
	String get experience => 'Experience';
	String get years => 'years';
	String get years_exp => 'yrs exp';
	String get specializations => 'Specializations';
	String get verified => 'Verified Guide';
	String get rating => 'Rating';
	String get reviews => 'reviews';
	String get contact => 'Contact';
	String get contact_guide => 'Contact Guide';
	String get view_profile => 'View Profile';
	String get filter_guides => 'Filter Guides';
	String get min_rating => 'Minimum Rating';
	String get max_price => 'Maximum Price per Hour';
	String get apply_filters => 'Apply Filters';
	String get about => 'About';
	String get certifications => 'Certifications';
	String get book_a_guide => 'Book a Guide';
	String get select_date => 'Select Date';
	String get select_time => 'Select Time';
	String get no_date_selected => 'No date selected';
	String get no_time_selected => 'No time selected';
	String get duration_hours => 'Duration (hours)';
	String get total_price => 'Total Price';
	String get confirm_booking => 'Confirm Booking';
	String get booking_confirmed => 'Booking Confirmed!';
	String get booking_success => 'Your booking with {name} has been confirmed!';
	String get confirmation_sent => 'You will receive a confirmation on your registered email and phone number.';
}

// Path: category_grid
class _StringsCategoryGridEn {
	_StringsCategoryGridEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get all_destinations => 'All Destinations';
	String get food_cuisine => 'Food & Cuisine';
	String get stays_hotels => 'Stays & Hotels';
	String get no_destinations => 'No destinations found';
	String get search_destinations => 'Search destinations...';
	String get destinations_found => '{count} destination(s) found';
	String get no_results_for => 'No results for "{query}"';
	String get try_different => 'Try a different search term';
	String get error_prefix => 'Error:';
}

// Path: interests_list
class _StringsInterestsListEn {
	_StringsInterestsListEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get adventure => 'Adventure';
	String get cultural => 'Cultural';
	String get nature_wildlife => 'Nature & Wildlife';
	String get historical => 'Historical';
	String get food_cuisine => 'Food & Cuisine';
	String get beach_relaxation => 'Beach & Relaxation';
	String get mountain_trekking => 'Mountain Trekking';
	String get spiritual => 'Spiritual';
	String get shopping => 'Shopping';
	String get nightlife => 'Nightlife';
	String get photography => 'Photography';
	String get architecture => 'Architecture';
}

// Path: signup
class _StringsSignupEn {
	_StringsSignupEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'Create Account';
	String get subtitle => 'Please fill in the details to sign up';
	String get i_am_a => 'I am a';
	String get confirm_password => 'Confirm Password';
	String get already_have_account => 'Already have an account? ';
	String get signup_error => 'An error occurred during signup';
}

// Path: language_picker
class _StringsLanguagePickerEn {
	_StringsLanguagePickerEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get change_language => 'Change Language';
	String get jharkhand_languages => '— Jharkhand Languages —';
	String get other_languages => '— Other Languages —';
}

// Path: arvr
class _StringsArvrEn {
	_StringsArvrEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get panoview => 'Panoview';
	String get ar_view => 'AR View';
}

// Path: price
class _StringsPriceEn {
	_StringsPriceEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get per_hour => '₹{amount}/hr';
	String get currency => '₹{amount}';
	String get range_min => '₹0';
	String get range_max => '₹2000';
}

// Path: trip_connections
class _StringsTripConnectionsEn {
	_StringsTripConnectionsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'Trip Connections';
	String get active_trips => 'Active Trips';
	String get my_trips => 'My Trips';
	String get joined => 'Joined';
	String get create_trip => 'Create Trip';
	String get no_trips => 'No trips available';
	String get destination => 'Destination';
	String get select_destination => 'Select a destination';
	String get max_members => 'Maximum Members';
	String get people => 'people';
	String get start_datetime => 'Start Date & Time';
	String get end_datetime => 'End Date & Time';
	String get members => 'Members';
	String get full => 'FULL';
	String get slots_left => 'slots left';
	String get created_by => 'Created by';
	String get you => 'You';
	String get join => 'Join Trip';
	String get cancel => 'Cancel Trip';
	String get cancel_trip => 'Cancel Trip?';
	String get cancel_confirm => 'Are you sure you want to cancel this trip? All members will be notified.';
	String get joined_success => 'Successfully joined the trip!';
	String get cancelled_success => 'Trip cancelled successfully';
	String get created_success => 'Trip created successfully!';
	String get trip_cancelled => 'This trip has been cancelled';
	String get trip_expired => 'This trip has expired';
	String get already_joined => 'Already Joined';
	String get end_before_start => 'End time must be after start time';
}

// Path: common.bottom_nav
class _StringsCommonBottomNavEn {
	_StringsCommonBottomNavEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get home => 'Home';
	String get map => 'Map';
	String get explore => 'Explore';
	String get dashboard => 'Dashboard';
	String get emergency => 'Emergency';
	String get profile => 'Profile';
	String get listing => 'Listing';
	String get orders => 'Orders';
	String get marketplace => 'Marketplace';
	String get chat => 'Chat';
}

// Path: <root>
class _StringsHi extends Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsHi.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.hi,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super.build(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <hi>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	@override late final _StringsHi _root = this; // ignore: unused_field

	// Translations
	@override late final _StringsLoginHi login = _StringsLoginHi._(_root);
	@override late final _StringsHomeHi home = _StringsHomeHi._(_root);
	@override late final _StringsMapHi map = _StringsMapHi._(_root);
	@override late final _StringsExploreHi explore = _StringsExploreHi._(_root);
	@override late final _StringsDashboardHi dashboard = _StringsDashboardHi._(_root);
	@override late final _StringsEmergencyHi emergency = _StringsEmergencyHi._(_root);
	@override late final _StringsProfileHi profile = _StringsProfileHi._(_root);
	@override late final _StringsCommonHi common = _StringsCommonHi._(_root);
	@override late final _StringsDestinationHi destination = _StringsDestinationHi._(_root);
	@override late final _StringsItineraryHi itinerary = _StringsItineraryHi._(_root);
	@override late final _StringsStayFoodHi stay_food = _StringsStayFoodHi._(_root);
	@override late final _StringsMarketplaceHi marketplace = _StringsMarketplaceHi._(_root);
	@override late final _StringsChatHi chat = _StringsChatHi._(_root);
	@override late final _StringsBookmarksHi bookmarks = _StringsBookmarksHi._(_root);
	@override late final _StringsDialogsHi dialogs = _StringsDialogsHi._(_root);
	@override late final _StringsWeatherHi weather = _StringsWeatherHi._(_root);
	@override late final _StringsErrorsHi errors = _StringsErrorsHi._(_root);
	@override late final _StringsActionsHi actions = _StringsActionsHi._(_root);
	@override late final _StringsAiPlannerHi ai_planner = _StringsAiPlannerHi._(_root);
	@override late final _StringsVendorHi vendor = _StringsVendorHi._(_root);
	@override late final _StringsOnboardingHi onboarding = _StringsOnboardingHi._(_root);
	@override late final _StringsGuidesHi guides = _StringsGuidesHi._(_root);
	@override late final _StringsCategoryGridHi category_grid = _StringsCategoryGridHi._(_root);
	@override late final _StringsInterestsListHi interests_list = _StringsInterestsListHi._(_root);
	@override late final _StringsSignupHi signup = _StringsSignupHi._(_root);
	@override late final _StringsLanguagePickerHi language_picker = _StringsLanguagePickerHi._(_root);
	@override late final _StringsArvrHi arvr = _StringsArvrHi._(_root);
	@override late final _StringsPriceHi price = _StringsPriceHi._(_root);
	@override late final _StringsTripConnectionsHi trip_connections = _StringsTripConnectionsHi._(_root);
}

// Path: login
class _StringsLoginHi extends _StringsLoginEn {
	_StringsLoginHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'लॉगिन';
	@override String get mobile => 'मोबाइल नंबर दर्ज करें';
	@override String get email => 'ई-मेल पता';
	@override String get password => 'पासवर्ड';
	@override String get forgot_password => 'पासवर्ड भूल गए ?';
	@override String get login_button => 'लॉगिन';
	@override String get signup_prompt => 'क्या आपका खाता नहीं है?';
	@override String get signup_cta => 'साइन अप';
	@override String get role_prompt => 'जारी रखने के लिए अपनी भूमिका चुनें';
	@override String get tourist => 'पर्यटक';
	@override String get vendor => 'विक्रेता';
	@override String get welcome_header => 'स्वागत है...';
	@override String get dept_header => 'झारखंड पर्यटन विभाग';
	@override String get language => 'भाषा';
	@override String get enter_credentials => 'कृपया अपना ईमेल और पासवर्ड दर्ज करें';
	@override String get login_error => 'लॉगिन के दौरान एक त्रुटि हुई';
	@override String get invalid_credentials => 'अमान्य ईमेल या पासवर्ड';
	@override String get too_many_attempts => 'बहुत अधिक लॉगिन प्रयास हुए हैं। कृपया बाद में पुनः प्रयास करें';
}

// Path: home
class _StringsHomeHi extends _StringsHomeEn {
	_StringsHomeHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get welcome => 'सहयात्री में आपका स्वागत है';
	@override String get greeting => 'स्वागत है';
	@override String get guest => 'अतिथि';
	@override String get explore_title => 'झारखंड का अन्वेषण करें';
	@override String get explore_subtitle => 'एआई-संचालित डिजिटल पर्यटन';
	@override String get explore_cta => 'अभी अन्वेषण करें';
	@override String get current_temp => 'वर्तमान तापमान';
	@override String get aqi => 'वायु गुणवत्ता सूचकांक (AQI)';
	@override String get destinations => 'गंतव्य';
	@override String get see_all => 'सभी देखें';
	@override String get category_nature => 'प्रकृति';
	@override String get category_cultural => 'सांस्कृतिक';
	@override String get category_adventure => 'रोमांच';
	@override String get category_food => 'भोजन';
	@override String get category_spiritual => 'आध्यात्मिक';
	@override String get category_culture => 'संस्कृति';
	@override String get arvr_title => 'एआर/वीआर अनुभव\nवर्चुअल झारखंड में कदम रखें';
	@override String get arvr_cta => '360° दृश्य';
	@override String get upcoming_events => 'आगामी कार्यक्रम';
	@override String get sos => 'एसओएस';
	@override String get recommended_for_you => 'आपके लिए अनुशंसित';
	@override String get gallery => 'गैलरी';
	@override String get connect_with_jharkhand => 'झारखंड से जुड़ें';
	@override String get explore_arrow => 'अन्वेषण करें →';
	@override String get weather => 'मौसम';
	@override String get air_quality => 'वायु गुणवत्ता';
	@override String get no_destinations => 'कोई गंतव्य उपलब्ध नहीं';
	@override String get social_instagram => 'इंस्टाग्राम';
	@override String get social_twitter => 'ट्विटर';
	@override String get social_youtube => 'यूट्यूब';
	@override String good_morning({required Object name}) => 'सुप्रभात, ${name}! ☀️';
	@override String good_afternoon({required Object name}) => 'नमस्कार, ${name}! 🌤️';
	@override String good_evening({required Object name}) => 'शुभ संध्या, ${name}! 🌙';
	@override String get event_sarhul => 'सरहुल पर्व';
	@override String get event_sarhul_desc => 'प्रकृति और साल वृक्ष का जश्न मनाने वाला सबसे लोकप्रिय आदिवासी त्योहार।';
	@override String get event_karma => 'करमा पूजा';
	@override String get event_karma_desc => 'प्रकृति और फसल का त्योहार, करम वृक्ष का उत्सव।';
}

// Path: map
class _StringsMapHi extends _StringsMapEn {
	_StringsMapHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'सहयात्री मानचित्र';
	@override String get search_hint => 'स्थानों की खोज करें...';
	@override String get error_location_denied => 'स्थान तक पहुंचा नहीं जा सका';
	@override String get tooltip_current_location => 'वर्तमान स्थान पर जाएं';
	@override String get all_destinations => 'सभी गंतव्य';
	@override String get load_failed => 'गंतव्य लोड करने में विफल: {error}';
}

// Path: explore
class _StringsExploreHi extends _StringsExploreEn {
	_StringsExploreHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get appbar_title => 'झारखंड का अन्वेषण करें';
	@override String get search_hint => 'गंतव्यों की खोज करें';
	@override String get popular => 'लोकप्रिय गंतव्य';
	@override String get quick_links => 'त्वरित लिंक';
	@override String get quick_map => 'मानचित्र';
	@override String get quick_hotels => 'होटल';
	@override String get quick_transport => 'परिवहन';
	@override String get quick_events => 'कार्यक्रम';
	@override String get quick_services => 'सेवाएं';
	@override String get quick_saved => 'सहेजे गए';
	@override String get categories => 'श्रेणियां';
	@override String get category_all => 'सभी';
	@override String get category_temples => 'मंदिर';
	@override String get category_waterfalls => 'झरने';
	@override String get category_hills => 'पहाड़ी';
	@override String get category_wildlife => 'वन्यजीव';
	@override String get category_museums => 'संग्रहालय';
	@override String get no_results => 'कोई गंतव्य नहीं मिला';
	@override String get try_different => 'एक अलग खोज का प्रयास करें';
	@override String get recommended => 'अनुशंसित';
	@override String get card_betla_sub => 'बाघों और विविध वन्यजीव के लिए प्रसिद्ध राष्ट्रीय उद्यान';
	@override String get card_rajrappa_sub => 'दामोदर नदी के किनारे स्थित प्राचीन शक्ति पीठ';
}

// Path: dashboard
class _StringsDashboardHi extends _StringsDashboardEn {
	_StringsDashboardHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'डैशबोर्ड';
	@override String get welcome_back => 'स्वागत वापस';
	@override String get profile_completion => 'प्रोफाइल पूर्णता';
	@override String get complete_profile => 'बेहतर अनुशंसाओं के लिए अपना प्रोफाइल पूरा करें';
	@override String get edit_profile => 'प्रोफाइल संपादित करें';
	@override String get stats => 'आंकड़े';
	@override String get total_listings => 'कुल लिस्टिंग';
	@override String get total_sales => 'कुल बिक्री';
	@override String get active_listings => 'सक्रिय लिस्टिंग';
	@override String get pending_orders => 'लंबित ऑर्डर';
	@override String get average_rating => 'औसत रेटिंग';
	@override String get active_bookings => 'सक्रिय बुकिंग';
	@override String get monthly_revenue => 'मासिक राजस्व';
	@override String get revenue_this_month => 'इस महीने का राजस्व';
	@override String get last_updated => 'अंतिम अपडेट';
	@override String get performance => 'प्रदर्शन';
	@override String get view_analytics => 'एनालिटिक्स देखें';
	@override String get order_completion_rate => 'ऑर्डर पूर्ति दर';
	@override String get week_1 => 'सप्ताह 1';
	@override String get week_2 => 'सप्ताह 2';
	@override String get week_3 => 'सप्ताह 3';
	@override String get week_4 => 'सप्ताह 4';
	@override String get quick_actions => 'त्वरित क्रियाएं';
	@override String get add_listing => 'लिस्टिंग जोड़ें';
	@override String get manage_bookings => 'बुकिंग प्रबंधित करें';
	@override String get promote_business => 'व्यवसाय को बढ़ावा दें';
	@override String get view_reviews => 'समीक्षाएं देखें';
	@override String get recent_activity => 'हाल की गतिविधि';
	@override String get recent_bookings => 'हाल की बुकिंग';
	@override String get recent_reviews => 'हाल की समीक्षाएं';
	@override String get no_recent_activity => 'कोई हाल की गतिविधि नहीं';
	@override String get notifications => 'सूचनाएं';
	@override String get view_all => 'सभी देखें';
	@override String get mark_all_read => 'सभी को पढ़ा हुआ मार्क करें';
	@override String get no_notifications => 'कोई नई सूचना नहीं';
}

// Path: emergency
class _StringsEmergencyHi extends _StringsEmergencyEn {
	_StringsEmergencyHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'आपातकालीन सेवाएं';
	@override String get subtitle => 'आपात स्थिति के मामले में तेजी से मदद प्राप्त करें';
	@override String get header => 'आपातकालीन सेवाएं';
	@override String get subheader => 'आपात स्थिति के मामले में तेजी से मदद प्राप्त करें';
	@override String get call_services => 'आपातकालीन सेवाओं को कॉल करें';
	@override String get notify_contacts => 'आपातकालीन संपर्कों को सूचित करें';
	@override String get contacts_header => 'आपातकालीन संपर्क';
	@override String get police => 'पुलिस';
	@override String get medical => 'चिकित्सा';
	@override String get fire_department => 'अग्निशमन विभाग';
	@override String get ambulance_services => 'एम्बुलेंस सेवाएं';
	@override String get disaster_management => 'आपदा प्रबंधन';
	@override String get ambulance => 'एम्बुलेंस';
	@override String get fire => 'फायर ब्रिगेड';
	@override String get hospital => 'अस्पताल';
	@override String get tourist_police => 'पर्यटक पुलिस';
	@override String get helpline => 'हेल्पलाइन';
	@override String get women_helpline => 'महिला हेल्पलाइन';
	@override String get child_helpline => 'बाल हेल्पलाइन';
	@override String get disaster => 'आपदा प्रबंधन';
	@override String get emergency_contacts => 'आपातकालीन संपर्क';
	@override String get tourist_helpline => 'पर्यटक हेल्पलाइन';
	@override String get personal_contacts => 'व्यक्तिगत संपर्क';
	@override String get call_now => 'अभी कॉल करें';
	@override String get important_note => 'महत्वपूर्ण नोट';
	@override String get emergency_note => 'आपात स्थिति में, तत्काल सहायता के लिए 112 डायल करें';
	@override String get contact_picker_soon => 'संपर्क चयनकर्ता जल्द आ रहा है!';
}

// Path: profile
class _StringsProfileHi extends _StringsProfileEn {
	_StringsProfileHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रोफाइल';
	@override String get edit_profile => 'प्रोफाइल संपादित करें';
	@override String get personal_info => 'व्यक्तिगत जानकारी';
	@override String get full_name => 'पूरा नाम';
	@override String get email => 'ईमेल';
	@override String get phone => 'फोन';
	@override String get date_of_birth => 'जन्म तिथि';
	@override String get gender => 'लिंग';
	@override String get nationality => 'राष्ट्रीयता';
	@override String get address => 'पता';
	@override String get account => 'खाता';
	@override String get country => 'देश';
	@override String get joined => 'शामिल हुए';
	@override String get preferences => 'प्राथमिकताएं';
	@override String get language => 'भाषा';
	@override String get currency => 'मुद्रा';
	@override String get notifications => 'सूचनाएं';
	@override String get email_notifications => 'ईमेल सूचनाएं';
	@override String get push_notifications => 'पुश सूचनाएं';
	@override String get security => 'सुरक्षा';
	@override String get change_password => 'पासवर्ड बदलें';
	@override String get two_factor_auth => 'दो-कारक प्रमाणीकरण';
	@override String get privacy_settings => 'गोपनीयता सेटिंग्स';
	@override String get account_settings => 'खाता सेटिंग्स';
	@override String get logout => 'लॉगआउट';
	@override String get sign_out => 'साइन आउट';
	@override String get delete_account => 'खाता हटाएं';
	@override String get save_changes => 'परिवर्तन सहेजें';
	@override String get cancel => 'रद्द करें';
	@override String get empty => 'कोई डेटा उपलब्ध नहीं';
	@override String get settings_edit_profile => 'प्रोफाइल संपादित करें';
	@override String get settings_change_password => 'पासवर्ड बदलें';
	@override String get settings_notifications => 'सूचनाएं';
	@override String get settings_about => 'के बारे में';
	@override String get male => 'पुरुष';
	@override String get female => 'महिला';
	@override String get other => 'अन्य';
	@override String get prefer_not_to_say => 'नहीं बताना पसंद करें';
}

// Path: common
class _StringsCommonHi extends _StringsCommonEn {
	_StringsCommonHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get ok => 'ठीक है';
	@override String get cancel => 'रद्द करें';
	@override String get yes => 'हाँ';
	@override String get no => 'नहीं';
	@override String get save => 'सहेजें';
	@override String get delete => 'हटाएं';
	@override String get edit => 'संपादित करें';
	@override String get add => 'जोड़ें';
	@override String get search => 'खोजें';
	@override String get filter => 'फ़िल्टर करें';
	@override String get sort => 'छांटें';
	@override String get refresh => 'रिफ्रेश करें';
	@override String get loading => 'लोड हो रहा है...';
	@override String get error => 'त्रुटि';
	@override String get success => 'सफलता';
	@override String get warning => 'चेतावनी';
	@override String get info => 'जानकारी';
	@override String get close => 'बंद करें';
	@override String get back => 'पीछे';
	@override String get next => 'अगला';
	@override String get previous => 'पिछला';
	@override String get submit => 'जमा करें';
	@override String get retry => 'पुनः प्रयास करें';
	@override String get skip => 'छोड़ें';
	@override String get continue_action => 'जारी रखें';
	@override String get finish => 'समाप्त करें';
	@override String get home => 'होम';
	@override String get settings => 'सेटिंग्स';
	@override String get profile => 'प्रोफाइल';
	@override String get help => 'सहायता';
	@override String get about => 'के बारे में';
	@override String get feedback => 'फीडबैक';
	@override String get rate_us => 'हमें रेट करें';
	@override String get share => 'साझा करें';
	@override String get logout => 'लॉगआउट';
	@override String get login => 'लॉगिन';
	@override String get register => 'रजिस्टर करें';
	@override String get welcome => 'स्वागत है';
	@override String get goodbye => 'अलविदा';
	@override String get thank_you => 'धन्यवाद';
	@override String get please_wait => 'कृपया प्रतीक्षा करें...';
	@override String get no_internet => 'कोई इंटरनेट कनेक्शन नहीं';
	@override String get server_error => 'सर्वर त्रुटि। कृपया पुनः प्रयास करें।';
	@override String get something_went_wrong => 'कुछ गलत हो गया';
	@override String get try_again => 'कृपया पुनः प्रयास करें';
	@override late final _StringsCommonBottomNavHi bottom_nav = _StringsCommonBottomNavHi._(_root);
}

// Path: destination
class _StringsDestinationHi extends _StringsDestinationEn {
	_StringsDestinationHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get about => 'परिचय';
	@override String get opening_hours => 'खुलने का समय';
	@override String get open_24_7 => '24/7 खुला';
	@override String get entry_fee => 'प्रवेश शुल्क';
	@override String get free_entry => 'निःशुल्क प्रवेश';
	@override String get adult => 'वयस्क';
	@override String get child => 'बच्चा';
	@override String get foreigner => 'विदेशी';
	@override String get id_required => 'पहचान पत्र आवश्यक';
	@override String get id_proof_required => 'पहचान प्रमाण आवश्यक';
	@override String get id_proof_note => 'कृपया प्रवेश के लिए वैध सरकारी पहचान पत्र साथ रखें';
	@override String get location_details => 'स्थान विवरण';
	@override String get address => 'पता';
	@override String get coordinates => 'निर्देशांक';
	@override String get map => 'नक्शा';
	@override String get get_directions => 'दिशा-निर्देश प्राप्त करें';
	@override String get add_to_trip => 'यात्रा में जोड़ें';
	@override String get reviews => 'समीक्षाएं';
	@override String get write_review => 'समीक्षा लिखें';
	@override String get your_rating => 'आपकी रेटिंग';
	@override String get review_placeholder => 'अपना अनुभव साझा करें...';
	@override String get submit_review => 'समीक्षा जमा करें';
	@override String get update_review => 'समीक्षा अपडेट करें';
	@override String get no_reviews => 'अभी तक कोई समीक्षा नहीं';
	@override String get be_first_review => 'पहली समीक्षा लिखें!';
	@override String get helpful => 'सहायक';
	@override String get report => 'रिपोर्ट करें';
	@override String get edit_review => 'ऊपर अपनी समीक्षा संपादित करें';
	@override String get select_rating => 'कृपया रेटिंग चुनें';
	@override String get review_submitted => 'समीक्षा जमा हो गई!';
	@override String get review_updated => 'समीक्षा अपडेट हो गई!';
	@override String get open_in_maps => 'मैप में खोलें';
	@override String get you => 'आप';
}

// Path: itinerary
class _StringsItineraryHi extends _StringsItineraryEn {
	_StringsItineraryHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'आपकी यात्रा योजना';
	@override String get add_activity => 'गतिविधि जोड़ें';
	@override String get edit_activity => 'गतिविधि संपादित करें';
	@override String get delete_activity => 'गतिविधि हटाएं';
	@override String get day => 'दिन';
	@override String get morning => 'सुबह';
	@override String get afternoon => 'दोपहर';
	@override String get evening => 'शाम';
	@override String get night => 'रात';
	@override String get duration => 'अवधि';
	@override String get notes => 'नोट्स';
	@override String get save_itinerary => 'यात्रा योजना सहेजें';
	@override String get share_itinerary => 'यात्रा योजना साझा करें';
	@override String get download_pdf => 'PDF डाउनलोड करें';
	@override String get add_to_calendar => 'कैलेंडर में जोड़ें';
	@override String get opening_calendar => 'Google कैलेंडर खोल रहे हैं...';
	@override String get feature_coming_soon => 'सुविधा जल्द आ रही है';
	@override String get select_dates_first => 'कृपया पहले अपनी यात्रा तिथियां चुनें।';
	@override String get trip_added_success => 'यात्रा Google कैलेंडर में सफलतापूर्वक जोड़ी गई!';
	@override String get calendar_opened_success => 'Google कैलेंडर सफलतापूर्वक खोला गया!';
	@override String get add_manually_title => 'Google कैलेंडर में मैन्युअल रूप से जोड़ें';
	@override String get add_manually_step1 => '1. Google कैलेंडर ऐप खोलें या calendar.google.com पर जाएं';
	@override String get add_manually_step2 => '2. नया इवेंट बनाने के लिए "+" पर क्लिक करें';
	@override String get add_manually_step3 => '3. इन विवरणों का उपयोग करें:';
	@override String get event_title => 'शीर्षक: सहयात्री यात्रा - झारखंड रोमांच';
	@override String get event_location => 'स्थान: झारखंड, भारत';
	@override String get event_copied => 'इवेंट विवरण क्लिपबोर्ड पर कॉपी किया गया!';
	@override String get pdf_saved => 'PDF सहेजा गया और साझा करने के लिए तैयार!';
	@override String get pdf_error => 'PDF नहीं बना सका। कृपया पुनः प्रयास करें।';
	@override String get bookmarked_success => 'यात्रा योजना सफलतापूर्वक बुकमार्क की गई!';
	@override String get add_coming_soon => 'जोड़ने की सुविधा जल्द आ रही है';
	@override String get edit_coming_soon => 'संपादन सुविधा जल्द आ रही है';
	@override String get adding_to_calendar => 'Google कैलेंडर में गतिविधियां जोड़ रहे हैं...';
	@override String get all_added_success => 'सभी यात्रा गतिविधियां Google कैलेंडर में सफलतापूर्वक जोड़ी गईं!';
	@override String get some_failed => '{count} गतिविधियां नहीं जोड़ी जा सकीं। कृपया Google कैलेंडर जांचें।';
	@override String get opening_browser => 'ब्राउज़र में Google कैलेंडर खोल रहे हैं...';
	@override String get calendar_error => 'Google कैलेंडर नहीं खोल सका। कृपया मैन्युअल रूप से इवेंट जोड़ें।';
	@override String get add_manually_warning => 'कृपया यात्रा योजना को Google कैलेंडर में मैन्युअल रूप से जोड़ें।';
	@override String get jharkhand_adventure => 'झारखंड रोमांच';
	@override String get sahayatri_travel_plan => 'सहयात्री यात्रा योजना';
	@override String get save_as_pdf => 'PDF के रूप में सहेजें';
}

// Path: stay_food
class _StringsStayFoodHi extends _StringsStayFoodEn {
	_StringsStayFoodHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'रहना और खाना';
	@override String get hotels => 'होटल';
	@override String get restaurants => 'रेस्तरां';
	@override String get homestays => 'होमस्टे';
	@override String get resorts => 'रिसॉर्ट';
	@override String get no_items => 'कोई आइटम नहीं मिला';
	@override String get book_now => 'अभी बुक करें';
	@override String get view_details => 'विवरण देखें';
	@override String get price_per_night => 'प्रति रात';
	@override String get opening_booking => 'बुकिंग पेज खोल रहे हैं...';
}

// Path: marketplace
class _StringsMarketplaceHi extends _StringsMarketplaceEn {
	_StringsMarketplaceHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'झारखंड पर्यटन बाज़ार';
	@override String get handicrafts => 'हस्तशिल्प';
	@override String get souvenirs => 'स्मृति चिन्ह';
	@override String get local_products => 'स्थानीय उत्पाद';
	@override String get add_to_cart => 'कार्ट में जोड़ें';
	@override String get cart_coming_soon => 'कार्ट सुविधा जल्द आ रही है!';
	@override String get buy_now => 'अभी खरीदें';
	@override String get price => 'कीमत';
	@override String get featured_items => 'विशेष आइटम';
	@override String get popular_handicrafts => 'लोकप्रिय हस्तशिल्प';
	@override String get view_cart => 'कार्ट देखें';
	@override String get search_placeholder => 'हस्तशिल्प, कार्यक्रम, रहना खोजें....';
	@override String get events => 'कार्यक्रम';
	@override String get homestays => 'होमस्टे';
	@override String get casting => 'कास्टिंग';
	@override String get add => 'जोड़ें';
	@override String get added_to_cart => '{name} कार्ट में जोड़ा गया!';
}

// Path: chat
class _StringsChatHi extends _StringsChatEn {
	_StringsChatHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'AI सहायक';
	@override String get type_message => 'अपना संदेश लिखें...';
	@override String get send => 'भेजें';
	@override String get view_fullscreen => 'पूर्ण स्क्रीन देखें और सहेजें';
	@override String get clear_chat => 'चैट साफ़ करें';
	@override String get ai_thinking => 'AI सोच रहा है...';
	@override String get chatbot_title => 'सहयात्री चैटबॉट';
	@override String get generated_itinerary => 'बनाई गई यात्रा योजना';
	@override String get ask_placeholder => 'झारखंड पर्यटन के बारे में पूछें...';
}

// Path: bookmarks
class _StringsBookmarksHi extends _StringsBookmarksEn {
	_StringsBookmarksHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'बुकमार्क की गई यात्राएं';
	@override String get remove_bookmark => 'बुकमार्क हटाएं?';
	@override String get remove_confirm => 'यह यात्रा बुकमार्क से हटा दी जाएगी।';
	@override String get remove => 'हटाएं';
	@override String get bookmark_removed => 'बुकमार्क हटा दिया गया';
	@override String get empty_title => 'अभी तक कोई बुकमार्क की गई यात्रा नहीं';
	@override String get empty_subtitle => 'यहां देखने के लिए प्लानर या चैट से यात्रा सहेजें।';
}

// Path: dialogs
class _StringsDialogsHi extends _StringsDialogsEn {
	_StringsDialogsHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get exit_app => 'ऐप से बाहर निकलें?';
	@override String get exit_confirm => 'क्या आप ऐप से बाहर निकलना चाहते हैं?';
	@override String get select_language => 'भाषा चुनें';
	@override String get confirm => 'पुष्टि करें';
	@override String get are_you_sure => 'क्या आप सुनिश्चित हैं?';
}

// Path: weather
class _StringsWeatherHi extends _StringsWeatherEn {
	_StringsWeatherHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get current_temp => 'वर्तमान तापमान';
	@override String get feels_like => 'महसूस होता है';
	@override String get humidity => 'आर्द्रता';
	@override String get wind_speed => 'हवा की गति';
	@override String get weather_unavailable => 'मौसम डेटा उपलब्ध नहीं';
}

// Path: errors
class _StringsErrorsHi extends _StringsErrorsEn {
	_StringsErrorsHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get load_failed => 'लोड करने में विफल';
	@override String get network_error => 'नेटवर्क त्रुटि';
	@override String get try_again => 'कृपया पुनः प्रयास करें';
	@override String get could_not_launch => 'लॉन्च नहीं कर सका';
	@override String get error_launching => 'लिंक खोलने में त्रुटि';
	@override String get weather_unavailable => 'मौसम डेटा उपलब्ध नहीं: {error}';
	@override String get could_not_launch_url => '{url} लॉन्च नहीं कर सका';
	@override String get error_launching_link => 'लिंक खोलने में त्रुटि: {error}';
	@override String get generic_error => 'त्रुटि: {error}';
}

// Path: actions
class _StringsActionsHi extends _StringsActionsEn {
	_StringsActionsHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get view => 'देखें';
	@override String get view_all => 'सभी देखें';
	@override String get see_all => 'सभी देखें';
	@override String get retry => 'पुनः प्रयास करें';
	@override String get refresh => 'रिफ्रेश करें';
	@override String get share => 'साझा करें';
	@override String get save => 'सहेजें';
	@override String get cancel => 'रद्द करें';
	@override String get confirm => 'पुष्टि करें';
	@override String get done => 'हो गया';
	@override String get apply => 'लागू करें';
	@override String get clear => 'साफ़ करें';
	@override String get register => 'रजिस्टर करें';
	@override String get continue_btn => 'जारी रखें';
	@override String get next => 'अगला';
	@override String get previous => 'पिछला';
	@override String get get_started => 'शुरू करें';
	@override String get close => 'बंद करें';
	@override String get copy_details => 'विवरण कॉपी करें';
}

// Path: ai_planner
class _StringsAiPlannerHi extends _StringsAiPlannerEn {
	_StringsAiPlannerHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'AI यात्रा योजनाकार';
	@override String get describe_trip => 'अपनी आदर्श यात्रा का वर्णन करें';
	@override String get trip_placeholder => 'उदा., मैं 3 दिनों में झरने और मंदिरों का अन्वेषण करना चाहता हूं...';
	@override String get generate => 'यात्रा कार्यक्रम बनाएं';
	@override String get generating => 'आपकी सही यात्रा योजना बना रहे हैं...';
	@override String get regenerate => 'फिर से बनाएं';
	@override String get save_plan => 'योजना सहेजें';
	@override String get step_of => 'चरण {current} का {total}';
	@override String get select_dates => 'अपनी यात्रा तिथियां चुनें';
	@override String get choose_interests => 'अपनी रुचियां चुनें';
	@override String get set_budget => 'अपना बजट सेट करें और समीक्षा करें';
	@override String get select_travel_dates => 'अपनी यात्रा तिथियां चुनें';
	@override String get choose_when => 'चुनें कि आप कब यात्रा करना चाहते हैं';
	@override String get start_date => 'प्रारंभ तिथि';
	@override String get end_date => 'समाप्ति तिथि';
	@override String get select_start_date => 'प्रारंभ तिथि चुनें';
	@override String get select_end_date => 'समाप्ति तिथि चुनें';
	@override String get select_interests => 'अपनी रुचियां चुनें';
	@override String get select_multiple => 'चुनें कि आप क्या करना पसंद करते हैं (कई चुनें)';
	@override String get set_your_budget => 'अपना बजट सेट करें';
	@override String get enter_budget => 'यात्रा के लिए अपना अनुमानित बजट दर्ज करें';
	@override String get budget_inr => 'बजट (INR)';
	@override String get enter_your_budget => 'अपना बजट दर्ज करें';
	@override String get trip_summary => 'यात्रा सारांश';
	@override String get dates => 'तिथियां';
	@override String get interests => 'रुचियां';
	@override String get budget => 'बजट';
	@override String get add_to_calendar => 'कैलेंडर में जोड़ें';
	@override String get calendar_success => 'यात्रा Google कैलेंडर में सफलतापूर्वक जोड़ी गई!';
	@override String get calendar_opened => 'Google कैलेंडर सफलतापूर्वक खोला गया!';
	@override String get select_both_dates => 'कृपया प्रारंभ और समाप्ति दोनों तिथियां चुनें।';
	@override String get select_one_interest => 'कृपया कम से कम एक रुचि चुनें।';
	@override String get add_manually => 'Google कैलेंडर में मैन्युअल रूप से जोड़ें';
	@override String get add_manually_desc => 'कृपया इवेंट मैन्युअल रूप से जोड़ें';
	@override String get open_calendar => 'Google कैलेंडर ऐप खोलें या calendar.google.com पर जाएं';
	@override String get click_create => 'नया इवेंट बनाने के लिए "+" पर क्लिक करें';
	@override String get use_details => 'इन विवरणों का उपयोग करें';
	@override String get event_copied => 'इवेंट विवरण क्लिपबोर्ड पर कॉपी किया गया!';
}

// Path: vendor
class _StringsVendorHi extends _StringsVendorEn {
	_StringsVendorHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get enter_name => 'अपना पूरा नाम दर्ज करें';
	@override String get enter_phone => 'अपना फोन नंबर दर्ज करें';
	@override String get enter_email => 'अपना ईमेल पता दर्ज करें';
	@override String get category_artisan => 'कारीगर';
	@override String get category_homestay => 'होमस्टे';
	@override String get category_food => 'खाद्य प्रदाता';
	@override String get category_guide => 'सांस्कृतिक गाइड';
}

// Path: onboarding
class _StringsOnboardingHi extends _StringsOnboardingEn {
	_StringsOnboardingHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get your_interests => 'आपकी रुचियां';
	@override String get what_do_you_love => 'आपको क्या पसंद है?';
	@override String get select_few_interests => 'अपने अनुभव को व्यक्तिगत बनाने में हमारी मदद के लिए कुछ रुचियां चुनें।';
	@override String get interest_nature => 'प्रकृति';
	@override String get interest_culture => 'संस्कृति';
	@override String get interest_adventure => 'रोमांच';
	@override String get interest_spiritual => 'आध्यात्मिक';
	@override String get interest_wildlife => 'वन्यजीव';
	@override String get interest_food => 'भोजन';
	@override String get interest_history => 'इतिहास';
	@override String get interest_trekking => 'ट्रेकिंग';
	@override String get find_guides => 'विशेषज्ञ गाइड खोजें';
	@override String get connect_guides => 'व्यक्तिगत अनुभव के लिए सत्यापित स्थानीय गाइड से जुड़ें।';
	@override String get stay_safe => 'सुरक्षित रहें';
	@override String get safety_features => 'चिंता मुक्त यात्रा के लिए एकीकृत SOS और सुरक्षा सुविधाएं।';
	@override String get discover_culture => 'संस्कृति की खोज करें';
	@override String get immerse_heritage => 'समृद्ध आदिवासी विरासत और त्योहारों में डूबें।';
}

// Path: guides
class _StringsGuidesHi extends _StringsGuidesEn {
	_StringsGuidesHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get find_guide => 'गाइड खोजें';
	@override String get no_guides_match => 'आपके फ़िल्टर से कोई गाइड मेल नहीं खाता';
	@override String get per_hour => '/घंटा';
	@override String get years_exp => 'वर्ष अनुभव';
	@override String get contact_guide => 'गाइड से संपर्क करें';
	@override String get filter_guides => 'गाइड फ़िल्टर करें';
	@override String get min_rating => 'न्यूनतम रेटिंग';
	@override String get max_price => 'प्रति घंटा अधिकतम मूल्य';
	@override String get apply_filters => 'फ़िल्टर लागू करें';
	@override String get about => 'परिचय';
	@override String get certifications => 'प्रमाणपत्र';
	@override String get book_a_guide => 'गाइड बुक करें';
	@override String get select_date => 'तिथि चुनें';
	@override String get select_time => 'समय चुनें';
	@override String get no_date_selected => 'कोई तिथि नहीं चुनी गई';
	@override String get no_time_selected => 'कोई समय नहीं चुना गया';
	@override String get duration_hours => 'अवधि (घंटे)';
	@override String get total_price => 'कुल मूल्य';
	@override String get confirm_booking => 'बुकिंग की पुष्टि करें';
	@override String get booking_confirmed => 'बुकिंग की पुष्टि हो गई!';
	@override String get booking_success => '{name} के साथ आपकी बुकिंग की पुष्टि हो गई है!';
	@override String get confirmation_sent => 'आपको अपने पंजीकृत ईमेल और फोन नंबर पर पुष्टि प्राप्त होगी।';
}

// Path: category_grid
class _StringsCategoryGridHi extends _StringsCategoryGridEn {
	_StringsCategoryGridHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get all_destinations => 'सभी गंतव्य';
	@override String get food_cuisine => 'भोजन और व्यंजन';
	@override String get stays_hotels => 'रहना और होटल';
	@override String get no_destinations => 'कोई गंतव्य नहीं मिला';
	@override String get search_destinations => 'गंतव्य खोजें...';
	@override String get destinations_found => '{count} गंतव्य मिले';
	@override String get no_results_for => '"{query}" के लिए कोई परिणाम नहीं';
	@override String get try_different => 'एक अलग खोज शब्द आज़माएं';
	@override String get error_prefix => 'त्रुटि:';
}

// Path: interests_list
class _StringsInterestsListHi extends _StringsInterestsListEn {
	_StringsInterestsListHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get adventure => 'रोमांच';
	@override String get cultural => 'सांस्कृतिक';
	@override String get nature_wildlife => 'प्रकृति और वन्यजीव';
	@override String get historical => 'ऐतिहासिक';
	@override String get food_cuisine => 'भोजन और व्यंजन';
	@override String get beach_relaxation => 'समुद्र तट और आराम';
	@override String get mountain_trekking => 'पर्वत ट्रेकिंग';
	@override String get spiritual => 'आध्यात्मिक';
	@override String get shopping => 'खरीदारी';
	@override String get nightlife => 'नाइटलाइफ';
	@override String get photography => 'फोटोग्राफी';
	@override String get architecture => 'वास्तुकला';
}

// Path: signup
class _StringsSignupHi extends _StringsSignupEn {
	_StringsSignupHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'खाता बनाएं';
	@override String get subtitle => 'साइन अप करने के लिए कृपया विवरण भरें';
	@override String get i_am_a => 'मैं एक हूं';
	@override String get confirm_password => 'पासवर्ड की पुष्टि करें';
	@override String get already_have_account => 'पहले से खाता है? ';
	@override String get signup_error => 'साइन अप के दौरान एक त्रुटि हुई';
}

// Path: language_picker
class _StringsLanguagePickerHi extends _StringsLanguagePickerEn {
	_StringsLanguagePickerHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get change_language => 'भाषा बदलें';
	@override String get jharkhand_languages => '— झारखंड की भाषाएं —';
	@override String get other_languages => '— अन्य भाषाएं —';
}

// Path: arvr
class _StringsArvrHi extends _StringsArvrEn {
	_StringsArvrHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get panoview => 'पैनोव्यू';
	@override String get ar_view => 'AR दृश्य';
}

// Path: price
class _StringsPriceHi extends _StringsPriceEn {
	_StringsPriceHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get per_hour => '₹{amount}/घंटा';
	@override String get currency => '₹{amount}';
	@override String get range_min => '₹0';
	@override String get range_max => '₹2000';
}

// Path: trip_connections
class _StringsTripConnectionsHi extends _StringsTripConnectionsEn {
	_StringsTripConnectionsHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'यात्रा कनेक्शन';
	@override String get active_trips => 'सक्रिय यात्राएं';
	@override String get my_trips => 'मेरी यात्राएं';
	@override String get joined => 'शामिल हुए';
	@override String get create_trip => 'यात्रा बनाएं';
	@override String get no_trips => 'कोई यात्रा उपलब्ध नहीं';
	@override String get destination => 'गंतव्य';
	@override String get select_destination => 'गंतव्य चुनें';
	@override String get max_members => 'अधिकतम सदस्य';
	@override String get people => 'लोग';
	@override String get start_datetime => 'प्रारंभ तिथि और समय';
	@override String get end_datetime => 'समाप्ति तिथि और समय';
	@override String get members => 'सदस्य';
	@override String get full => 'भरा हुआ';
	@override String get slots_left => 'स्लॉट बाकी';
	@override String get created_by => 'द्वारा बनाया गया';
	@override String get you => 'आप';
	@override String get join => 'यात्रा में शामिल हों';
	@override String get cancel => 'यात्रा रद्द करें';
	@override String get cancel_trip => 'यात्रा रद्द करें?';
	@override String get cancel_confirm => 'क्या आप वाकई इस यात्रा को रद्द करना चाहते हैं? सभी सदस्यों को सूचित किया जाएगा।';
	@override String get joined_success => 'यात्रा में सफलतापूर्वक शामिल हुए!';
	@override String get cancelled_success => 'यात्रा सफलतापूर्वक रद्द हो गई';
	@override String get created_success => 'यात्रा सफलतापूर्वक बनाई गई!';
	@override String get trip_cancelled => 'यह यात्रा रद्द कर दी गई है';
	@override String get trip_expired => 'यह यात्रा समाप्त हो गई है';
	@override String get already_joined => 'पहले से शामिल';
	@override String get end_before_start => 'समाप्ति समय प्रारंभ समय के बाद होना चाहिए';
}

// Path: common.bottom_nav
class _StringsCommonBottomNavHi extends _StringsCommonBottomNavEn {
	_StringsCommonBottomNavHi._(_StringsHi root) : this._root = root, super._(root);

	@override final _StringsHi _root; // ignore: unused_field

	// Translations
	@override String get home => 'होम';
	@override String get map => 'मानचित्र';
	@override String get explore => 'अन्वेषण करें';
	@override String get dashboard => 'डैशबोर्ड';
	@override String get emergency => 'आपातकालीन';
	@override String get profile => 'प्रोफाइल';
	@override String get listing => 'लिस्टिंग';
	@override String get orders => 'ऑर्डर्स';
	@override String get marketplace => 'मार्केटप्लेस';
	@override String get chat => 'चैट';
}

// Path: <root>
class _StringsKhr extends Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsKhr.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.khr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super.build(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <khr>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	@override late final _StringsKhr _root = this; // ignore: unused_field

	// Translations
	@override late final _StringsLoginKhr login = _StringsLoginKhr._(_root);
	@override late final _StringsHomeKhr home = _StringsHomeKhr._(_root);
	@override late final _StringsMapKhr map = _StringsMapKhr._(_root);
	@override late final _StringsExploreKhr explore = _StringsExploreKhr._(_root);
	@override late final _StringsDashboardKhr dashboard = _StringsDashboardKhr._(_root);
	@override late final _StringsEmergencyKhr emergency = _StringsEmergencyKhr._(_root);
	@override late final _StringsProfileKhr profile = _StringsProfileKhr._(_root);
	@override late final _StringsCommonKhr common = _StringsCommonKhr._(_root);
	@override late final _StringsDestinationKhr destination = _StringsDestinationKhr._(_root);
	@override late final _StringsItineraryKhr itinerary = _StringsItineraryKhr._(_root);
	@override late final _StringsStayFoodKhr stay_food = _StringsStayFoodKhr._(_root);
	@override late final _StringsMarketplaceKhr marketplace = _StringsMarketplaceKhr._(_root);
	@override late final _StringsChatKhr chat = _StringsChatKhr._(_root);
	@override late final _StringsBookmarksKhr bookmarks = _StringsBookmarksKhr._(_root);
	@override late final _StringsDialogsKhr dialogs = _StringsDialogsKhr._(_root);
	@override late final _StringsWeatherKhr weather = _StringsWeatherKhr._(_root);
	@override late final _StringsErrorsKhr errors = _StringsErrorsKhr._(_root);
	@override late final _StringsActionsKhr actions = _StringsActionsKhr._(_root);
	@override late final _StringsAiPlannerKhr ai_planner = _StringsAiPlannerKhr._(_root);
	@override late final _StringsVendorKhr vendor = _StringsVendorKhr._(_root);
	@override late final _StringsOnboardingKhr onboarding = _StringsOnboardingKhr._(_root);
	@override late final _StringsGuidesKhr guides = _StringsGuidesKhr._(_root);
	@override late final _StringsCategoryGridKhr category_grid = _StringsCategoryGridKhr._(_root);
	@override late final _StringsInterestsListKhr interests_list = _StringsInterestsListKhr._(_root);
}

// Path: login
class _StringsLoginKhr extends _StringsLoginEn {
	_StringsLoginKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get title => 'लॉगिन';
	@override String get mobile => 'मोबाइल नंबर दर्ज करो';
	@override String get email => 'ई-मेल पता';
	@override String get password => 'पासवर्ड';
	@override String get forgot_password => 'पासवर्ड भूल गेलो ?';
	@override String get login_button => 'लॉगिन';
	@override String get signup_prompt => 'तोर खाता नइखे?';
	@override String get signup_cta => 'साइन अप करो';
	@override String get role_prompt => 'आगे बढ़े खातिर अपन भूमिका चुनो';
	@override String get tourist => 'पर्यटक';
	@override String get vendor => 'दुकानदार';
	@override String get welcome_header => 'स्वागत हे...';
	@override String get dept_header => 'झारखंड पर्यटन विभाग';
	@override String get language => 'भाषा';
	@override String get enter_credentials => 'कृपया अपन ईमेल आ पासवर्ड दर्ज करो';
	@override String get login_error => 'लॉगिन में गड़बड़ी भेल';
	@override String get invalid_credentials => 'गलत ईमेल या पासवर्ड';
	@override String get too_many_attempts => 'बहुत बेर कोशिश भेल। बाद में फिर कोशिश करो';
}

// Path: home
class _StringsHomeKhr extends _StringsHomeEn {
	_StringsHomeKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get welcome => 'सहयात्री में तोर स्वागत हे';
	@override String get greeting => 'सहयात्री';
	@override String get guest => 'मेहमान';
	@override String get explore_title => 'झारखंड घूमो';
	@override String get explore_subtitle => 'AI-संचालित डिजिटल पर्यटन';
	@override String get explore_cta => 'अभी घूमो';
	@override String get current_temp => 'अभी के तापमान';
	@override String get aqi => 'हवा गुणवत्ता';
	@override String get destinations => 'जगह सब';
	@override String get see_all => 'सब देखो';
	@override String get category_nature => 'प्रकृति';
	@override String get category_cultural => 'संस्कृति';
	@override String get category_adventure => 'रोमांच';
	@override String get category_food => 'खाना';
	@override String get arvr_title => 'AR/VR अनुभव\nवर्चुअल झारखंड में आओ';
	@override String get arvr_cta => '360° देखो';
	@override String get upcoming_events => 'आवे वाला कार्यक्रम';
	@override String get sos => 'SOS';
}

// Path: map
class _StringsMapKhr extends _StringsMapEn {
	_StringsMapKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get title => 'सहयात्री नक्शा';
	@override String get search_hint => 'जगह खोजो...';
	@override String get error_location_denied => 'जगह नइ मिलल';
	@override String get tooltip_current_location => 'अभी के जगह पर जाओ';
}

// Path: explore
class _StringsExploreKhr extends _StringsExploreEn {
	_StringsExploreKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get appbar_title => 'झारखंड घूमो';
	@override String get search_hint => 'जगह खोजो';
	@override String get popular => 'मशहूर जगह';
	@override String get quick_links => 'जल्दी लिंक';
	@override String get quick_map => 'नक्शा';
	@override String get quick_hotels => 'होटल';
	@override String get quick_transport => 'यातायात';
	@override String get quick_events => 'कार्यक्रम';
	@override String get quick_services => 'सेवा';
	@override String get quick_saved => 'सेव कइल';
	@override String get categories => 'श्रेणी';
	@override String get category_all => 'सब';
	@override String get category_temples => 'मंदिर';
	@override String get category_waterfalls => 'झरना';
	@override String get category_hills => 'पहाड़';
	@override String get category_wildlife => 'जंगली जानवर';
	@override String get category_museums => 'संग्रहालय';
	@override String get no_results => 'कोई जगह नइ मिलल';
	@override String get try_different => 'दोसर खोज करो';
	@override String get recommended => 'सिफारिश कइल';
	@override String get card_betla_sub => 'बाघ आ जंगली जानवर खातिर मशहूर राष्ट्रीय उद्यान';
	@override String get card_rajrappa_sub => 'दामोदर नदी के किनारे प्राचीन शक्ति पीठ';
}

// Path: dashboard
class _StringsDashboardKhr extends _StringsDashboardEn {
	_StringsDashboardKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get title => 'डैशबोर्ड';
	@override String get welcome_back => 'फिर से स्वागत हे';
	@override String get profile_completion => 'प्रोफाइल पूरा';
	@override String get complete_profile => 'बढ़िया सिफारिश खातिर प्रोफाइल पूरा करो';
	@override String get edit_profile => 'प्रोफाइल बदलो';
	@override String get stats => 'आंकड़ा';
	@override String get total_listings => 'कुल लिस्टिंग';
	@override String get total_sales => 'कुल बिक्री';
	@override String get active_listings => 'चालू लिस्टिंग';
	@override String get pending_orders => 'बाकी ऑर्डर';
	@override String get average_rating => 'औसत रेटिंग';
	@override String get active_bookings => 'चालू बुकिंग';
	@override String get monthly_revenue => 'महीना के कमाई';
	@override String get revenue_this_month => 'एह महीना के कमाई';
	@override String get last_updated => 'आखिरी अपडेट';
	@override String get performance => 'प्रदर्शन';
	@override String get view_analytics => 'एनालिटिक्स देखो';
	@override String get order_completion_rate => 'ऑर्डर पूरा होवे के दर';
	@override String get week_1 => 'हफ्ता 1';
	@override String get week_2 => 'हफ्ता 2';
	@override String get week_3 => 'हफ्ता 3';
	@override String get week_4 => 'हफ्ता 4';
	@override String get quick_actions => 'जल्दी काम';
	@override String get add_listing => 'लिस्टिंग जोड़ो';
	@override String get manage_bookings => 'बुकिंग संभालो';
	@override String get promote_business => 'व्यापार बढ़ाओ';
	@override String get view_reviews => 'समीक्षा देखो';
	@override String get recent_activity => 'हाल के गतिविधि';
	@override String get recent_bookings => 'हाल के बुकिंग';
	@override String get recent_reviews => 'हाल के समीक्षा';
	@override String get no_recent_activity => 'कोई हाल के गतिविधि नइखे';
	@override String get notifications => 'सूचना';
	@override String get view_all => 'सब देखो';
	@override String get mark_all_read => 'सब पढ़ल मार्क करो';
	@override String get no_notifications => 'कोई नया सूचना नइखे';
}

// Path: emergency
class _StringsEmergencyKhr extends _StringsEmergencyEn {
	_StringsEmergencyKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get title => 'आपातकालीन सेवा';
	@override String get subtitle => 'मुसीबत में जल्दी मदद लो';
	@override String get header => 'आपातकालीन सेवा';
	@override String get subheader => 'मुसीबत में जल्दी मदद लो';
	@override String get call_services => 'आपातकालीन सेवा के फोन करो';
	@override String get notify_contacts => 'आपातकालीन संपर्क के बताओ';
	@override String get contacts_header => 'आपातकालीन संपर्क';
	@override String get police => 'पुलिस';
	@override String get medical => 'चिकित्सा';
	@override String get fire_department => 'अग्निशमन विभाग';
	@override String get ambulance_services => 'एम्बुलेंस सेवा';
	@override String get disaster_management => 'आपदा प्रबंधन';
	@override String get ambulance => 'एम्बुलेंस';
	@override String get fire => 'फायर ब्रिगेड';
	@override String get hospital => 'अस्पताल';
	@override String get tourist_police => 'पर्यटक पुलिस';
	@override String get helpline => 'हेल्पलाइन';
	@override String get women_helpline => 'महिला हेल्पलाइन';
	@override String get child_helpline => 'बच्चा हेल्पलाइन';
	@override String get disaster => 'आपदा प्रबंधन';
	@override String get emergency_contacts => 'आपातकालीन संपर्क';
	@override String get tourist_helpline => 'पर्यटक हेल्पलाइन';
	@override String get personal_contacts => 'निजी संपर्क';
	@override String get call_now => 'अभी फोन करो';
	@override String get important_note => 'जरूरी बात';
	@override String get emergency_note => 'मुसीबत में तुरंत मदद खातिर 112 डायल करो';
}

// Path: profile
class _StringsProfileKhr extends _StringsProfileEn {
	_StringsProfileKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रोफाइल';
	@override String get edit_profile => 'प्रोफाइल बदलो';
	@override String get personal_info => 'निजी जानकारी';
	@override String get full_name => 'पूरा नाम';
	@override String get email => 'ईमेल';
	@override String get phone => 'फोन';
	@override String get date_of_birth => 'जन्म तारीख';
	@override String get gender => 'लिंग';
	@override String get nationality => 'राष्ट्रीयता';
	@override String get address => 'पता';
	@override String get account => 'खाता';
	@override String get country => 'देश';
	@override String get joined => 'जुड़ल';
	@override String get preferences => 'पसंद';
	@override String get language => 'भाषा';
	@override String get currency => 'मुद्रा';
	@override String get notifications => 'सूचना';
	@override String get email_notifications => 'ईमेल सूचना';
	@override String get push_notifications => 'पुश सूचना';
	@override String get security => 'सुरक्षा';
	@override String get change_password => 'पासवर्ड बदलो';
	@override String get two_factor_auth => 'दो-कारक प्रमाणीकरण';
	@override String get privacy_settings => 'गोपनीयता सेटिंग';
	@override String get account_settings => 'खाता सेटिंग';
	@override String get logout => 'लॉगआउट';
	@override String get sign_out => 'साइन आउट';
	@override String get delete_account => 'खाता हटाओ';
	@override String get save_changes => 'बदलाव सेव करो';
	@override String get cancel => 'रद्द करो';
	@override String get empty => 'कोई डेटा नइखे';
	@override String get settings_edit_profile => 'प्रोफाइल बदलो';
	@override String get settings_change_password => 'पासवर्ड बदलो';
	@override String get settings_notifications => 'सूचना';
	@override String get settings_about => 'बारे में';
	@override String get male => 'पुरुष';
	@override String get female => 'महिला';
	@override String get other => 'अन्य';
	@override String get prefer_not_to_say => 'नइ बताना चाहो';
}

// Path: common
class _StringsCommonKhr extends _StringsCommonEn {
	_StringsCommonKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get ok => 'ठीक हे';
	@override String get cancel => 'रद्द करो';
	@override String get yes => 'हां';
	@override String get no => 'नइ';
	@override String get save => 'सेव करो';
	@override String get delete => 'हटाओ';
	@override String get edit => 'बदलो';
	@override String get add => 'जोड़ो';
	@override String get search => 'खोजो';
	@override String get filter => 'छांटो';
	@override String get sort => 'क्रम करो';
	@override String get refresh => 'रिफ्रेश करो';
	@override String get loading => 'लोड हो रहल हे...';
	@override String get error => 'गड़बड़ी';
	@override String get success => 'सफल';
	@override String get warning => 'चेतावनी';
	@override String get info => 'जानकारी';
	@override String get close => 'बंद करो';
	@override String get back => 'पीछे';
	@override String get next => 'आगे';
	@override String get previous => 'पहिले';
	@override String get submit => 'जमा करो';
	@override String get retry => 'फिर कोशिश करो';
	@override String get skip => 'छोड़ो';
	@override String get continue_action => 'जारी रखो';
	@override String get finish => 'खत्म करो';
	@override String get home => 'होम';
	@override String get settings => 'सेटिंग';
	@override String get profile => 'प्रोफाइल';
	@override String get help => 'मदद';
	@override String get about => 'बारे में';
	@override String get feedback => 'फीडबैक';
	@override String get rate_us => 'रेट करो';
	@override String get share => 'शेयर करो';
	@override String get logout => 'लॉगआउट';
	@override String get login => 'लॉगिन';
	@override String get register => 'रजिस्टर करो';
	@override String get welcome => 'स्वागत हे';
	@override String get goodbye => 'अलविदा';
	@override String get thank_you => 'धन्यवाद';
	@override String get please_wait => 'कृपया रुको...';
	@override String get no_internet => 'इंटरनेट नइखे';
	@override String get server_error => 'सर्वर में गड़बड़ी। फिर कोशिश करो।';
	@override String get something_went_wrong => 'कुछ गड़बड़ हो गेल';
	@override String get try_again => 'फिर कोशिश करो';
	@override late final _StringsCommonBottomNavKhr bottom_nav = _StringsCommonBottomNavKhr._(_root);
}

// Path: destination
class _StringsDestinationKhr extends _StringsDestinationEn {
	_StringsDestinationKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get about => 'बारे में';
	@override String get opening_hours => 'खुले के समय';
	@override String get open_24_7 => '24/7 खुला हे';
	@override String get entry_fee => 'प्रवेश शुल्क';
	@override String get free_entry => 'मुफ्त प्रवेश';
	@override String get adult => 'बड़का';
	@override String get child => 'छोटका';
	@override String get foreigner => 'विदेशी';
	@override String get id_required => 'पहचान पत्र चाही';
	@override String get id_proof_required => 'पहचान प्रमाण चाही';
	@override String get id_proof_note => 'प्रवेश खातिर सरकारी पहचान पत्र लेके आओ';
	@override String get location_details => 'जगह के बारे में';
	@override String get address => 'पता';
	@override String get coordinates => 'निर्देशांक';
	@override String get map => 'नक्शा';
	@override String get get_directions => 'रास्ता देखो';
	@override String get add_to_trip => 'यात्रा में जोड़ो';
	@override String get reviews => 'समीक्षा';
	@override String get write_review => 'समीक्षा लिखो';
	@override String get your_rating => 'तोर रेटिंग';
	@override String get review_placeholder => 'अपन अनुभव बताओ...';
	@override String get submit_review => 'समीक्षा जमा करो';
	@override String get update_review => 'समीक्षा अपडेट करो';
	@override String get no_reviews => 'अभी तक कोई समीक्षा नइखे';
	@override String get be_first_review => 'पहिला समीक्षा लिखो!';
	@override String get helpful => 'मददगार';
	@override String get report => 'रिपोर्ट करो';
	@override String get edit_review => 'ऊपर अपन समीक्षा बदलो';
	@override String get select_rating => 'रेटिंग चुनो';
	@override String get review_submitted => 'समीक्षा जमा हो गेल!';
	@override String get review_updated => 'समीक्षा अपडेट हो गेल!';
}

// Path: itinerary
class _StringsItineraryKhr extends _StringsItineraryEn {
	_StringsItineraryKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get title => 'तोर यात्रा योजना';
	@override String get add_activity => 'काम जोड़ो';
	@override String get edit_activity => 'काम बदलो';
	@override String get delete_activity => 'काम हटाओ';
	@override String get day => 'दिन';
	@override String get morning => 'बिहान';
	@override String get afternoon => 'दोपहर';
	@override String get evening => 'सांझ';
	@override String get night => 'रात';
	@override String get duration => 'समय';
	@override String get notes => 'नोट';
	@override String get save_itinerary => 'योजना बचाओ';
	@override String get share_itinerary => 'योजना बांटो';
	@override String get download_pdf => 'PDF डाउनलोड करो';
	@override String get add_to_calendar => 'कैलेंडर में जोड़ो';
	@override String get opening_calendar => 'Google कैलेंडर खुल रहल हे...';
	@override String get feature_coming_soon => 'सुविधा जल्दी आवे वाला हे';
}

// Path: stay_food
class _StringsStayFoodKhr extends _StringsStayFoodEn {
	_StringsStayFoodKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get title => 'रहना आ खाना';
	@override String get hotels => 'होटल';
	@override String get restaurants => 'रेस्तरां';
	@override String get homestays => 'होमस्टे';
	@override String get resorts => 'रिसॉर्ट';
	@override String get no_items => 'कुछ नइ मिलल';
	@override String get book_now => 'अभी बुक करो';
	@override String get view_details => 'विवरण देखो';
	@override String get price_per_night => 'प्रति रात';
	@override String get opening_booking => 'बुकिंग पेज खुल रहल हे...';
}

// Path: marketplace
class _StringsMarketplaceKhr extends _StringsMarketplaceEn {
	_StringsMarketplaceKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get title => 'झारखंड पर्यटन बाजार';
	@override String get handicrafts => 'हस्तशिल्प';
	@override String get souvenirs => 'यादगार';
	@override String get local_products => 'स्थानीय सामान';
	@override String get add_to_cart => 'कार्ट में जोड़ो';
	@override String get cart_coming_soon => 'कार्ट जल्दी आवे वाला हे!';
	@override String get buy_now => 'अभी खरीदो';
	@override String get price => 'दाम';
}

// Path: chat
class _StringsChatKhr extends _StringsChatEn {
	_StringsChatKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get title => 'AI सहायक';
	@override String get type_message => 'संदेश लिखो...';
	@override String get send => 'भेजो';
	@override String get view_fullscreen => 'पूरा स्क्रीन देखो आ बचाओ';
	@override String get clear_chat => 'चैट साफ करो';
	@override String get ai_thinking => 'AI सोच रहल हे...';
}

// Path: bookmarks
class _StringsBookmarksKhr extends _StringsBookmarksEn {
	_StringsBookmarksKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get title => 'बुकमार्क कइल यात्रा';
	@override String get remove_bookmark => 'बुकमार्क हटाओ?';
	@override String get remove_confirm => 'ई यात्रा बुकमार्क से हट जाई।';
	@override String get remove => 'हटाओ';
	@override String get bookmark_removed => 'बुकमार्क हट गेल';
}

// Path: dialogs
class _StringsDialogsKhr extends _StringsDialogsEn {
	_StringsDialogsKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get exit_app => 'ऐप से बाहर निकलो?';
	@override String get exit_confirm => 'का तू ऐप से बाहर निकलना चाहो हे?';
	@override String get select_language => 'भाषा चुनो';
	@override String get confirm => 'पक्का करो';
	@override String get are_you_sure => 'का तू पक्का हे?';
}

// Path: weather
class _StringsWeatherKhr extends _StringsWeatherEn {
	_StringsWeatherKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get current_temp => 'अभी के तापमान';
	@override String get feels_like => 'लागे हे';
	@override String get humidity => 'नमी';
	@override String get wind_speed => 'हवा के गति';
	@override String get weather_unavailable => 'मौसम डेटा नइखे';
}

// Path: errors
class _StringsErrorsKhr extends _StringsErrorsEn {
	_StringsErrorsKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get load_failed => 'लोड नइ हो पाइल';
	@override String get network_error => 'नेटवर्क गड़बड़ी';
	@override String get try_again => 'फिर कोशिश करो';
	@override String get could_not_launch => 'खोल नइ पाइल';
	@override String get error_launching => 'लिंक खोले में गड़बड़ी';
}

// Path: actions
class _StringsActionsKhr extends _StringsActionsEn {
	_StringsActionsKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get view => 'देखो';
	@override String get view_all => 'सब देखो';
	@override String get see_all => 'सब देखो';
	@override String get retry => 'फिर कोशिश करो';
	@override String get refresh => 'रिफ्रेश करो';
	@override String get share => 'बांटो';
	@override String get save => 'बचाओ';
	@override String get cancel => 'रद्द करो';
	@override String get confirm => 'पक्का करो';
	@override String get done => 'हो गेल';
	@override String get apply => 'लागू करो';
	@override String get clear => 'साफ करो';
	@override String get register => 'रजिस्टर करो';
	@override String get continue_btn => 'जारी रखो';
	@override String get next => 'आगे';
	@override String get previous => 'पहिले';
	@override String get get_started => 'शुरू करो';
	@override String get close => 'बंद करो';
	@override String get copy_details => 'विवरण कॉपी करो';
}

// Path: ai_planner
class _StringsAiPlannerKhr extends _StringsAiPlannerEn {
	_StringsAiPlannerKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get title => 'AI यात्रा योजनाकार';
	@override String get describe_trip => 'अपन मनपसंद यात्रा बताओ';
	@override String get trip_placeholder => 'जइसे, हम 3 दिन में झरना आ मंदिर घुमना चाहो हे...';
	@override String get generate => 'यात्रा योजना बनाओ';
	@override String get generating => 'तोर सही यात्रा योजना बन रहल हे...';
	@override String get regenerate => 'फिर से बनाओ';
	@override String get save_plan => 'योजना बचाओ';
	@override String get step_of => 'चरण {current} के {total}';
	@override String get select_dates => 'अपन यात्रा तारीख चुनो';
	@override String get choose_interests => 'अपन रुचि चुनो';
	@override String get set_budget => 'अपन बजट सेट करो आ देखो';
	@override String get select_travel_dates => 'अपन यात्रा तारीख चुनो';
	@override String get choose_when => 'चुनो कब यात्रा करना चाहो हे';
	@override String get start_date => 'शुरू तारीख';
	@override String get end_date => 'खत्म तारीख';
	@override String get select_start_date => 'शुरू तारीख चुनो';
	@override String get select_end_date => 'खत्म तारीख चुनो';
	@override String get select_interests => 'अपन रुचि चुनो';
	@override String get select_multiple => 'चुनो का करना पसंद हे (बहुत चुनो)';
	@override String get set_your_budget => 'अपन बजट सेट करो';
	@override String get enter_budget => 'यात्रा खातिर अपन अंदाजा बजट डालो';
	@override String get budget_inr => 'बजट (INR)';
	@override String get enter_your_budget => 'अपन बजट डालो';
	@override String get trip_summary => 'यात्रा सारांश';
	@override String get dates => 'तारीख';
	@override String get interests => 'रुचि';
	@override String get budget => 'बजट';
	@override String get add_to_calendar => 'कैलेंडर में जोड़ो';
	@override String get calendar_success => 'यात्रा Google कैलेंडर में जुड़ गेल!';
	@override String get calendar_opened => 'Google कैलेंडर खुल गेल!';
	@override String get select_both_dates => 'दोनों तारीख चुनो।';
	@override String get select_one_interest => 'कम से कम एक रुचि चुनो।';
	@override String get add_manually => 'Google कैलेंडर में खुद जोड़ो';
	@override String get add_manually_desc => 'इवेंट खुद जोड़ो';
	@override String get open_calendar => 'Google कैलेंडर ऐप खोलो या calendar.google.com पर जाओ';
	@override String get click_create => 'नया इवेंट बनावे खातिर "+" पर क्लिक करो';
	@override String get use_details => 'ई विवरण इस्तेमाल करो';
	@override String get event_copied => 'इवेंट विवरण कॉपी हो गेल!';
}

// Path: vendor
class _StringsVendorKhr extends _StringsVendorEn {
	_StringsVendorKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get enter_name => 'अपन पूरा नाम डालो';
	@override String get enter_phone => 'अपन फोन नंबर डालो';
	@override String get enter_email => 'अपन ईमेल पता डालो';
	@override String get category_artisan => 'कारीगर';
	@override String get category_homestay => 'होमस्टे';
	@override String get category_food => 'खाना वाला';
	@override String get category_guide => 'संस्कृति गाइड';
}

// Path: onboarding
class _StringsOnboardingKhr extends _StringsOnboardingEn {
	_StringsOnboardingKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get your_interests => 'तोर रुचि';
	@override String get what_do_you_love => 'तोके का पसंद हे?';
	@override String get select_few_interests => 'अपन अनुभव बढ़िया बनावे खातिर कुछ रुचि चुनो।';
	@override String get interest_nature => 'प्रकृति';
	@override String get interest_culture => 'संस्कृति';
	@override String get interest_adventure => 'रोमांच';
	@override String get interest_spiritual => 'आध्यात्मिक';
	@override String get interest_wildlife => 'जंगली जानवर';
	@override String get interest_food => 'खाना';
	@override String get interest_history => 'इतिहास';
	@override String get interest_trekking => 'ट्रेकिंग';
	@override String get find_guides => 'माहिर गाइड खोजो';
	@override String get connect_guides => 'अपन अनुभव खातिर सत्यापित स्थानीय गाइड से जुड़ो।';
	@override String get stay_safe => 'सुरक्षित रहो';
	@override String get safety_features => 'बिना चिंता यात्रा खातिर SOS आ सुरक्षा सुविधा।';
	@override String get discover_culture => 'संस्कृति खोजो';
	@override String get immerse_heritage => 'आदिवासी विरासत आ त्योहार में डूबो।';
}

// Path: guides
class _StringsGuidesKhr extends _StringsGuidesEn {
	_StringsGuidesKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get find_guide => 'गाइड खोजो';
	@override String get no_guides_match => 'तोर फ़िल्टर से कोई गाइड नइ मिलल';
	@override String get per_hour => '/घंटा';
	@override String get years_exp => 'साल अनुभव';
	@override String get contact_guide => 'गाइड से संपर्क करो';
	@override String get filter_guides => 'गाइड फ़िल्टर करो';
	@override String get min_rating => 'कम से कम रेटिंग';
	@override String get max_price => 'प्रति घंटा ज्यादा दाम';
	@override String get apply_filters => 'फ़िल्टर लागू करो';
	@override String get about => 'बारे में';
	@override String get certifications => 'प्रमाणपत्र';
	@override String get book_a_guide => 'गाइड बुक करो';
	@override String get select_date => 'तारीख चुनो';
	@override String get select_time => 'समय चुनो';
	@override String get no_date_selected => 'कोई तारीख नइ चुनल';
	@override String get no_time_selected => 'कोई समय नइ चुनल';
	@override String get duration_hours => 'समय (घंटा)';
	@override String get total_price => 'कुल दाम';
	@override String get confirm_booking => 'बुकिंग पक्का करो';
	@override String get booking_confirmed => 'बुकिंग पक्का हो गेल!';
	@override String get booking_success => '{name} के साथ तोर बुकिंग पक्का हो गेल!';
	@override String get confirmation_sent => 'तोके अपन ईमेल आ फोन पर पुष्टि मिली।';
}

// Path: category_grid
class _StringsCategoryGridKhr extends _StringsCategoryGridEn {
	_StringsCategoryGridKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get all_destinations => 'सब जगह';
	@override String get food_cuisine => 'खाना आ व्यंजन';
	@override String get stays_hotels => 'रहना आ होटल';
	@override String get no_destinations => 'कोई जगह नइ मिलल';
	@override String get search_destinations => 'जगह खोजो...';
	@override String get destinations_found => '{count} जगह मिलल';
	@override String get no_results_for => '"{query}" खातिर कुछ नइ मिलल';
	@override String get try_different => 'दोसर खोज करो';
	@override String get error_prefix => 'गड़बड़ी:';
}

// Path: interests_list
class _StringsInterestsListKhr extends _StringsInterestsListEn {
	_StringsInterestsListKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get adventure => 'रोमांच';
	@override String get cultural => 'सांस्कृतिक';
	@override String get nature_wildlife => 'प्रकृति आ जंगली जानवर';
	@override String get historical => 'ऐतिहासिक';
	@override String get food_cuisine => 'खाना आ व्यंजन';
	@override String get beach_relaxation => 'समुद्र तट आ आराम';
	@override String get mountain_trekking => 'पहाड़ ट्रेकिंग';
	@override String get spiritual => 'आध्यात्मिक';
	@override String get shopping => 'खरीदारी';
	@override String get nightlife => 'नाइटलाइफ';
	@override String get photography => 'फोटोग्राफी';
	@override String get architecture => 'वास्तुकला';
}

// Path: common.bottom_nav
class _StringsCommonBottomNavKhr extends _StringsCommonBottomNavEn {
	_StringsCommonBottomNavKhr._(_StringsKhr root) : this._root = root, super._(root);

	@override final _StringsKhr _root; // ignore: unused_field

	// Translations
	@override String get home => 'होम';
	@override String get map => 'नक्शा';
	@override String get explore => 'घूमो';
	@override String get dashboard => 'डैशबोर्ड';
	@override String get emergency => 'आपातकालीन';
	@override String get profile => 'प्रोफाइल';
	@override String get listing => 'लिस्टिंग';
	@override String get orders => 'ऑर्डर';
	@override String get marketplace => 'बाजार';
	@override String get chat => 'चैट';
}

// Path: <root>
class _StringsMun extends Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsMun.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.mun,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super.build(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <mun>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	@override late final _StringsMun _root = this; // ignore: unused_field

	// Translations
	@override late final _StringsLoginMun login = _StringsLoginMun._(_root);
	@override late final _StringsHomeMun home = _StringsHomeMun._(_root);
	@override late final _StringsMapMun map = _StringsMapMun._(_root);
	@override late final _StringsExploreMun explore = _StringsExploreMun._(_root);
	@override late final _StringsDashboardMun dashboard = _StringsDashboardMun._(_root);
	@override late final _StringsEmergencyMun emergency = _StringsEmergencyMun._(_root);
	@override late final _StringsProfileMun profile = _StringsProfileMun._(_root);
	@override late final _StringsCommonMun common = _StringsCommonMun._(_root);
	@override late final _StringsDestinationMun destination = _StringsDestinationMun._(_root);
	@override late final _StringsItineraryMun itinerary = _StringsItineraryMun._(_root);
	@override late final _StringsStayFoodMun stay_food = _StringsStayFoodMun._(_root);
	@override late final _StringsMarketplaceMun marketplace = _StringsMarketplaceMun._(_root);
	@override late final _StringsChatMun chat = _StringsChatMun._(_root);
	@override late final _StringsBookmarksMun bookmarks = _StringsBookmarksMun._(_root);
	@override late final _StringsDialogsMun dialogs = _StringsDialogsMun._(_root);
	@override late final _StringsWeatherMun weather = _StringsWeatherMun._(_root);
	@override late final _StringsErrorsMun errors = _StringsErrorsMun._(_root);
	@override late final _StringsActionsMun actions = _StringsActionsMun._(_root);
	@override late final _StringsAiPlannerMun ai_planner = _StringsAiPlannerMun._(_root);
	@override late final _StringsVendorMun vendor = _StringsVendorMun._(_root);
	@override late final _StringsOnboardingMun onboarding = _StringsOnboardingMun._(_root);
	@override late final _StringsGuidesMun guides = _StringsGuidesMun._(_root);
	@override late final _StringsCategoryGridMun category_grid = _StringsCategoryGridMun._(_root);
	@override late final _StringsInterestsListMun interests_list = _StringsInterestsListMun._(_root);
	@override late final _StringsSignupMun signup = _StringsSignupMun._(_root);
	@override late final _StringsLanguagePickerMun language_picker = _StringsLanguagePickerMun._(_root);
	@override late final _StringsArvrMun arvr = _StringsArvrMun._(_root);
	@override late final _StringsPriceMun price = _StringsPriceMun._(_root);
}

// Path: login
class _StringsLoginMun extends _StringsLoginEn {
	_StringsLoginMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get title => 'लॉगिन';
	@override String get mobile => 'मोबाइल नंबर दो';
	@override String get email => 'ई-मेल ठिकाना';
	@override String get password => 'पासवर्ड';
	@override String get forgot_password => 'पासवर्ड हिलांग गेया ?';
	@override String get login_button => 'लॉगिन';
	@override String get signup_prompt => 'आम खाता बाको आ?';
	@override String get signup_cta => 'साइन अप';
	@override String get role_prompt => 'आगे सेन लागिद आम काम बाछाव';
	@override String get tourist => 'घुमनिया';
	@override String get vendor => 'बेपारी';
	@override String get welcome_header => 'जोहार...';
	@override String get dept_header => 'झारखंड घुमाक विभाग';
	@override String get language => 'रोड़';
	@override String get enter_credentials => 'दया कर के आम ईमेल आर पासवर्ड दो';
	@override String get login_error => 'लॉगिन में भुल होय गेया';
	@override String get invalid_credentials => 'भुल ईमेल नाहाक पासवर्ड';
	@override String get too_many_attempts => 'बहुत बार कोसिस होय गेया। तायोम फिर कोसिस करा';
}

// Path: home
class _StringsHomeMun extends _StringsHomeEn {
	_StringsHomeMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get welcome => 'सहयात्री में आम जोहार';
	@override String get greeting => 'सहयात्री';
	@override String get guest => 'पाहुना';
	@override String get explore_title => 'झारखंड घुमाक';
	@override String get explore_subtitle => 'AI-संचालित डिजिटल घुमाक';
	@override String get explore_cta => 'नित घुमाक';
	@override String get current_temp => 'नितोक तापमान';
	@override String get aqi => 'हावा गुणवत्ता';
	@override String get destinations => 'जायगा';
	@override String get see_all => 'सब नेल';
	@override String get category_nature => 'बिर';
	@override String get category_cultural => 'संस्कृति';
	@override String get category_adventure => 'रोमांच';
	@override String get category_food => 'जोम';
	@override String get arvr_title => 'AR/VR अनुभव\nवर्चुअल झारखंड में हिजुक';
	@override String get arvr_cta => '360° नेल';
	@override String get upcoming_events => 'हिजुक वाला कार्यक्रम';
	@override String get sos => 'SOS';
	@override String get recommended_for_you => 'आम लागिद सिफारिस';
	@override String get gallery => 'गैलरी';
	@override String get connect_with_jharkhand => 'झारखंड संगे मेल';
	@override String get explore_arrow => 'घुमाक →';
	@override String get weather => 'मौसम';
	@override String get air_quality => 'हावा गुणवत्ता';
	@override String get no_destinations => 'कोय जायगा बाको आ';
}

// Path: map
class _StringsMapMun extends _StringsMapEn {
	_StringsMapMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get title => 'सहयात्री नक्शा';
	@override String get search_hint => 'जायगा सेंदरा...';
	@override String get error_location_denied => 'जायगा बाड़ बाय';
	@override String get tooltip_current_location => 'नितोक जायगा में सेन';
	@override String get all_destinations => 'जोतो जायगा';
	@override String get load_failed => 'जायगा लोड बाय होय पारल: {error}';
}

// Path: explore
class _StringsExploreMun extends _StringsExploreEn {
	_StringsExploreMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get appbar_title => 'झारखंड घुमाक';
	@override String get search_hint => 'जायगा सेंदरा';
	@override String get popular => 'नामी जायगा';
	@override String get quick_links => 'जालदी लिंक';
	@override String get quick_map => 'नक्शा';
	@override String get quick_hotels => 'होटल';
	@override String get quick_transport => 'यातायात';
	@override String get quick_events => 'कार्यक्रम';
	@override String get quick_services => 'सेवा';
	@override String get quick_saved => 'बाचाव आकाना';
	@override String get categories => 'भाग';
	@override String get category_all => 'सब';
	@override String get category_temples => 'थान';
	@override String get category_waterfalls => 'दाक झरना';
	@override String get category_hills => 'बुरु';
	@override String get category_wildlife => 'बिर जानवार';
	@override String get category_museums => 'संग्रहालय';
	@override String get no_results => 'कोय जायगा बाड़ बाय';
	@override String get try_different => 'आर सेंदरा करा';
	@override String get recommended => 'सिफारिस आकाना';
	@override String get card_betla_sub => 'बाघ आर बिर जानवार लागिद नामी राष्ट्रीय उद्यान';
	@override String get card_rajrappa_sub => 'दामोदर गाड़ा तीर में पुरान शक्ति पीठ';
}

// Path: dashboard
class _StringsDashboardMun extends _StringsDashboardEn {
	_StringsDashboardMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get title => 'डैशबोर्ड';
	@override String get welcome_back => 'फिर जोहार';
	@override String get profile_completion => 'प्रोफाइल पूरा';
	@override String get complete_profile => 'बढ़िया सिफारिस लागिद प्रोफाइल पूरा करा';
	@override String get edit_profile => 'प्रोफाइल बदला';
	@override String get stats => 'आंकड़ा';
	@override String get total_listings => 'सब लिस्टिंग';
	@override String get total_sales => 'सब बिक्री';
	@override String get active_listings => 'चालू लिस्टिंग';
	@override String get pending_orders => 'बाकी ऑर्डर';
	@override String get average_rating => 'औसत रेटिंग';
	@override String get active_bookings => 'चालू बुकिंग';
	@override String get monthly_revenue => 'चांदो में कमाई';
	@override String get revenue_this_month => 'नोवा चांदो में कमाई';
	@override String get last_updated => 'आखिर अपडेट';
	@override String get performance => 'प्रदर्शन';
	@override String get view_analytics => 'एनालिटिक्स नेल';
	@override String get order_completion_rate => 'ऑर्डर पूरा होवाक दर';
	@override String get week_1 => 'हाप्ता 1';
	@override String get week_2 => 'हाप्ता 2';
	@override String get week_3 => 'हाप्ता 3';
	@override String get week_4 => 'हाप्ता 4';
	@override String get quick_actions => 'जालदी काम';
	@override String get add_listing => 'लिस्टिंग मेसा';
	@override String get manage_bookings => 'बुकिंग संभाला';
	@override String get promote_business => 'बेपार बाड़हाव';
	@override String get view_reviews => 'समीक्षा नेल';
	@override String get recent_activity => 'नावा गतिविधि';
	@override String get recent_bookings => 'नावा बुकिंग';
	@override String get recent_reviews => 'नावा समीक्षा';
	@override String get no_recent_activity => 'कोय नावा गतिविधि बाको आ';
	@override String get notifications => 'खबर';
	@override String get view_all => 'सब नेल';
	@override String get mark_all_read => 'सब पढ़ल मार्क करा';
	@override String get no_notifications => 'कोय नावा खबर बाको आ';
}

// Path: emergency
class _StringsEmergencyMun extends _StringsEmergencyEn {
	_StringsEmergencyMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get title => 'आपातकालीन सेवा';
	@override String get subtitle => 'मुसीबत में जालदी गोड़ो ला';
	@override String get header => 'आपातकालीन सेवा';
	@override String get subheader => 'मुसीबत में जालदी गोड़ो ला';
	@override String get call_services => 'आपातकालीन सेवा में फोन करा';
	@override String get notify_contacts => 'आपातकालीन संपर्क के खबर दा';
	@override String get contacts_header => 'आपातकालीन संपर्क';
	@override String get police => 'पुलिस';
	@override String get medical => 'दाक्तर';
	@override String get fire_department => 'सेंगेल बुझाव विभाग';
	@override String get ambulance_services => 'एम्बुलेंस सेवा';
	@override String get disaster_management => 'आपदा प्रबंधन';
	@override String get ambulance => 'एम्बुलेंस';
	@override String get fire => 'फायर ब्रिगेड';
	@override String get hospital => 'दाक्तर खाना';
	@override String get tourist_police => 'घुमनिया पुलिस';
	@override String get helpline => 'हेल्पलाइन';
	@override String get women_helpline => 'एरा हेल्पलाइन';
	@override String get child_helpline => 'होन हेल्पलाइन';
	@override String get disaster => 'आपदा प्रबंधन';
	@override String get emergency_contacts => 'आपातकालीन संपर्क';
	@override String get tourist_helpline => 'घुमनिया हेल्पलाइन';
	@override String get personal_contacts => 'आम संपर्क';
	@override String get call_now => 'नित फोन करा';
	@override String get important_note => 'जरूरी कथा';
	@override String get emergency_note => 'मुसीबत में तुरंत गोड़ो लागिद 112 डायल करा';
	@override String get contact_picker_soon => 'संपर्क बाछाव जालदी हिजुक आकाना!';
}

// Path: profile
class _StringsProfileMun extends _StringsProfileEn {
	_StringsProfileMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रोफाइल';
	@override String get edit_profile => 'प्रोफाइल बदला';
	@override String get personal_info => 'आम जानकारी';
	@override String get full_name => 'पूरा नुतुम';
	@override String get email => 'ईमेल';
	@override String get phone => 'फोन';
	@override String get date_of_birth => 'जानाम तारीख';
	@override String get gender => 'लिंग';
	@override String get nationality => 'राष्ट्रीयता';
	@override String get address => 'ठिकाना';
	@override String get account => 'खाता';
	@override String get country => 'दिसोम';
	@override String get joined => 'मेल आकाना';
	@override String get preferences => 'पसंद';
	@override String get language => 'रोड़';
	@override String get currency => 'टाका';
	@override String get notifications => 'खबर';
	@override String get email_notifications => 'ईमेल खबर';
	@override String get push_notifications => 'पुश खबर';
	@override String get security => 'सुरक्षा';
	@override String get change_password => 'पासवर्ड बदला';
	@override String get two_factor_auth => 'दो-कारक प्रमाणीकरण';
	@override String get privacy_settings => 'गोपनीयता सेटिंग';
	@override String get account_settings => 'खाता सेटिंग';
	@override String get logout => 'लॉगआउट';
	@override String get sign_out => 'साइन आउट';
	@override String get delete_account => 'खाता मेटाव';
	@override String get save_changes => 'बदलाव बाचाव';
	@override String get cancel => 'बंद करा';
	@override String get empty => 'कोय डेटा बाको आ';
	@override String get settings_edit_profile => 'प्रोफाइल बदला';
	@override String get settings_change_password => 'पासवर्ड बदला';
	@override String get settings_notifications => 'खबर';
	@override String get settings_about => 'बारे में';
	@override String get male => 'कोड़ा';
	@override String get female => 'एरा';
	@override String get other => 'आर';
	@override String get prefer_not_to_say => 'बाय उदुक मन';
}

// Path: common
class _StringsCommonMun extends _StringsCommonEn {
	_StringsCommonMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get ok => 'ठीक आ';
	@override String get cancel => 'बंद करा';
	@override String get yes => 'हां';
	@override String get no => 'बाय';
	@override String get save => 'बाचाव';
	@override String get delete => 'मेटाव';
	@override String get edit => 'बदला';
	@override String get add => 'मेसा';
	@override String get search => 'सेंदरा';
	@override String get filter => 'छांटा';
	@override String get sort => 'क्रम करा';
	@override String get refresh => 'रिफ्रेश करा';
	@override String get loading => 'लोड होय आकाना...';
	@override String get error => 'भुल';
	@override String get success => 'सफल';
	@override String get warning => 'चेतावनी';
	@override String get info => 'जानकारी';
	@override String get close => 'बंद करा';
	@override String get back => 'पाछे';
	@override String get next => 'आगे';
	@override String get previous => 'पहिले';
	@override String get submit => 'जमा करा';
	@override String get retry => 'फिर कोसिस करा';
	@override String get skip => 'छोड़ा';
	@override String get continue_action => 'जारी राखा';
	@override String get finish => 'खतम करा';
	@override String get home => 'ओड़ाक';
	@override String get settings => 'सेटिंग';
	@override String get profile => 'प्रोफाइल';
	@override String get help => 'गोड़ो';
	@override String get about => 'बारे में';
	@override String get feedback => 'फीडबैक';
	@override String get rate_us => 'रेट करा';
	@override String get share => 'हाटिंग करा';
	@override String get logout => 'लॉगआउट';
	@override String get login => 'लॉगिन';
	@override String get register => 'रजिस्टर करा';
	@override String get welcome => 'जोहार';
	@override String get goodbye => 'जोहार';
	@override String get thank_you => 'सरहाव';
	@override String get please_wait => 'दया कर के रुका...';
	@override String get no_internet => 'इंटरनेट बाको आ';
	@override String get server_error => 'सर्वर में भुल। फिर कोसिस करा।';
	@override String get something_went_wrong => 'किछु भुल होय गेया';
	@override String get try_again => 'फिर कोसिस करा';
	@override late final _StringsCommonBottomNavMun bottom_nav = _StringsCommonBottomNavMun._(_root);
}

// Path: destination
class _StringsDestinationMun extends _StringsDestinationEn {
	_StringsDestinationMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get about => 'बारे में';
	@override String get opening_hours => 'खुलाक समय';
	@override String get open_24_7 => '24/7 खुला आ';
	@override String get entry_fee => 'प्रवेश शुल्क';
	@override String get free_entry => 'मुफ्त प्रवेश';
	@override String get adult => 'बड़का';
	@override String get child => 'होन';
	@override String get foreigner => 'विदेशी';
	@override String get id_required => 'पहचान पत्र लागिद';
	@override String get id_proof_required => 'पहचान प्रमाण लागिद';
	@override String get id_proof_note => 'प्रवेश लागिद सरकारी पहचान पत्र आना';
	@override String get location_details => 'जायगा बारे में';
	@override String get address => 'ठिकाना';
	@override String get coordinates => 'निर्देशांक';
	@override String get map => 'नक्शा';
	@override String get get_directions => 'रास्ता नेल';
	@override String get add_to_trip => 'घुमाक में मेसा';
	@override String get reviews => 'समीक्षा';
	@override String get write_review => 'समीक्षा लिखा';
	@override String get your_rating => 'आम रेटिंग';
	@override String get review_placeholder => 'आम अनुभव उदुक...';
	@override String get submit_review => 'समीक्षा जमा करा';
	@override String get update_review => 'समीक्षा अपडेट करा';
	@override String get no_reviews => 'नितोक कोय समीक्षा बाको आ';
	@override String get be_first_review => 'पहिला समीक्षा लिखा!';
	@override String get helpful => 'गोड़ोवाला';
	@override String get report => 'रिपोर्ट करा';
	@override String get edit_review => 'चेत में आम समीक्षा बदला';
	@override String get select_rating => 'रेटिंग बाछाव';
	@override String get review_submitted => 'समीक्षा जमा होय गेया!';
	@override String get review_updated => 'समीक्षा अपडेट होय गेया!';
	@override String get open_in_maps => 'नक्शा में खोला';
	@override String get you => 'आम';
}

// Path: itinerary
class _StringsItineraryMun extends _StringsItineraryEn {
	_StringsItineraryMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get title => 'आम घुमाक योजना';
	@override String get add_activity => 'काम मेसा';
	@override String get edit_activity => 'काम बदला';
	@override String get delete_activity => 'काम मेटाव';
	@override String get day => 'दिन';
	@override String get morning => 'सेता';
	@override String get afternoon => 'तिकिन';
	@override String get evening => 'आयुब';
	@override String get night => 'नीदा';
	@override String get duration => 'समय';
	@override String get notes => 'नोट';
	@override String get save_itinerary => 'योजना बाचाव';
	@override String get share_itinerary => 'योजना हाटिंग करा';
	@override String get download_pdf => 'PDF डाउनलोड करा';
	@override String get add_to_calendar => 'कैलेंडर में मेसा';
	@override String get opening_calendar => 'Google कैलेंडर खुलाक आकाना...';
	@override String get feature_coming_soon => 'सुविधा जालदी हिजुक आकाना';
	@override String get select_dates_first => 'पहिले आम घुमाक तारीख बाछाव।';
	@override String get trip_added_success => 'घुमाक Google कैलेंडर में मेसा होय गेया!';
	@override String get calendar_opened_success => 'Google कैलेंडर खुला होय गेया!';
	@override String get add_manually_title => 'Google कैलेंडर में आपे मेसा';
	@override String get add_manually_step1 => '1. Google कैलेंडर ऐप खोला नाहाक calendar.google.com में सेन';
	@override String get add_manually_step2 => '2. नावा इवेंट बानाव लागिद "+" में क्लिक करा';
	@override String get add_manually_step3 => '3. नोवा विवरण इस्तेमाल करा:';
	@override String get event_title => 'नुतुम: सहयात्री घुमाक - झारखंड रोमांच';
	@override String get event_location => 'जायगा: झारखंड, भारत';
	@override String get event_copied => 'इवेंट विवरण कॉपी होय गेया!';
	@override String get pdf_saved => 'PDF बाचाव होय गेया आर हाटिंग लागिद तैयार!';
	@override String get pdf_error => 'PDF बाय बाना पारल। फिर कोसिस करा।';
	@override String get bookmarked_success => 'घुमाक योजना बुकमार्क होय गेया!';
	@override String get add_coming_soon => 'मेसा सुविधा जालदी हिजुक आकाना';
	@override String get edit_coming_soon => 'बदला सुविधा जालदी हिजुक आकाना';
	@override String get adding_to_calendar => 'Google कैलेंडर में काम मेसाक आकाना...';
	@override String get all_added_success => 'जोतो घुमाक काम Google कैलेंडर में मेसा होय गेया!';
	@override String get some_failed => '{count} काम बाय मेसा होय पारल। Google कैलेंडर नेल।';
	@override String get opening_browser => 'ब्राउज़र में Google कैलेंडर खुलाक आकाना...';
	@override String get calendar_error => 'Google कैलेंडर बाय खुला पारल। आपे इवेंट मेसा।';
	@override String get add_manually_warning => 'घुमाक योजना Google कैलेंडर में आपे मेसा।';
	@override String get jharkhand_adventure => 'झारखंड रोमांच';
	@override String get sahayatri_travel_plan => 'सहयात्री घुमाक योजना';
	@override String get save_as_pdf => 'PDF में बाचाव';
}

// Path: stay_food
class _StringsStayFoodMun extends _StringsStayFoodEn {
	_StringsStayFoodMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get title => 'थिराक आर जोम';
	@override String get hotels => 'होटल';
	@override String get restaurants => 'रेस्तरां';
	@override String get homestays => 'होमस्टे';
	@override String get resorts => 'रिसॉर्ट';
	@override String get no_items => 'किछु बाड़ बाय';
	@override String get book_now => 'नित बुक करा';
	@override String get view_details => 'विवरण नेल';
	@override String get price_per_night => 'नीदा में';
	@override String get opening_booking => 'बुकिंग पेज खुलाक आकाना...';
}

// Path: marketplace
class _StringsMarketplaceMun extends _StringsMarketplaceEn {
	_StringsMarketplaceMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get title => 'झारखंड घुमाक हाट';
	@override String get handicrafts => 'हस्तशिल्प';
	@override String get souvenirs => 'यादगार';
	@override String get local_products => 'आपनार सामान';
	@override String get add_to_cart => 'कार्ट में मेसा';
	@override String get cart_coming_soon => 'कार्ट जालदी हिजुक आकाना!';
	@override String get buy_now => 'नित किना';
	@override String get price => 'दाम';
	@override String get featured_items => 'खास सामान';
	@override String get popular_handicrafts => 'नामी हस्तशिल्प';
	@override String get view_cart => 'कार्ट नेल';
	@override String get search_placeholder => 'हस्तशिल्प, कार्यक्रम, थिराक सेंदरा....';
}

// Path: chat
class _StringsChatMun extends _StringsChatEn {
	_StringsChatMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get title => 'AI गोड़ोवाला';
	@override String get type_message => 'संदेश लिखा...';
	@override String get send => 'पाठाव';
	@override String get view_fullscreen => 'पूरा स्क्रीन नेल आर बाचाव';
	@override String get clear_chat => 'चैट साफ करा';
	@override String get ai_thinking => 'AI सोचाक आकाना...';
	@override String get chatbot_title => 'सहयात्री चैटबॉट';
	@override String get generated_itinerary => 'बानाव आकाना घुमाक योजना';
	@override String get ask_placeholder => 'झारखंड घुमाक बारे में पुछा...';
}

// Path: bookmarks
class _StringsBookmarksMun extends _StringsBookmarksEn {
	_StringsBookmarksMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get title => 'बुकमार्क आकाना घुमाक';
	@override String get remove_bookmark => 'बुकमार्क मेटाव?';
	@override String get remove_confirm => 'नोवा घुमाक बुकमार्क रेन मेटाव होय जाय।';
	@override String get remove => 'मेटाव';
	@override String get bookmark_removed => 'बुकमार्क मेटाव होय गेया';
	@override String get empty_title => 'नितोक कोय बुकमार्क आकाना घुमाक बाको आ';
	@override String get empty_subtitle => 'नेल लागिद प्लानर नाहाक चैट रेन घुमाक बाचाव।';
}

// Path: dialogs
class _StringsDialogsMun extends _StringsDialogsEn {
	_StringsDialogsMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get exit_app => 'ऐप रेन बाहिर सेन?';
	@override String get exit_confirm => 'आम ऐप रेन बाहिर सेन मन आ?';
	@override String get select_language => 'रोड़ बाछाव';
	@override String get confirm => 'पक्का करा';
	@override String get are_you_sure => 'आम पक्का आ?';
}

// Path: weather
class _StringsWeatherMun extends _StringsWeatherEn {
	_StringsWeatherMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get current_temp => 'नितोक तापमान';
	@override String get feels_like => 'लागाक आकाना';
	@override String get humidity => 'नमी';
	@override String get wind_speed => 'हावा गति';
	@override String get weather_unavailable => 'मौसम डेटा बाको आ';
}

// Path: errors
class _StringsErrorsMun extends _StringsErrorsEn {
	_StringsErrorsMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get load_failed => 'लोड बाय होय पारल';
	@override String get network_error => 'नेटवर्क भुल';
	@override String get try_again => 'फिर कोसिस करा';
	@override String get could_not_launch => 'खोला बाय होय पारल';
	@override String get error_launching => 'लिंक खोला में भुल';
	@override String get weather_unavailable => 'मौसम डेटा बाको आ: {error}';
	@override String get could_not_launch_url => '{url} खोला बाय होय पारल';
	@override String get error_launching_link => 'लिंक खोला में भुल: {error}';
	@override String get generic_error => 'भुल: {error}';
}

// Path: actions
class _StringsActionsMun extends _StringsActionsEn {
	_StringsActionsMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get view => 'नेल';
	@override String get view_all => 'सब नेल';
	@override String get see_all => 'सब नेल';
	@override String get retry => 'फिर कोसिस करा';
	@override String get refresh => 'रिफ्रेश करा';
	@override String get share => 'हाटिंग करा';
	@override String get save => 'बाचाव';
	@override String get cancel => 'बंद करा';
	@override String get confirm => 'पक्का करा';
	@override String get done => 'होय गेया';
	@override String get apply => 'लागाव';
	@override String get clear => 'साफ करा';
	@override String get register => 'रजिस्टर करा';
	@override String get continue_btn => 'जारी राखा';
	@override String get next => 'आगे';
	@override String get previous => 'पहिले';
	@override String get get_started => 'सुरु करा';
	@override String get close => 'बंद करा';
	@override String get copy_details => 'विवरण कॉपी करा';
}

// Path: ai_planner
class _StringsAiPlannerMun extends _StringsAiPlannerEn {
	_StringsAiPlannerMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get title => 'AI घुमाक योजनाकार';
	@override String get describe_trip => 'आम मनपसंद घुमाक उदुक';
	@override String get trip_placeholder => 'जेलेका, आइंज 3 दिन में दाक झरना आर थान घुमाक मन...';
	@override String get generate => 'घुमाक योजना बानाव';
	@override String get generating => 'आम ठीक घुमाक योजना बानाक आकाना...';
	@override String get regenerate => 'फिर बानाव';
	@override String get save_plan => 'योजना बाचाव';
	@override String get step_of => 'चरण {current} में {total}';
	@override String get select_dates => 'आम घुमाक तारीख बाछाव';
	@override String get choose_interests => 'आम पसंद बाछाव';
	@override String get set_budget => 'आम बजट सेट करा आर नेल';
	@override String get select_travel_dates => 'आम घुमाक तारीख बाछाव';
	@override String get choose_when => 'बाछाव ओकते घुमाक मन';
	@override String get start_date => 'सुरु तारीख';
	@override String get end_date => 'खतम तारीख';
	@override String get select_start_date => 'सुरु तारीख बाछाव';
	@override String get select_end_date => 'खतम तारीख बाछाव';
	@override String get select_interests => 'आम पसंद बाछाव';
	@override String get select_multiple => 'बाछाव चिका करा मन (बाड़ती बाछाव)';
	@override String get set_your_budget => 'आम बजट सेट करा';
	@override String get enter_budget => 'घुमाक लागिद आम अंदाजा बजट दो';
	@override String get budget_inr => 'बजट (INR)';
	@override String get enter_your_budget => 'आम बजट दो';
	@override String get trip_summary => 'घुमाक सारांश';
	@override String get dates => 'तारीख';
	@override String get interests => 'पसंद';
	@override String get budget => 'बजट';
	@override String get add_to_calendar => 'कैलेंडर में मेसा';
	@override String get calendar_success => 'घुमाक Google कैलेंडर में मेसा होय गेया!';
	@override String get calendar_opened => 'Google कैलेंडर खुला होय गेया!';
	@override String get select_both_dates => 'बार तारीख बाछाव।';
	@override String get select_one_interest => 'कम में कम मित पसंद बाछाव।';
	@override String get add_manually => 'Google कैलेंडर में आपे मेसा';
	@override String get add_manually_desc => 'इवेंट आपे मेसा';
	@override String get open_calendar => 'Google कैलेंडर ऐप खोला नाहाक calendar.google.com में सेन';
	@override String get click_create => 'नावा इवेंट बानाव लागिद "+" में क्लिक करा';
	@override String get use_details => 'नोवा विवरण इस्तेमाल करा';
	@override String get event_copied => 'इवेंट विवरण कॉपी होय गेया!';
}

// Path: vendor
class _StringsVendorMun extends _StringsVendorEn {
	_StringsVendorMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get enter_name => 'आम पूरा नुतुम दो';
	@override String get enter_phone => 'आम फोन नंबर दो';
	@override String get enter_email => 'आम ईमेल ठिकाना दो';
	@override String get category_artisan => 'कारीगर';
	@override String get category_homestay => 'होमस्टे';
	@override String get category_food => 'जोम वाला';
	@override String get category_guide => 'संस्कृति गाइड';
}

// Path: onboarding
class _StringsOnboardingMun extends _StringsOnboardingEn {
	_StringsOnboardingMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get your_interests => 'आम पसंद';
	@override String get what_do_you_love => 'आम चिका मन?';
	@override String get select_few_interests => 'आम अनुभव बढ़िया बानाव लागिद किछु पसंद बाछाव।';
	@override String get interest_nature => 'बिर';
	@override String get interest_culture => 'संस्कृति';
	@override String get interest_adventure => 'रोमांच';
	@override String get interest_spiritual => 'आध्यात्मिक';
	@override String get interest_wildlife => 'बिर जानवार';
	@override String get interest_food => 'जोम';
	@override String get interest_history => 'इतिहास';
	@override String get interest_trekking => 'ट्रेकिंग';
	@override String get find_guides => 'माहिर गाइड सेंदरा';
	@override String get connect_guides => 'आम अनुभव लागिद सत्यापित आपनार गाइड संगे मेल।';
	@override String get stay_safe => 'सुरक्षित थिरा';
	@override String get safety_features => 'बिना चिंता घुमाक लागिद SOS आर सुरक्षा सुविधा।';
	@override String get discover_culture => 'संस्कृति सेंदरा';
	@override String get immerse_heritage => 'आदिवासी विरासत आर परब में डूबा।';
}

// Path: guides
class _StringsGuidesMun extends _StringsGuidesEn {
	_StringsGuidesMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get find_guide => 'गाइड सेंदरा';
	@override String get no_guides_match => 'आम फ़िल्टर रेन कोय गाइड बाड़ बाय';
	@override String get per_hour => '/घंटा';
	@override String get years_exp => 'सेरमा अनुभव';
	@override String get contact_guide => 'गाइड संगे संपर्क करा';
	@override String get filter_guides => 'गाइड फ़िल्टर करा';
	@override String get min_rating => 'कम में कम रेटिंग';
	@override String get max_price => 'घंटा में बाड़ती दाम';
	@override String get apply_filters => 'फ़िल्टर लागाव';
	@override String get about => 'बारे में';
	@override String get certifications => 'प्रमाणपत्र';
	@override String get book_a_guide => 'गाइड बुक करा';
	@override String get select_date => 'तारीख बाछाव';
	@override String get select_time => 'समय बाछाव';
	@override String get no_date_selected => 'कोय तारीख बाछाव बाय';
	@override String get no_time_selected => 'कोय समय बाछाव बाय';
	@override String get duration_hours => 'समय (घंटा)';
	@override String get total_price => 'जोतो दाम';
	@override String get confirm_booking => 'बुकिंग पक्का करा';
	@override String get booking_confirmed => 'बुकिंग पक्का होय गेया!';
	@override String get booking_success => '{name} संगे आम बुकिंग पक्का होय गेया!';
	@override String get confirmation_sent => 'आम ईमेल आर फोन में पुष्टि हिजुक।';
}

// Path: category_grid
class _StringsCategoryGridMun extends _StringsCategoryGridEn {
	_StringsCategoryGridMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get all_destinations => 'जोतो जायगा';
	@override String get food_cuisine => 'जोम आर व्यंजन';
	@override String get stays_hotels => 'थिराक आर होटल';
	@override String get no_destinations => 'कोय जायगा बाड़ बाय';
	@override String get search_destinations => 'जायगा सेंदरा...';
	@override String get destinations_found => '{count} जायगा बाड़ आकाना';
	@override String get no_results_for => '"{query}" लागिद किछु बाड़ बाय';
	@override String get try_different => 'आर सेंदरा करा';
	@override String get error_prefix => 'भुल:';
}

// Path: interests_list
class _StringsInterestsListMun extends _StringsInterestsListEn {
	_StringsInterestsListMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get adventure => 'रोमांच';
	@override String get cultural => 'सांस्कृतिक';
	@override String get nature_wildlife => 'बिर आर बिर जानवार';
	@override String get historical => 'ऐतिहासिक';
	@override String get food_cuisine => 'जोम आर व्यंजन';
	@override String get beach_relaxation => 'समुद्र तीर आर आराम';
	@override String get mountain_trekking => 'बुरु ट्रेकिंग';
	@override String get spiritual => 'आध्यात्मिक';
	@override String get shopping => 'किना';
	@override String get nightlife => 'नाइटलाइफ';
	@override String get photography => 'फोटोग्राफी';
	@override String get architecture => 'वास्तुकला';
}

// Path: signup
class _StringsSignupMun extends _StringsSignupEn {
	_StringsSignupMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get title => 'खाता बानाव';
	@override String get subtitle => 'साइन अप लागिद विवरण भरा';
	@override String get i_am_a => 'आइंज मित';
	@override String get confirm_password => 'पासवर्ड पक्का करा';
	@override String get already_have_account => 'पहिले रेन खाता आ? ';
	@override String get signup_error => 'साइन अप में भुल होय गेया';
}

// Path: language_picker
class _StringsLanguagePickerMun extends _StringsLanguagePickerEn {
	_StringsLanguagePickerMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get change_language => 'रोड़ बदला';
	@override String get jharkhand_languages => '— झारखंड रोड़ —';
	@override String get other_languages => '— आर रोड़ —';
}

// Path: arvr
class _StringsArvrMun extends _StringsArvrEn {
	_StringsArvrMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get panoview => 'पैनोव्यू';
	@override String get ar_view => 'AR नेल';
}

// Path: price
class _StringsPriceMun extends _StringsPriceEn {
	_StringsPriceMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get per_hour => '₹{amount}/घंटा';
	@override String get currency => '₹{amount}';
	@override String get range_min => '₹0';
	@override String get range_max => '₹2000';
}

// Path: common.bottom_nav
class _StringsCommonBottomNavMun extends _StringsCommonBottomNavEn {
	_StringsCommonBottomNavMun._(_StringsMun root) : this._root = root, super._(root);

	@override final _StringsMun _root; // ignore: unused_field

	// Translations
	@override String get home => 'ओड़ाक';
	@override String get map => 'नक्शा';
	@override String get explore => 'घुमाक';
	@override String get dashboard => 'डैशबोर्ड';
	@override String get emergency => 'आपातकालीन';
	@override String get profile => 'प्रोफाइल';
	@override String get listing => 'लिस्टिंग';
	@override String get orders => 'ऑर्डर';
	@override String get marketplace => 'हाट';
	@override String get chat => 'गालमाराव';
}

// Path: <root>
class _StringsNgp extends Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsNgp.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.ngp,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super.build(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ngp>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	@override late final _StringsNgp _root = this; // ignore: unused_field

	// Translations
	@override late final _StringsLoginNgp login = _StringsLoginNgp._(_root);
	@override late final _StringsHomeNgp home = _StringsHomeNgp._(_root);
	@override late final _StringsMapNgp map = _StringsMapNgp._(_root);
	@override late final _StringsExploreNgp explore = _StringsExploreNgp._(_root);
	@override late final _StringsDashboardNgp dashboard = _StringsDashboardNgp._(_root);
	@override late final _StringsEmergencyNgp emergency = _StringsEmergencyNgp._(_root);
	@override late final _StringsProfileNgp profile = _StringsProfileNgp._(_root);
	@override late final _StringsCommonNgp common = _StringsCommonNgp._(_root);
	@override late final _StringsDestinationNgp destination = _StringsDestinationNgp._(_root);
	@override late final _StringsItineraryNgp itinerary = _StringsItineraryNgp._(_root);
	@override late final _StringsStayFoodNgp stay_food = _StringsStayFoodNgp._(_root);
	@override late final _StringsMarketplaceNgp marketplace = _StringsMarketplaceNgp._(_root);
	@override late final _StringsChatNgp chat = _StringsChatNgp._(_root);
	@override late final _StringsBookmarksNgp bookmarks = _StringsBookmarksNgp._(_root);
	@override late final _StringsDialogsNgp dialogs = _StringsDialogsNgp._(_root);
	@override late final _StringsWeatherNgp weather = _StringsWeatherNgp._(_root);
	@override late final _StringsErrorsNgp errors = _StringsErrorsNgp._(_root);
	@override late final _StringsActionsNgp actions = _StringsActionsNgp._(_root);
	@override late final _StringsAiPlannerNgp ai_planner = _StringsAiPlannerNgp._(_root);
	@override late final _StringsVendorNgp vendor = _StringsVendorNgp._(_root);
	@override late final _StringsOnboardingNgp onboarding = _StringsOnboardingNgp._(_root);
	@override late final _StringsGuidesNgp guides = _StringsGuidesNgp._(_root);
	@override late final _StringsCategoryGridNgp category_grid = _StringsCategoryGridNgp._(_root);
	@override late final _StringsInterestsListNgp interests_list = _StringsInterestsListNgp._(_root);
}

// Path: login
class _StringsLoginNgp extends _StringsLoginEn {
	_StringsLoginNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get title => 'लॉगिन';
	@override String get mobile => 'मोबाइल नंबर डालो';
	@override String get email => 'ई-मेल पता';
	@override String get password => 'पासवर्ड';
	@override String get forgot_password => 'पासवर्ड भुला गेलो ?';
	@override String get login_button => 'लॉगिन';
	@override String get signup_prompt => 'तोर खाता नइखे?';
	@override String get signup_cta => 'साइन अप करो';
	@override String get role_prompt => 'आगे बढ़े खातिर अपन काम चुनो';
	@override String get tourist => 'घुमनिहार';
	@override String get vendor => 'बेपारी';
	@override String get welcome_header => 'स्वागत हे...';
	@override String get dept_header => 'झारखंड पर्यटन विभाग';
	@override String get language => 'भाषा';
	@override String get enter_credentials => 'मेहरबानी कर के अपन ईमेल आ पासवर्ड डालो';
	@override String get login_error => 'लॉगिन में गड़बड़ी हो गेल';
	@override String get invalid_credentials => 'गलत ईमेल या पासवर्ड';
	@override String get too_many_attempts => 'बहुत बार कोशिश हो गेल। बाद में फिर कोशिश करो';
}

// Path: home
class _StringsHomeNgp extends _StringsHomeEn {
	_StringsHomeNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get welcome => 'सहयात्री में तोर स्वागत हे';
	@override String get greeting => 'सहयात्री';
	@override String get guest => 'पाहुन';
	@override String get explore_title => 'झारखंड घुमो';
	@override String get explore_subtitle => 'AI-संचालित डिजिटल पर्यटन';
	@override String get explore_cta => 'अभी घुमो';
	@override String get current_temp => 'अभी के तापमान';
	@override String get aqi => 'हवा गुणवत्ता';
	@override String get destinations => 'जगह सब';
	@override String get see_all => 'सब देखो';
	@override String get category_nature => 'प्रकृति';
	@override String get category_cultural => 'संस्कृति';
	@override String get category_adventure => 'रोमांच';
	@override String get category_food => 'खाना-पीना';
	@override String get arvr_title => 'AR/VR अनुभव\nवर्चुअल झारखंड में आओ';
	@override String get arvr_cta => '360° देखो';
	@override String get upcoming_events => 'आवे वाला कार्यक्रम';
	@override String get sos => 'SOS';
}

// Path: map
class _StringsMapNgp extends _StringsMapEn {
	_StringsMapNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get title => 'सहयात्री नक्शा';
	@override String get search_hint => 'जगह खोजो...';
	@override String get error_location_denied => 'जगह नइ मिलल';
	@override String get tooltip_current_location => 'अभी के जगह पर जाओ';
}

// Path: explore
class _StringsExploreNgp extends _StringsExploreEn {
	_StringsExploreNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get appbar_title => 'झारखंड घुमो';
	@override String get search_hint => 'जगह खोजो';
	@override String get popular => 'मशहूर जगह';
	@override String get quick_links => 'जल्दी लिंक';
	@override String get quick_map => 'नक्शा';
	@override String get quick_hotels => 'होटल';
	@override String get quick_transport => 'यातायात';
	@override String get quick_events => 'कार्यक्रम';
	@override String get quick_services => 'सेवा';
	@override String get quick_saved => 'बचाइल';
	@override String get categories => 'श्रेणी';
	@override String get category_all => 'सब';
	@override String get category_temples => 'मंदिर';
	@override String get category_waterfalls => 'झरना';
	@override String get category_hills => 'पहाड़';
	@override String get category_wildlife => 'जंगली जानवर';
	@override String get category_museums => 'संग्रहालय';
	@override String get no_results => 'कोई जगह नइ मिलल';
	@override String get try_different => 'दोसर खोज करो';
	@override String get recommended => 'सिफारिश कइल';
	@override String get card_betla_sub => 'बाघ आ जंगली जानवर खातिर मशहूर राष्ट्रीय उद्यान';
	@override String get card_rajrappa_sub => 'दामोदर नदी के किनारे पुरान शक्ति पीठ';
}

// Path: dashboard
class _StringsDashboardNgp extends _StringsDashboardEn {
	_StringsDashboardNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get title => 'डैशबोर्ड';
	@override String get welcome_back => 'फिर से स्वागत हे';
	@override String get profile_completion => 'प्रोफाइल पूरा';
	@override String get complete_profile => 'बढ़िया सिफारिश खातिर प्रोफाइल पूरा करो';
	@override String get edit_profile => 'प्रोफाइल बदलो';
	@override String get stats => 'आंकड़ा';
	@override String get total_listings => 'कुल लिस्टिंग';
	@override String get total_sales => 'कुल बिक्री';
	@override String get active_listings => 'चालू लिस्टिंग';
	@override String get pending_orders => 'बाकी ऑर्डर';
	@override String get average_rating => 'औसत रेटिंग';
	@override String get active_bookings => 'चालू बुकिंग';
	@override String get monthly_revenue => 'महीना के कमाई';
	@override String get revenue_this_month => 'एह महीना के कमाई';
	@override String get last_updated => 'आखिरी अपडेट';
	@override String get performance => 'प्रदर्शन';
	@override String get view_analytics => 'एनालिटिक्स देखो';
	@override String get order_completion_rate => 'ऑर्डर पूरा होवे के दर';
	@override String get week_1 => 'हफ्ता 1';
	@override String get week_2 => 'हफ्ता 2';
	@override String get week_3 => 'हफ्ता 3';
	@override String get week_4 => 'हफ्ता 4';
	@override String get quick_actions => 'जल्दी काम';
	@override String get add_listing => 'लिस्टिंग जोड़ो';
	@override String get manage_bookings => 'बुकिंग संभालो';
	@override String get promote_business => 'बेपार बढ़ाओ';
	@override String get view_reviews => 'समीक्षा देखो';
	@override String get recent_activity => 'हाल के गतिविधि';
	@override String get recent_bookings => 'हाल के बुकिंग';
	@override String get recent_reviews => 'हाल के समीक्षा';
	@override String get no_recent_activity => 'कोई हाल के गतिविधि नइखे';
	@override String get notifications => 'खबर';
	@override String get view_all => 'सब देखो';
	@override String get mark_all_read => 'सब पढ़ल मार्क करो';
	@override String get no_notifications => 'कोई नया खबर नइखे';
}

// Path: emergency
class _StringsEmergencyNgp extends _StringsEmergencyEn {
	_StringsEmergencyNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get title => 'आपातकालीन सेवा';
	@override String get subtitle => 'मुसीबत में जल्दी मदद लो';
	@override String get header => 'आपातकालीन सेवा';
	@override String get subheader => 'मुसीबत में जल्दी मदद लो';
	@override String get call_services => 'आपातकालीन सेवा के फोन करो';
	@override String get notify_contacts => 'आपातकालीन संपर्क के बताओ';
	@override String get contacts_header => 'आपातकालीन संपर्क';
	@override String get police => 'पुलिस';
	@override String get medical => 'डॉक्टर';
	@override String get fire_department => 'आग बुझावे वाला विभाग';
	@override String get ambulance_services => 'एम्बुलेंस सेवा';
	@override String get disaster_management => 'आपदा प्रबंधन';
	@override String get ambulance => 'एम्बुलेंस';
	@override String get fire => 'फायर ब्रिगेड';
	@override String get hospital => 'अस्पताल';
	@override String get tourist_police => 'घुमनिहार पुलिस';
	@override String get helpline => 'हेल्पलाइन';
	@override String get women_helpline => 'महिला हेल्पलाइन';
	@override String get child_helpline => 'बच्चा हेल्पलाइन';
	@override String get disaster => 'आपदा प्रबंधन';
	@override String get emergency_contacts => 'आपातकालीन संपर्क';
	@override String get tourist_helpline => 'घुमनिहार हेल्पलाइन';
	@override String get personal_contacts => 'अपन संपर्क';
	@override String get call_now => 'अभी फोन करो';
	@override String get important_note => 'जरूरी बात';
	@override String get emergency_note => 'मुसीबत में तुरंत मदद खातिर 112 डायल करो';
}

// Path: profile
class _StringsProfileNgp extends _StringsProfileEn {
	_StringsProfileNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रोफाइल';
	@override String get edit_profile => 'प्रोफाइल बदलो';
	@override String get personal_info => 'अपन जानकारी';
	@override String get full_name => 'पूरा नाम';
	@override String get email => 'ईमेल';
	@override String get phone => 'फोन';
	@override String get date_of_birth => 'जनम तारीख';
	@override String get gender => 'लिंग';
	@override String get nationality => 'राष्ट्रीयता';
	@override String get address => 'पता';
	@override String get account => 'खाता';
	@override String get country => 'देश';
	@override String get joined => 'जुड़ल';
	@override String get preferences => 'पसंद';
	@override String get language => 'भाषा';
	@override String get currency => 'पइसा';
	@override String get notifications => 'खबर';
	@override String get email_notifications => 'ईमेल खबर';
	@override String get push_notifications => 'पुश खबर';
	@override String get security => 'सुरक्षा';
	@override String get change_password => 'पासवर्ड बदलो';
	@override String get two_factor_auth => 'दो-कारक प्रमाणीकरण';
	@override String get privacy_settings => 'गोपनीयता सेटिंग';
	@override String get account_settings => 'खाता सेटिंग';
	@override String get logout => 'लॉगआउट';
	@override String get sign_out => 'साइन आउट';
	@override String get delete_account => 'खाता हटाओ';
	@override String get save_changes => 'बदलाव बचाओ';
	@override String get cancel => 'रद्द करो';
	@override String get empty => 'कोई डेटा नइखे';
	@override String get settings_edit_profile => 'प्रोफाइल बदलो';
	@override String get settings_change_password => 'पासवर्ड बदलो';
	@override String get settings_notifications => 'खबर';
	@override String get settings_about => 'बारे में';
	@override String get male => 'मरद';
	@override String get female => 'मेहरारू';
	@override String get other => 'अन्य';
	@override String get prefer_not_to_say => 'नइ बताना चाहो';
}

// Path: common
class _StringsCommonNgp extends _StringsCommonEn {
	_StringsCommonNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get ok => 'ठीक हे';
	@override String get cancel => 'रद्द करो';
	@override String get yes => 'हां';
	@override String get no => 'नइ';
	@override String get save => 'बचाओ';
	@override String get delete => 'हटाओ';
	@override String get edit => 'बदलो';
	@override String get add => 'जोड़ो';
	@override String get search => 'खोजो';
	@override String get filter => 'छांटो';
	@override String get sort => 'क्रम करो';
	@override String get refresh => 'रिफ्रेश करो';
	@override String get loading => 'लोड हो रहल हे...';
	@override String get error => 'गड़बड़ी';
	@override String get success => 'सफल';
	@override String get warning => 'चेतावनी';
	@override String get info => 'जानकारी';
	@override String get close => 'बंद करो';
	@override String get back => 'पीछे';
	@override String get next => 'आगे';
	@override String get previous => 'पहिले';
	@override String get submit => 'जमा करो';
	@override String get retry => 'फिर कोशिश करो';
	@override String get skip => 'छोड़ो';
	@override String get continue_action => 'जारी रखो';
	@override String get finish => 'खतम करो';
	@override String get home => 'घर';
	@override String get settings => 'सेटिंग';
	@override String get profile => 'प्रोफाइल';
	@override String get help => 'मदद';
	@override String get about => 'बारे में';
	@override String get feedback => 'फीडबैक';
	@override String get rate_us => 'रेट करो';
	@override String get share => 'बांटो';
	@override String get logout => 'लॉगआउट';
	@override String get login => 'लॉगिन';
	@override String get register => 'रजिस्टर करो';
	@override String get welcome => 'स्वागत हे';
	@override String get goodbye => 'जोहार';
	@override String get thank_you => 'धन्यवाद';
	@override String get please_wait => 'मेहरबानी कर के रुको...';
	@override String get no_internet => 'इंटरनेट नइखे';
	@override String get server_error => 'सर्वर में गड़बड़ी। फिर कोशिश करो।';
	@override String get something_went_wrong => 'कुछ गड़बड़ हो गेल';
	@override String get try_again => 'फिर कोशिश करो';
	@override late final _StringsCommonBottomNavNgp bottom_nav = _StringsCommonBottomNavNgp._(_root);
}

// Path: destination
class _StringsDestinationNgp extends _StringsDestinationEn {
	_StringsDestinationNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get about => 'बारे में';
	@override String get opening_hours => 'खुले के समय';
	@override String get open_24_7 => '24/7 खुला हे';
	@override String get entry_fee => 'प्रवेश शुल्क';
	@override String get free_entry => 'मुफ्त प्रवेश';
	@override String get adult => 'बड़का';
	@override String get child => 'छोटका';
	@override String get foreigner => 'विदेशी';
	@override String get id_required => 'पहचान पत्र चाही';
	@override String get id_proof_required => 'पहचान प्रमाण चाही';
	@override String get id_proof_note => 'प्रवेश खातिर सरकारी पहचान पत्र लेके आओ';
	@override String get location_details => 'जगह के बारे में';
	@override String get address => 'पता';
	@override String get coordinates => 'निर्देशांक';
	@override String get map => 'नक्शा';
	@override String get get_directions => 'रास्ता देखो';
	@override String get add_to_trip => 'यात्रा में जोड़ो';
	@override String get reviews => 'समीक्षा';
	@override String get write_review => 'समीक्षा लिखो';
	@override String get your_rating => 'तोर रेटिंग';
	@override String get review_placeholder => 'अपन अनुभव बताओ...';
	@override String get submit_review => 'समीक्षा जमा करो';
	@override String get update_review => 'समीक्षा अपडेट करो';
	@override String get no_reviews => 'अभी तक कोई समीक्षा नइखे';
	@override String get be_first_review => 'पहिला समीक्षा लिखो!';
	@override String get helpful => 'मददगार';
	@override String get report => 'रिपोर्ट करो';
	@override String get edit_review => 'ऊपर अपन समीक्षा बदलो';
	@override String get select_rating => 'रेटिंग चुनो';
	@override String get review_submitted => 'समीक्षा जमा हो गेल!';
	@override String get review_updated => 'समीक्षा अपडेट हो गेल!';
}

// Path: itinerary
class _StringsItineraryNgp extends _StringsItineraryEn {
	_StringsItineraryNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get title => 'तोर यात्रा योजना';
	@override String get add_activity => 'काम जोड़ो';
	@override String get edit_activity => 'काम बदलो';
	@override String get delete_activity => 'काम हटाओ';
	@override String get day => 'दिन';
	@override String get morning => 'बिहान';
	@override String get afternoon => 'दोपहर';
	@override String get evening => 'सांझ';
	@override String get night => 'रात';
	@override String get duration => 'समय';
	@override String get notes => 'नोट';
	@override String get save_itinerary => 'योजना बचाओ';
	@override String get share_itinerary => 'योजना बांटो';
	@override String get download_pdf => 'PDF डाउनलोड करो';
	@override String get add_to_calendar => 'कैलेंडर में जोड़ो';
	@override String get opening_calendar => 'Google कैलेंडर खुल रहल हे...';
	@override String get feature_coming_soon => 'सुविधा जल्दी आवे वाला हे';
}

// Path: stay_food
class _StringsStayFoodNgp extends _StringsStayFoodEn {
	_StringsStayFoodNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get title => 'रहना आ खाना';
	@override String get hotels => 'होटल';
	@override String get restaurants => 'रेस्तरां';
	@override String get homestays => 'होमस्टे';
	@override String get resorts => 'रिसॉर्ट';
	@override String get no_items => 'कुछ नइ मिलल';
	@override String get book_now => 'अभी बुक करो';
	@override String get view_details => 'विवरण देखो';
	@override String get price_per_night => 'प्रति रात';
	@override String get opening_booking => 'बुकिंग पेज खुल रहल हे...';
}

// Path: marketplace
class _StringsMarketplaceNgp extends _StringsMarketplaceEn {
	_StringsMarketplaceNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get title => 'झारखंड पर्यटन बाजार';
	@override String get handicrafts => 'हस्तशिल्प';
	@override String get souvenirs => 'यादगार';
	@override String get local_products => 'स्थानीय सामान';
	@override String get add_to_cart => 'कार्ट में जोड़ो';
	@override String get cart_coming_soon => 'कार्ट जल्दी आवे वाला हे!';
	@override String get buy_now => 'अभी खरीदो';
	@override String get price => 'दाम';
}

// Path: chat
class _StringsChatNgp extends _StringsChatEn {
	_StringsChatNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get title => 'AI सहायक';
	@override String get type_message => 'संदेश लिखो...';
	@override String get send => 'भेजो';
	@override String get view_fullscreen => 'पूरा स्क्रीन देखो आ बचाओ';
	@override String get clear_chat => 'चैट साफ करो';
	@override String get ai_thinking => 'AI सोच रहल हे...';
}

// Path: bookmarks
class _StringsBookmarksNgp extends _StringsBookmarksEn {
	_StringsBookmarksNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get title => 'बुकमार्क कइल यात्रा';
	@override String get remove_bookmark => 'बुकमार्क हटाओ?';
	@override String get remove_confirm => 'ई यात्रा बुकमार्क से हट जाई।';
	@override String get remove => 'हटाओ';
	@override String get bookmark_removed => 'बुकमार्क हट गेल';
}

// Path: dialogs
class _StringsDialogsNgp extends _StringsDialogsEn {
	_StringsDialogsNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get exit_app => 'ऐप से बाहर निकलो?';
	@override String get exit_confirm => 'का तू ऐप से बाहर निकलना चाहो हे?';
	@override String get select_language => 'भाषा चुनो';
	@override String get confirm => 'पक्का करो';
	@override String get are_you_sure => 'का तू पक्का हे?';
}

// Path: weather
class _StringsWeatherNgp extends _StringsWeatherEn {
	_StringsWeatherNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get current_temp => 'अभी के तापमान';
	@override String get feels_like => 'लागे हे';
	@override String get humidity => 'नमी';
	@override String get wind_speed => 'हवा के गति';
	@override String get weather_unavailable => 'मौसम डेटा नइखे';
}

// Path: errors
class _StringsErrorsNgp extends _StringsErrorsEn {
	_StringsErrorsNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get load_failed => 'लोड नइ हो पाइल';
	@override String get network_error => 'नेटवर्क गड़बड़ी';
	@override String get try_again => 'फिर कोशिश करो';
	@override String get could_not_launch => 'खोल नइ पाइल';
	@override String get error_launching => 'लिंक खोले में गड़बड़ी';
}

// Path: actions
class _StringsActionsNgp extends _StringsActionsEn {
	_StringsActionsNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get view => 'देखो';
	@override String get view_all => 'सब देखो';
	@override String get see_all => 'सब देखो';
	@override String get retry => 'फिर कोशिश करो';
	@override String get refresh => 'रिफ्रेश करो';
	@override String get share => 'बांटो';
	@override String get save => 'बचाओ';
	@override String get cancel => 'रद्द करो';
	@override String get confirm => 'पक्का करो';
	@override String get done => 'हो गेल';
	@override String get apply => 'लागू करो';
	@override String get clear => 'साफ करो';
	@override String get register => 'रजिस्टर करो';
	@override String get continue_btn => 'जारी रखो';
	@override String get next => 'आगे';
	@override String get previous => 'पहिले';
	@override String get get_started => 'शुरू करो';
	@override String get close => 'बंद करो';
	@override String get copy_details => 'विवरण कॉपी करो';
}

// Path: ai_planner
class _StringsAiPlannerNgp extends _StringsAiPlannerEn {
	_StringsAiPlannerNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get title => 'AI यात्रा योजनाकार';
	@override String get describe_trip => 'अपन मनपसंद यात्रा बताओ';
	@override String get trip_placeholder => 'जइसे, हम 3 दिन में झरना आ मंदिर घुमना चाहो हे...';
	@override String get generate => 'यात्रा योजना बनाओ';
	@override String get generating => 'तोर सही यात्रा योजना बन रहल हे...';
	@override String get regenerate => 'फिर से बनाओ';
	@override String get save_plan => 'योजना बचाओ';
	@override String get step_of => 'चरण {current} के {total}';
	@override String get select_dates => 'अपन यात्रा तारीख चुनो';
	@override String get choose_interests => 'अपन रुचि चुनो';
	@override String get set_budget => 'अपन बजट सेट करो आ देखो';
	@override String get select_travel_dates => 'अपन यात्रा तारीख चुनो';
	@override String get choose_when => 'चुनो कब यात्रा करना चाहो हे';
	@override String get start_date => 'शुरू तारीख';
	@override String get end_date => 'खत्म तारीख';
	@override String get select_start_date => 'शुरू तारीख चुनो';
	@override String get select_end_date => 'खत्म तारीख चुनो';
	@override String get select_interests => 'अपन रुचि चुनो';
	@override String get select_multiple => 'चुनो का करना पसंद हे (बहुत चुनो)';
	@override String get set_your_budget => 'अपन बजट सेट करो';
	@override String get enter_budget => 'यात्रा खातिर अपन अंदाजा बजट डालो';
	@override String get budget_inr => 'बजट (INR)';
	@override String get enter_your_budget => 'अपन बजट डालो';
	@override String get trip_summary => 'यात्रा सारांश';
	@override String get dates => 'तारीख';
	@override String get interests => 'रुचि';
	@override String get budget => 'बजट';
	@override String get add_to_calendar => 'कैलेंडर में जोड़ो';
	@override String get calendar_success => 'यात्रा Google कैलेंडर में जुड़ गेल!';
	@override String get calendar_opened => 'Google कैलेंडर खुल गेल!';
	@override String get select_both_dates => 'दोनों तारीख चुनो।';
	@override String get select_one_interest => 'कम से कम एक रुचि चुनो।';
	@override String get add_manually => 'Google कैलेंडर में खुद जोड़ो';
	@override String get add_manually_desc => 'इवेंट खुद जोड़ो';
	@override String get open_calendar => 'Google कैलेंडर ऐप खोलो या calendar.google.com पर जाओ';
	@override String get click_create => 'नया इवेंट बनावे खातिर "+" पर क्लिक करो';
	@override String get use_details => 'ई विवरण इस्तेमाल करो';
	@override String get event_copied => 'इवेंट विवरण कॉपी हो गेल!';
}

// Path: vendor
class _StringsVendorNgp extends _StringsVendorEn {
	_StringsVendorNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get enter_name => 'अपन पूरा नाम डालो';
	@override String get enter_phone => 'अपन फोन नंबर डालो';
	@override String get enter_email => 'अपन ईमेल पता डालो';
	@override String get category_artisan => 'कारीगर';
	@override String get category_homestay => 'होमस्टे';
	@override String get category_food => 'खाना वाला';
	@override String get category_guide => 'संस्कृति गाइड';
}

// Path: onboarding
class _StringsOnboardingNgp extends _StringsOnboardingEn {
	_StringsOnboardingNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get your_interests => 'तोर रुचि';
	@override String get what_do_you_love => 'तोके का पसंद हे?';
	@override String get select_few_interests => 'अपन अनुभव बढ़िया बनावे खातिर कुछ रुचि चुनो।';
	@override String get interest_nature => 'प्रकृति';
	@override String get interest_culture => 'संस्कृति';
	@override String get interest_adventure => 'रोमांच';
	@override String get interest_spiritual => 'आध्यात्मिक';
	@override String get interest_wildlife => 'जंगली जानवर';
	@override String get interest_food => 'खाना';
	@override String get interest_history => 'इतिहास';
	@override String get interest_trekking => 'ट्रेकिंग';
	@override String get find_guides => 'माहिर गाइड खोजो';
	@override String get connect_guides => 'अपन अनुभव खातिर सत्यापित स्थानीय गाइड से जुड़ो।';
	@override String get stay_safe => 'सुरक्षित रहो';
	@override String get safety_features => 'बिना चिंता यात्रा खातिर SOS आ सुरक्षा सुविधा।';
	@override String get discover_culture => 'संस्कृति खोजो';
	@override String get immerse_heritage => 'आदिवासी विरासत आ त्योहार में डूबो।';
}

// Path: guides
class _StringsGuidesNgp extends _StringsGuidesEn {
	_StringsGuidesNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get find_guide => 'गाइड खोजो';
	@override String get no_guides_match => 'तोर फ़िल्टर से कोई गाइड नइ मिलल';
	@override String get per_hour => '/घंटा';
	@override String get years_exp => 'साल अनुभव';
	@override String get contact_guide => 'गाइड से संपर्क करो';
	@override String get filter_guides => 'गाइड फ़िल्टर करो';
	@override String get min_rating => 'कम से कम रेटिंग';
	@override String get max_price => 'प्रति घंटा ज्यादा दाम';
	@override String get apply_filters => 'फ़िल्टर लागू करो';
	@override String get about => 'बारे में';
	@override String get certifications => 'प्रमाणपत्र';
	@override String get book_a_guide => 'गाइड बुक करो';
	@override String get select_date => 'तारीख चुनो';
	@override String get select_time => 'समय चुनो';
	@override String get no_date_selected => 'कोई तारीख नइ चुनल';
	@override String get no_time_selected => 'कोई समय नइ चुनल';
	@override String get duration_hours => 'समय (घंटा)';
	@override String get total_price => 'कुल दाम';
	@override String get confirm_booking => 'बुकिंग पक्का करो';
	@override String get booking_confirmed => 'बुकिंग पक्का हो गेल!';
	@override String get booking_success => '{name} के साथ तोर बुकिंग पक्का हो गेल!';
	@override String get confirmation_sent => 'तोके अपन ईमेल आ फोन पर पुष्टि मिली।';
}

// Path: category_grid
class _StringsCategoryGridNgp extends _StringsCategoryGridEn {
	_StringsCategoryGridNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get all_destinations => 'सब जगह';
	@override String get food_cuisine => 'खाना आ व्यंजन';
	@override String get stays_hotels => 'रहना आ होटल';
	@override String get no_destinations => 'कोई जगह नइ मिलल';
	@override String get search_destinations => 'जगह खोजो...';
	@override String get destinations_found => '{count} जगह मिलल';
	@override String get no_results_for => '"{query}" खातिर कुछ नइ मिलल';
	@override String get try_different => 'दोसर खोज करो';
	@override String get error_prefix => 'गड़बड़ी:';
}

// Path: interests_list
class _StringsInterestsListNgp extends _StringsInterestsListEn {
	_StringsInterestsListNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get adventure => 'रोमांच';
	@override String get cultural => 'सांस्कृतिक';
	@override String get nature_wildlife => 'प्रकृति आ जंगली जानवर';
	@override String get historical => 'ऐतिहासिक';
	@override String get food_cuisine => 'खाना आ व्यंजन';
	@override String get beach_relaxation => 'समुद्र तट आ आराम';
	@override String get mountain_trekking => 'पहाड़ ट्रेकिंग';
	@override String get spiritual => 'आध्यात्मिक';
	@override String get shopping => 'खरीदारी';
	@override String get nightlife => 'नाइटलाइफ';
	@override String get photography => 'फोटोग्राफी';
	@override String get architecture => 'वास्तुकला';
}

// Path: common.bottom_nav
class _StringsCommonBottomNavNgp extends _StringsCommonBottomNavEn {
	_StringsCommonBottomNavNgp._(_StringsNgp root) : this._root = root, super._(root);

	@override final _StringsNgp _root; // ignore: unused_field

	// Translations
	@override String get home => 'घर';
	@override String get map => 'नक्शा';
	@override String get explore => 'घुमो';
	@override String get dashboard => 'डैशबोर्ड';
	@override String get emergency => 'आपातकालीन';
	@override String get profile => 'प्रोफाइल';
	@override String get listing => 'लिस्टिंग';
	@override String get orders => 'ऑर्डर';
	@override String get marketplace => 'बाजार';
	@override String get chat => 'बात-चीत';
}

// Path: <root>
class _StringsSat extends Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsSat.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.sat,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super.build(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <sat>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	@override late final _StringsSat _root = this; // ignore: unused_field

	// Translations
	@override late final _StringsLoginSat login = _StringsLoginSat._(_root);
	@override late final _StringsHomeSat home = _StringsHomeSat._(_root);
	@override late final _StringsMapSat map = _StringsMapSat._(_root);
	@override late final _StringsExploreSat explore = _StringsExploreSat._(_root);
	@override late final _StringsDashboardSat dashboard = _StringsDashboardSat._(_root);
	@override late final _StringsEmergencySat emergency = _StringsEmergencySat._(_root);
	@override late final _StringsProfileSat profile = _StringsProfileSat._(_root);
	@override late final _StringsCommonSat common = _StringsCommonSat._(_root);
	@override late final _StringsDestinationSat destination = _StringsDestinationSat._(_root);
	@override late final _StringsItinerarySat itinerary = _StringsItinerarySat._(_root);
	@override late final _StringsStayFoodSat stay_food = _StringsStayFoodSat._(_root);
	@override late final _StringsMarketplaceSat marketplace = _StringsMarketplaceSat._(_root);
	@override late final _StringsChatSat chat = _StringsChatSat._(_root);
	@override late final _StringsBookmarksSat bookmarks = _StringsBookmarksSat._(_root);
	@override late final _StringsDialogsSat dialogs = _StringsDialogsSat._(_root);
	@override late final _StringsWeatherSat weather = _StringsWeatherSat._(_root);
	@override late final _StringsErrorsSat errors = _StringsErrorsSat._(_root);
	@override late final _StringsActionsSat actions = _StringsActionsSat._(_root);
	@override late final _StringsAiPlannerSat ai_planner = _StringsAiPlannerSat._(_root);
	@override late final _StringsVendorSat vendor = _StringsVendorSat._(_root);
	@override late final _StringsOnboardingSat onboarding = _StringsOnboardingSat._(_root);
	@override late final _StringsGuidesSat guides = _StringsGuidesSat._(_root);
	@override late final _StringsCategoryGridSat category_grid = _StringsCategoryGridSat._(_root);
	@override late final _StringsInterestsListSat interests_list = _StringsInterestsListSat._(_root);
}

// Path: login
class _StringsLoginSat extends _StringsLoginEn {
	_StringsLoginSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get title => 'लॉगिन';
	@override String get mobile => 'मोबाइल नंबर टिकाक';
	@override String get email => 'ई-मेल ठिकाना';
	@override String get password => 'पासवर्ड';
	@override String get forgot_password => 'पासवर्ड हाराओ आकाना ?';
	@override String get login_button => 'लॉगिन';
	@override String get signup_prompt => 'आमाक खाता बानुक आ?';
	@override String get signup_cta => 'साइन अप';
	@override String get role_prompt => 'आगे सेन लागित आमाक काम बाछाव';
	@override String get tourist => 'घुमाक मानवा';
	@override String get vendor => 'बेपारी';
	@override String get welcome_header => 'सुस्वागतम...';
	@override String get dept_header => 'झारखंड घुमाक विभाग';
	@override String get language => 'रोड़';
	@override String get enter_credentials => 'दाया करे आमाक ईमेल आर पासवर्ड टिकाक';
	@override String get login_error => 'लॉगिन रे भुल होय आकाना';
	@override String get invalid_credentials => 'भुल ईमेल नाहाक पासवर्ड';
	@override String get too_many_attempts => 'बाड़ती बार कोसिस होय गेया। तायोम फिर कोसिस करा';
}

// Path: home
class _StringsHomeSat extends _StringsHomeEn {
	_StringsHomeSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get welcome => 'सहयात्री रे आमाक सुस्वागतम';
	@override String get greeting => 'सहयात्री';
	@override String get guest => 'पाहुना';
	@override String get explore_title => 'झारखंड घुमाक';
	@override String get explore_subtitle => 'AI-संचालित डिजिटल घुमाक';
	@override String get explore_cta => 'नित घुमाक';
	@override String get current_temp => 'नितोक तापमान';
	@override String get aqi => 'हावा गुणवत्ता';
	@override String get destinations => 'ठाइं';
	@override String get see_all => 'जोतो नेल';
	@override String get category_nature => 'जंगल';
	@override String get category_cultural => 'संस्कृति';
	@override String get category_adventure => 'रोमांच';
	@override String get category_food => 'जोम';
	@override String get arvr_title => 'AR/VR अनुभव\nवर्चुअल झारखंड रे हिजुक';
	@override String get arvr_cta => '360° नेल';
	@override String get upcoming_events => 'हिजुक वाला कार्यक्रम';
	@override String get sos => 'SOS';
}

// Path: map
class _StringsMapSat extends _StringsMapEn {
	_StringsMapSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get title => 'सहयात्री नक्शा';
	@override String get search_hint => 'ठाइं सेंदरा...';
	@override String get error_location_denied => 'ठाइं बाड़ बाय';
	@override String get tooltip_current_location => 'नितोक ठाइं रे सेन';
}

// Path: explore
class _StringsExploreSat extends _StringsExploreEn {
	_StringsExploreSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get appbar_title => 'झारखंड घुमाक';
	@override String get search_hint => 'ठाइं सेंदरा';
	@override String get popular => 'नामी ठाइं';
	@override String get quick_links => 'जालदी लिंक';
	@override String get quick_map => 'नक्शा';
	@override String get quick_hotels => 'होटल';
	@override String get quick_transport => 'यातायात';
	@override String get quick_events => 'कार्यक्रम';
	@override String get quick_services => 'सेवा';
	@override String get quick_saved => 'बाचाव आकाना';
	@override String get categories => 'भाग';
	@override String get category_all => 'जोतो';
	@override String get category_temples => 'थान';
	@override String get category_waterfalls => 'दाक झरना';
	@override String get category_hills => 'बुरु';
	@override String get category_wildlife => 'जंगली जानवार';
	@override String get category_museums => 'संग्रहालय';
	@override String get no_results => 'कोय ठाइं बाड़ बाय';
	@override String get try_different => 'आर सेंदरा करा';
	@override String get recommended => 'सिफारिस आकाना';
	@override String get card_betla_sub => 'बाघ आर जंगली जानवार लागित नामी राष्ट्रीय उद्यान';
	@override String get card_rajrappa_sub => 'दामोदर गाड़ा तीर रे पुरान शक्ति पीठ';
}

// Path: dashboard
class _StringsDashboardSat extends _StringsDashboardEn {
	_StringsDashboardSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get title => 'डैशबोर्ड';
	@override String get welcome_back => 'फिर सुस्वागतम';
	@override String get profile_completion => 'प्रोफाइल पूरा';
	@override String get complete_profile => 'बढ़िया सिफारिस लागित प्रोफाइल पूरा करा';
	@override String get edit_profile => 'प्रोफाइल बदला';
	@override String get stats => 'आंकड़ा';
	@override String get total_listings => 'जोतो लिस्टिंग';
	@override String get total_sales => 'जोतो बिक्री';
	@override String get active_listings => 'चालू लिस्टिंग';
	@override String get pending_orders => 'बाकी ऑर्डर';
	@override String get average_rating => 'औसत रेटिंग';
	@override String get active_bookings => 'चालू बुकिंग';
	@override String get monthly_revenue => 'चांदो रे कमाई';
	@override String get revenue_this_month => 'नोवा चांदो रे कमाई';
	@override String get last_updated => 'आखिर अपडेट';
	@override String get performance => 'प्रदर्शन';
	@override String get view_analytics => 'एनालिटिक्स नेल';
	@override String get order_completion_rate => 'ऑर्डर पूरा होवाक दर';
	@override String get week_1 => 'हाप्ता 1';
	@override String get week_2 => 'हाप्ता 2';
	@override String get week_3 => 'हाप्ता 3';
	@override String get week_4 => 'हाप्ता 4';
	@override String get quick_actions => 'जालदी काम';
	@override String get add_listing => 'लिस्टिंग मेसा';
	@override String get manage_bookings => 'बुकिंग संभाला';
	@override String get promote_business => 'बेपार बाड़हाव';
	@override String get view_reviews => 'समीक्षा नेल';
	@override String get recent_activity => 'नावा गतिविधि';
	@override String get recent_bookings => 'नावा बुकिंग';
	@override String get recent_reviews => 'नावा समीक्षा';
	@override String get no_recent_activity => 'कोय नावा गतिविधि बानुक आ';
	@override String get notifications => 'खबर';
	@override String get view_all => 'जोतो नेल';
	@override String get mark_all_read => 'जोतो पढ़ल मार्क करा';
	@override String get no_notifications => 'कोय नावा खबर बानुक आ';
}

// Path: emergency
class _StringsEmergencySat extends _StringsEmergencyEn {
	_StringsEmergencySat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get title => 'आपातकालीन सेवा';
	@override String get subtitle => 'मुसीबत रे जालदी गोड़ो ला';
	@override String get header => 'आपातकालीन सेवा';
	@override String get subheader => 'मुसीबत रे जालदी गोड़ो ला';
	@override String get call_services => 'आपातकालीन सेवा रे फोन करा';
	@override String get notify_contacts => 'आपातकालीन संपर्क के खबर दा';
	@override String get contacts_header => 'आपातकालीन संपर्क';
	@override String get police => 'पुलिस';
	@override String get medical => 'दाक्तर';
	@override String get fire_department => 'सेंगेल बुझाव विभाग';
	@override String get ambulance_services => 'एम्बुलेंस सेवा';
	@override String get disaster_management => 'आपदा प्रबंधन';
	@override String get ambulance => 'एम्बुलेंस';
	@override String get fire => 'फायर ब्रिगेड';
	@override String get hospital => 'दाक्तर खाना';
	@override String get tourist_police => 'घुमाक पुलिस';
	@override String get helpline => 'हेल्पलाइन';
	@override String get women_helpline => 'कुड़ी हेल्पलाइन';
	@override String get child_helpline => 'गिदरा हेल्पलाइन';
	@override String get disaster => 'आपदा प्रबंधन';
	@override String get emergency_contacts => 'आपातकालीन संपर्क';
	@override String get tourist_helpline => 'घुमाक हेल्पलाइन';
	@override String get personal_contacts => 'आपनार संपर्क';
	@override String get call_now => 'नित फोन करा';
	@override String get important_note => 'जरूरी कथा';
	@override String get emergency_note => 'मुसीबत रे तुरंत गोड़ो लागित 112 डायल करा';
}

// Path: profile
class _StringsProfileSat extends _StringsProfileEn {
	_StringsProfileSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रोफाइल';
	@override String get edit_profile => 'प्रोफाइल बदला';
	@override String get personal_info => 'आपनार जानकारी';
	@override String get full_name => 'पूरा नुतुम';
	@override String get email => 'ईमेल';
	@override String get phone => 'फोन';
	@override String get date_of_birth => 'जानाम तारीख';
	@override String get gender => 'लिंग';
	@override String get nationality => 'राष्ट्रीयता';
	@override String get address => 'ठिकाना';
	@override String get account => 'खाता';
	@override String get country => 'दिसोम';
	@override String get joined => 'मेल आकाना';
	@override String get preferences => 'पसंद';
	@override String get language => 'रोड़';
	@override String get currency => 'टाका';
	@override String get notifications => 'खबर';
	@override String get email_notifications => 'ईमेल खबर';
	@override String get push_notifications => 'पुश खबर';
	@override String get security => 'सुरक्षा';
	@override String get change_password => 'पासवर्ड बदला';
	@override String get two_factor_auth => 'दो-कारक प्रमाणीकरण';
	@override String get privacy_settings => 'गोपनीयता सेटिंग';
	@override String get account_settings => 'खाता सेटिंग';
	@override String get logout => 'लॉगआउट';
	@override String get sign_out => 'साइन आउट';
	@override String get delete_account => 'खाता मेटाव';
	@override String get save_changes => 'बदलाव बाचाव';
	@override String get cancel => 'बंद करा';
	@override String get empty => 'कोय डेटा बानुक आ';
	@override String get settings_edit_profile => 'प्रोफाइल बदला';
	@override String get settings_change_password => 'पासवर्ड बदला';
	@override String get settings_notifications => 'खबर';
	@override String get settings_about => 'बारे रे';
	@override String get male => 'कोड़ा';
	@override String get female => 'कुड़ी';
	@override String get other => 'आर';
	@override String get prefer_not_to_say => 'बाय उदुक मन';
}

// Path: common
class _StringsCommonSat extends _StringsCommonEn {
	_StringsCommonSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get ok => 'ठीक आ';
	@override String get cancel => 'बंद करा';
	@override String get yes => 'हां';
	@override String get no => 'बाय';
	@override String get save => 'बाचाव';
	@override String get delete => 'मेटाव';
	@override String get edit => 'बदला';
	@override String get add => 'मेसा';
	@override String get search => 'सेंदरा';
	@override String get filter => 'छांटा';
	@override String get sort => 'क्रम करा';
	@override String get refresh => 'रिफ्रेश करा';
	@override String get loading => 'लोड होय आकाना...';
	@override String get error => 'भुल';
	@override String get success => 'सफल';
	@override String get warning => 'चेतावनी';
	@override String get info => 'जानकारी';
	@override String get close => 'बंद करा';
	@override String get back => 'पाछे';
	@override String get next => 'आगे';
	@override String get previous => 'पहिले';
	@override String get submit => 'जमा करा';
	@override String get retry => 'फिर कोसिस करा';
	@override String get skip => 'छोड़ा';
	@override String get continue_action => 'जारी राखा';
	@override String get finish => 'खतम करा';
	@override String get home => 'ओड़ाक';
	@override String get settings => 'सेटिंग';
	@override String get profile => 'प्रोफाइल';
	@override String get help => 'गोड़ो';
	@override String get about => 'बारे रे';
	@override String get feedback => 'फीडबैक';
	@override String get rate_us => 'रेट करा';
	@override String get share => 'हाटिंग करा';
	@override String get logout => 'लॉगआउट';
	@override String get login => 'लॉगिन';
	@override String get register => 'रजिस्टर करा';
	@override String get welcome => 'सुस्वागतम';
	@override String get goodbye => 'जोहार';
	@override String get thank_you => 'सरहाव';
	@override String get please_wait => 'दाया करे रुका...';
	@override String get no_internet => 'इंटरनेट बानुक आ';
	@override String get server_error => 'सर्वर रे भुल। फिर कोसिस करा।';
	@override String get something_went_wrong => 'किछु भुल होय गेया';
	@override String get try_again => 'फिर कोसिस करा';
	@override late final _StringsCommonBottomNavSat bottom_nav = _StringsCommonBottomNavSat._(_root);
}

// Path: destination
class _StringsDestinationSat extends _StringsDestinationEn {
	_StringsDestinationSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get about => 'बारे रे';
	@override String get opening_hours => 'खुलाक समय';
	@override String get open_24_7 => '24/7 खुला आ';
	@override String get entry_fee => 'प्रवेश शुल्क';
	@override String get free_entry => 'मुफ्त प्रवेश';
	@override String get adult => 'बड़का';
	@override String get child => 'गिदरा';
	@override String get foreigner => 'विदेशी';
	@override String get id_required => 'पहचान पत्र लागाक';
	@override String get id_proof_required => 'पहचान प्रमाण लागाक';
	@override String get id_proof_note => 'प्रवेश लागिद सरकारी पहचान पत्र आना';
	@override String get location_details => 'ठाइं बारे रे';
	@override String get address => 'ठिकाना';
	@override String get coordinates => 'निर्देशांक';
	@override String get map => 'नक्शा';
	@override String get get_directions => 'रास्ता नेल';
	@override String get add_to_trip => 'घुमाक रे मेसा';
	@override String get reviews => 'समीक्षा';
	@override String get write_review => 'समीक्षा लिखा';
	@override String get your_rating => 'आम रेटिंग';
	@override String get review_placeholder => 'आम अनुभव उदुक...';
	@override String get submit_review => 'समीक्षा जमा करा';
	@override String get update_review => 'समीक्षा अपडेट करा';
	@override String get no_reviews => 'नितोक कोय समीक्षा बानुक आ';
	@override String get be_first_review => 'पहिला समीक्षा लिखा!';
	@override String get helpful => 'गोड़ोवाला';
	@override String get report => 'रिपोर्ट करा';
	@override String get edit_review => 'चेत रे आम समीक्षा बदला';
	@override String get select_rating => 'रेटिंग बाछाव';
	@override String get review_submitted => 'समीक्षा जमा होय गेया!';
	@override String get review_updated => 'समीक्षा अपडेट होय गेया!';
}

// Path: itinerary
class _StringsItinerarySat extends _StringsItineraryEn {
	_StringsItinerarySat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get title => 'आम घुमाक योजना';
	@override String get add_activity => 'काम मेसा';
	@override String get edit_activity => 'काम बदला';
	@override String get delete_activity => 'काम मेटाव';
	@override String get day => 'दिन';
	@override String get morning => 'सेता';
	@override String get afternoon => 'तिकिन';
	@override String get evening => 'आयुब';
	@override String get night => 'नीदा';
	@override String get duration => 'समय';
	@override String get notes => 'नोट';
	@override String get save_itinerary => 'योजना बाचाव';
	@override String get share_itinerary => 'योजना हाटिंग करा';
	@override String get download_pdf => 'PDF डाउनलोड करा';
	@override String get add_to_calendar => 'कैलेंडर रे मेसा';
	@override String get opening_calendar => 'Google कैलेंडर खुलाक आकाना...';
	@override String get feature_coming_soon => 'सुविधा जालदी हिजुक आकाना';
}

// Path: stay_food
class _StringsStayFoodSat extends _StringsStayFoodEn {
	_StringsStayFoodSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get title => 'थिराक आर जोम';
	@override String get hotels => 'होटल';
	@override String get restaurants => 'रेस्तरां';
	@override String get homestays => 'होमस्टे';
	@override String get resorts => 'रिसॉर्ट';
	@override String get no_items => 'किछु बाड़ बाय';
	@override String get book_now => 'नित बुक करा';
	@override String get view_details => 'विवरण नेल';
	@override String get price_per_night => 'नीदा रे';
	@override String get opening_booking => 'बुकिंग पेज खुलाक आकाना...';
}

// Path: marketplace
class _StringsMarketplaceSat extends _StringsMarketplaceEn {
	_StringsMarketplaceSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get title => 'झारखंड घुमाक हाट';
	@override String get handicrafts => 'हस्तशिल्प';
	@override String get souvenirs => 'यादगार';
	@override String get local_products => 'आपनार सामान';
	@override String get add_to_cart => 'कार्ट रे मेसा';
	@override String get cart_coming_soon => 'कार्ट जालदी हिजुक आकाना!';
	@override String get buy_now => 'नित किना';
	@override String get price => 'दाम';
}

// Path: chat
class _StringsChatSat extends _StringsChatEn {
	_StringsChatSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get title => 'AI गोड़ोवाला';
	@override String get type_message => 'संदेश लिखा...';
	@override String get send => 'पाठाव';
	@override String get view_fullscreen => 'पूरा स्क्रीन नेल आर बाचाव';
	@override String get clear_chat => 'चैट साफ करा';
	@override String get ai_thinking => 'AI सोचाक आकाना...';
}

// Path: bookmarks
class _StringsBookmarksSat extends _StringsBookmarksEn {
	_StringsBookmarksSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get title => 'बुकमार्क आकाना घुमाक';
	@override String get remove_bookmark => 'बुकमार्क मेटाव?';
	@override String get remove_confirm => 'नोवा घुमाक बुकमार्क रेन मेटाव होय जाय।';
	@override String get remove => 'मेटाव';
	@override String get bookmark_removed => 'बुकमार्क मेटाव होय गेया';
}

// Path: dialogs
class _StringsDialogsSat extends _StringsDialogsEn {
	_StringsDialogsSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get exit_app => 'ऐप रेन बाहिर सेन?';
	@override String get exit_confirm => 'आम ऐप रेन बाहिर सेन मन आ?';
	@override String get select_language => 'रोड़ बाछाव';
	@override String get confirm => 'पक्का करा';
	@override String get are_you_sure => 'आम पक्का आ?';
}

// Path: weather
class _StringsWeatherSat extends _StringsWeatherEn {
	_StringsWeatherSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get current_temp => 'नितोक तापमान';
	@override String get feels_like => 'लागाक आकाना';
	@override String get humidity => 'नमी';
	@override String get wind_speed => 'हावा गति';
	@override String get weather_unavailable => 'मौसम डेटा बानुक आ';
}

// Path: errors
class _StringsErrorsSat extends _StringsErrorsEn {
	_StringsErrorsSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get load_failed => 'लोड बाय होय पारल';
	@override String get network_error => 'नेटवर्क भुल';
	@override String get try_again => 'फिर कोसिस करा';
	@override String get could_not_launch => 'खोला बाय होय पारल';
	@override String get error_launching => 'लिंक खोला रे भुल';
}

// Path: actions
class _StringsActionsSat extends _StringsActionsEn {
	_StringsActionsSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get view => 'नेल';
	@override String get view_all => 'जोतो नेल';
	@override String get see_all => 'जोतो नेल';
	@override String get retry => 'फिर कोसिस करा';
	@override String get refresh => 'रिफ्रेश करा';
	@override String get share => 'हाटिंग करा';
	@override String get save => 'बाचाव';
	@override String get cancel => 'बंद करा';
	@override String get confirm => 'पक्का करा';
	@override String get done => 'होय गेया';
	@override String get apply => 'लागाव';
	@override String get clear => 'साफ करा';
	@override String get register => 'रजिस्टर करा';
	@override String get continue_btn => 'जारी राखा';
	@override String get next => 'आगे';
	@override String get previous => 'पहिले';
	@override String get get_started => 'सुरु करा';
	@override String get close => 'बंद करा';
	@override String get copy_details => 'विवरण कॉपी करा';
}

// Path: ai_planner
class _StringsAiPlannerSat extends _StringsAiPlannerEn {
	_StringsAiPlannerSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get title => 'AI घुमाक योजनाकार';
	@override String get describe_trip => 'आम मनपसंद घुमाक उदुक';
	@override String get trip_placeholder => 'जेलेका, आइंज 3 दिन रे दाक झरना आर थान घुमाक मन...';
	@override String get generate => 'घुमाक योजना बानाव';
	@override String get generating => 'आम ठीक घुमाक योजना बानाक आकाना...';
	@override String get regenerate => 'फिर बानाव';
	@override String get save_plan => 'योजना बाचाव';
	@override String get step_of => 'चरण {current} रे {total}';
	@override String get select_dates => 'आम घुमाक तारीख बाछाव';
	@override String get choose_interests => 'आम पसंद बाछाव';
	@override String get set_budget => 'आम बजट सेट करा आर नेल';
	@override String get select_travel_dates => 'आम घुमाक तारीख बाछाव';
	@override String get choose_when => 'बाछाव ओकते घुमाक मन';
	@override String get start_date => 'सुरु तारीख';
	@override String get end_date => 'खतम तारीख';
	@override String get select_start_date => 'सुरु तारीख बाछाव';
	@override String get select_end_date => 'खतम तारीख बाछाव';
	@override String get select_interests => 'आम पसंद बाछाव';
	@override String get select_multiple => 'बाछाव चिका करा मन (बाड़ती बाछाव)';
	@override String get set_your_budget => 'आम बजट सेट करा';
	@override String get enter_budget => 'घुमाक लागिद आम अंदाजा बजट टिकाक';
	@override String get budget_inr => 'बजट (INR)';
	@override String get enter_your_budget => 'आम बजट टिकाक';
	@override String get trip_summary => 'घुमाक सारांश';
	@override String get dates => 'तारीख';
	@override String get interests => 'पसंद';
	@override String get budget => 'बजट';
	@override String get add_to_calendar => 'कैलेंडर रे मेसा';
	@override String get calendar_success => 'घुमाक Google कैलेंडर रे मेसा होय गेया!';
	@override String get calendar_opened => 'Google कैलेंडर खुला होय गेया!';
	@override String get select_both_dates => 'बार तारीख बाछाव।';
	@override String get select_one_interest => 'कम रे कम मित पसंद बाछाव।';
	@override String get add_manually => 'Google कैलेंडर रे आपे मेसा';
	@override String get add_manually_desc => 'इवेंट आपे मेसा';
	@override String get open_calendar => 'Google कैलेंडर ऐप खोला नाहाक calendar.google.com रे सेन';
	@override String get click_create => 'नावा इवेंट बानाव लागिद "+" रे क्लिक करा';
	@override String get use_details => 'नोवा विवरण इस्तेमाल करा';
	@override String get event_copied => 'इवेंट विवरण कॉपी होय गेया!';
}

// Path: vendor
class _StringsVendorSat extends _StringsVendorEn {
	_StringsVendorSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get enter_name => 'आम पूरा नुतुम टिकाक';
	@override String get enter_phone => 'आम फोन नंबर टिकाक';
	@override String get enter_email => 'आम ईमेल ठिकाना टिकाक';
	@override String get category_artisan => 'कारीगर';
	@override String get category_homestay => 'होमस्टे';
	@override String get category_food => 'जोम वाला';
	@override String get category_guide => 'संस्कृति गाइड';
}

// Path: onboarding
class _StringsOnboardingSat extends _StringsOnboardingEn {
	_StringsOnboardingSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get your_interests => 'आम पसंद';
	@override String get what_do_you_love => 'आम चिका मन?';
	@override String get select_few_interests => 'आम अनुभव बढ़िया बानाव लागिद किछु पसंद बाछाव।';
	@override String get interest_nature => 'जंगल';
	@override String get interest_culture => 'संस्कृति';
	@override String get interest_adventure => 'रोमांच';
	@override String get interest_spiritual => 'आध्यात्मिक';
	@override String get interest_wildlife => 'बिर जानवार';
	@override String get interest_food => 'जोम';
	@override String get interest_history => 'इतिहास';
	@override String get interest_trekking => 'ट्रेकिंग';
	@override String get find_guides => 'माहिर गाइड सेंदरा';
	@override String get connect_guides => 'आम अनुभव लागिद सत्यापित आपनार गाइड संगे मेल।';
	@override String get stay_safe => 'सुरक्षित थिरा';
	@override String get safety_features => 'बिना चिंता घुमाक लागिद SOS आर सुरक्षा सुविधा।';
	@override String get discover_culture => 'संस्कृति सेंदरा';
	@override String get immerse_heritage => 'आदिवासी विरासत आर परब रे डूबा।';
}

// Path: guides
class _StringsGuidesSat extends _StringsGuidesEn {
	_StringsGuidesSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get find_guide => 'गाइड सेंदरा';
	@override String get no_guides_match => 'आम फ़िल्टर रेन कोय गाइड बाड़ बाय';
	@override String get per_hour => '/घंटा';
	@override String get years_exp => 'सेरमा अनुभव';
	@override String get contact_guide => 'गाइड संगे संपर्क करा';
	@override String get filter_guides => 'गाइड फ़िल्टर करा';
	@override String get min_rating => 'कम रे कम रेटिंग';
	@override String get max_price => 'घंटा रे बाड़ती दाम';
	@override String get apply_filters => 'फ़िल्टर लागाव';
	@override String get about => 'बारे रे';
	@override String get certifications => 'प्रमाणपत्र';
	@override String get book_a_guide => 'गाइड बुक करा';
	@override String get select_date => 'तारीख बाछाव';
	@override String get select_time => 'समय बाछाव';
	@override String get no_date_selected => 'कोय तारीख बाछाव बाय';
	@override String get no_time_selected => 'कोय समय बाछाव बाय';
	@override String get duration_hours => 'समय (घंटा)';
	@override String get total_price => 'जोतो दाम';
	@override String get confirm_booking => 'बुकिंग पक्का करा';
	@override String get booking_confirmed => 'बुकिंग पक्का होय गेया!';
	@override String get booking_success => '{name} संगे आम बुकिंग पक्का होय गेया!';
	@override String get confirmation_sent => 'आम ईमेल आर फोन रे पुष्टि हिजुक।';
}

// Path: category_grid
class _StringsCategoryGridSat extends _StringsCategoryGridEn {
	_StringsCategoryGridSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get all_destinations => 'जोतो ठाइं';
	@override String get food_cuisine => 'जोम आर व्यंजन';
	@override String get stays_hotels => 'थिराक आर होटल';
	@override String get no_destinations => 'कोय ठाइं बाड़ बाय';
	@override String get search_destinations => 'ठाइं सेंदरा...';
	@override String get destinations_found => '{count} ठाइं बाड़ आकाना';
	@override String get no_results_for => '"{query}" लागिद किछु बाड़ बाय';
	@override String get try_different => 'आर सेंदरा करा';
	@override String get error_prefix => 'भुल:';
}

// Path: interests_list
class _StringsInterestsListSat extends _StringsInterestsListEn {
	_StringsInterestsListSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get adventure => 'रोमांच';
	@override String get cultural => 'सांस्कृतिक';
	@override String get nature_wildlife => 'जंगल आर बिर जानवार';
	@override String get historical => 'ऐतिहासिक';
	@override String get food_cuisine => 'जोम आर व्यंजन';
	@override String get beach_relaxation => 'समुद्र तीर आर आराम';
	@override String get mountain_trekking => 'बुरु ट्रेकिंग';
	@override String get spiritual => 'आध्यात्मिक';
	@override String get shopping => 'किना';
	@override String get nightlife => 'नाइटलाइफ';
	@override String get photography => 'फोटोग्राफी';
	@override String get architecture => 'वास्तुकला';
}

// Path: common.bottom_nav
class _StringsCommonBottomNavSat extends _StringsCommonBottomNavEn {
	_StringsCommonBottomNavSat._(_StringsSat root) : this._root = root, super._(root);

	@override final _StringsSat _root; // ignore: unused_field

	// Translations
	@override String get home => 'ओड़ाक';
	@override String get map => 'नक्शा';
	@override String get explore => 'घुमाक';
	@override String get dashboard => 'डैशबोर्ड';
	@override String get emergency => 'आपातकालीन';
	@override String get profile => 'प्रोफाइल';
	@override String get listing => 'लिस्टिंग';
	@override String get orders => 'ऑर्डर';
	@override String get marketplace => 'हाट';
	@override String get chat => 'गालमाराव';
}

/// Flat map(s) containing all translations.
/// Only for edge cases! For simple maps, use the map function of this library.

extension on Translations {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'login.title': return 'Login';
			case 'login.mobile': return 'Enter Mobile Number';
			case 'login.email': return 'E-mail address';
			case 'login.password': return 'Password';
			case 'login.forgot_password': return 'Forget Password ?';
			case 'login.login_button': return 'Login';
			case 'login.signup_prompt': return 'Don\'t have an account?';
			case 'login.signup_cta': return 'Sign up';
			case 'login.role_prompt': return 'Select Your role to continue';
			case 'login.tourist': return 'Tourist';
			case 'login.vendor': return 'Vendor';
			case 'login.welcome_header': return 'Welcome...';
			case 'login.dept_header': return 'Jharkhand Tourism Department';
			case 'login.language': return 'Language';
			case 'login.enter_credentials': return 'Please enter your email and password';
			case 'login.login_error': return 'An error occurred during login';
			case 'login.invalid_credentials': return 'Invalid email or password';
			case 'login.too_many_attempts': return 'Too many login attempts. Please try again later';
			case 'home.welcome': return 'Welcome to SahaYatri';
			case 'home.greeting': return 'Sahayatri';
			case 'home.guest': return 'Guest';
			case 'home.explore_title': return 'Explore Jharkhand';
			case 'home.explore_subtitle': return 'AI-powered digital tourism';
			case 'home.explore_cta': return 'Explore Now';
			case 'home.current_temp': return 'Current temp';
			case 'home.aqi': return 'AQI';
			case 'home.destinations': return 'Destinations';
			case 'home.see_all': return 'See all';
			case 'home.category_nature': return 'Nature';
			case 'home.category_cultural': return 'Cultural';
			case 'home.category_adventure': return 'Adventure';
			case 'home.category_food': return 'Food';
			case 'home.category_spiritual': return 'Spiritual';
			case 'home.category_culture': return 'Culture';
			case 'home.arvr_title': return 'AR/VR Experience\nStep into virtual Jharkhand';
			case 'home.arvr_cta': return '360° VIEW';
			case 'home.upcoming_events': return 'Upcoming Events';
			case 'home.sos': return 'SOS';
			case 'home.recommended_for_you': return 'Recommended for You';
			case 'home.gallery': return 'Gallery';
			case 'home.connect_with_jharkhand': return 'Connect with Jharkhand';
			case 'home.explore_arrow': return 'Explore →';
			case 'home.weather': return 'Weather';
			case 'home.air_quality': return 'Air Quality';
			case 'home.no_destinations': return 'No destinations available';
			case 'home.social_instagram': return 'Instagram';
			case 'home.social_twitter': return 'Twitter';
			case 'home.social_youtube': return 'YouTube';
			case 'home.good_morning': return ({required Object name}) => 'Good morning, ${name}! ☀️';
			case 'home.good_afternoon': return ({required Object name}) => 'Good afternoon, ${name}! 🌤️';
			case 'home.good_evening': return ({required Object name}) => 'Good evening, ${name}! 🌙';
			case 'home.event_sarhul': return 'Sarhul Festival';
			case 'home.event_sarhul_desc': return 'The most popular tribal festival celebrating nature and the Sal tree.';
			case 'home.event_karma': return 'Karma Puja';
			case 'home.event_karma_desc': return 'A festival of nature and harvest, celebrating the Karma tree.';
			case 'map.title': return 'SahaYatri Map';
			case 'map.search_hint': return 'Search places...';
			case 'map.error_location_denied': return 'Could not access location';
			case 'map.tooltip_current_location': return 'Go to Current Location';
			case 'map.all_destinations': return 'All Destinations';
			case 'map.load_failed': return 'Failed to load destinations: {error}';
			case 'explore.appbar_title': return 'Explore Jharkhand';
			case 'explore.search_hint': return 'Search destinations';
			case 'explore.popular': return 'Popular Destinations';
			case 'explore.quick_links': return 'Quick Links';
			case 'explore.quick_map': return 'Map';
			case 'explore.quick_hotels': return 'Hotels';
			case 'explore.quick_transport': return 'Transport';
			case 'explore.quick_events': return 'Events';
			case 'explore.quick_services': return 'Services';
			case 'explore.quick_saved': return 'Saved';
			case 'explore.categories': return 'Categories';
			case 'explore.category_all': return 'All';
			case 'explore.category_temples': return 'Temples';
			case 'explore.category_waterfalls': return 'Waterfalls';
			case 'explore.category_hills': return 'Hills';
			case 'explore.category_wildlife': return 'Wildlife';
			case 'explore.category_museums': return 'Museums';
			case 'explore.no_results': return 'No destinations found';
			case 'explore.try_different': return 'Try a different search';
			case 'explore.recommended': return 'Recommended';
			case 'explore.card_betla_sub': return 'National Park known for tigers and diverse wildlife';
			case 'explore.card_rajrappa_sub': return 'Ancient Shakti Peeth on the banks of Damodar River';
			case 'dashboard.title': return 'Dashboard';
			case 'dashboard.welcome_back': return 'Welcome back';
			case 'dashboard.profile_completion': return 'Profile Completion';
			case 'dashboard.complete_profile': return 'Complete your profile to get better recommendations';
			case 'dashboard.edit_profile': return 'Edit Profile';
			case 'dashboard.stats': return 'Statistics';
			case 'dashboard.total_listings': return 'Total Listings';
			case 'dashboard.total_sales': return 'Total Sales';
			case 'dashboard.active_listings': return 'Active Listings';
			case 'dashboard.pending_orders': return 'Pending Orders';
			case 'dashboard.average_rating': return 'Average Rating';
			case 'dashboard.active_bookings': return 'Active Bookings';
			case 'dashboard.monthly_revenue': return 'Monthly Revenue';
			case 'dashboard.revenue_this_month': return 'Revenue this month';
			case 'dashboard.last_updated': return 'Last updated';
			case 'dashboard.performance': return 'Performance';
			case 'dashboard.view_analytics': return 'View Analytics';
			case 'dashboard.order_completion_rate': return 'Order Completion Rate';
			case 'dashboard.week_1': return 'Week 1';
			case 'dashboard.week_2': return 'Week 2';
			case 'dashboard.week_3': return 'Week 3';
			case 'dashboard.week_4': return 'Week 4';
			case 'dashboard.quick_actions': return 'Quick Actions';
			case 'dashboard.add_listing': return 'Add Listing';
			case 'dashboard.manage_bookings': return 'Manage Bookings';
			case 'dashboard.promote_business': return 'Promote Business';
			case 'dashboard.view_reviews': return 'View Reviews';
			case 'dashboard.recent_activity': return 'Recent Activity';
			case 'dashboard.recent_bookings': return 'Recent Bookings';
			case 'dashboard.recent_reviews': return 'Recent Reviews';
			case 'dashboard.no_recent_activity': return 'No recent activity';
			case 'dashboard.notifications': return 'Notifications';
			case 'dashboard.view_all': return 'View All';
			case 'dashboard.mark_all_read': return 'Mark All as Read';
			case 'dashboard.no_notifications': return 'No new notifications';
			case 'emergency.title': return 'Emergency Services';
			case 'emergency.subtitle': return 'Get help quickly in case of emergency';
			case 'emergency.header': return 'Emergency Services';
			case 'emergency.subheader': return 'Get help quickly in case of emergency';
			case 'emergency.call_services': return 'Call Emergency Services';
			case 'emergency.notify_contacts': return 'Notify Emergency Contacts';
			case 'emergency.contacts_header': return 'Emergency Contacts';
			case 'emergency.police': return 'Police';
			case 'emergency.medical': return 'Medical';
			case 'emergency.fire_department': return 'Fire Department';
			case 'emergency.ambulance_services': return 'Ambulance Services';
			case 'emergency.disaster_management': return 'Disaster Management';
			case 'emergency.ambulance': return 'Ambulance';
			case 'emergency.fire': return 'Fire Brigade';
			case 'emergency.hospital': return 'Hospital';
			case 'emergency.tourist_police': return 'Tourist Police';
			case 'emergency.helpline': return 'Helpline';
			case 'emergency.women_helpline': return 'Women Helpline';
			case 'emergency.child_helpline': return 'Child Helpline';
			case 'emergency.disaster': return 'Disaster Management';
			case 'emergency.emergency_contacts': return 'Emergency Contacts';
			case 'emergency.tourist_helpline': return 'Tourist Helpline';
			case 'emergency.personal_contacts': return 'Personal Contacts';
			case 'emergency.call_now': return 'Call Now';
			case 'emergency.important_note': return 'Important Note';
			case 'emergency.emergency_note': return 'In case of emergency, dial 112 for immediate assistance';
			case 'emergency.contact_picker_soon': return 'Contact picker coming soon!';
			case 'profile.title': return 'Profile';
			case 'profile.edit_profile': return 'Edit Profile';
			case 'profile.personal_info': return 'Personal Information';
			case 'profile.full_name': return 'Full Name';
			case 'profile.email': return 'Email';
			case 'profile.phone': return 'Phone';
			case 'profile.date_of_birth': return 'Date of Birth';
			case 'profile.gender': return 'Gender';
			case 'profile.nationality': return 'Nationality';
			case 'profile.address': return 'Address';
			case 'profile.account': return 'Account';
			case 'profile.country': return 'Country';
			case 'profile.joined': return 'Joined';
			case 'profile.preferences': return 'Preferences';
			case 'profile.language': return 'Language';
			case 'profile.currency': return 'Currency';
			case 'profile.notifications': return 'Notifications';
			case 'profile.email_notifications': return 'Email Notifications';
			case 'profile.push_notifications': return 'Push Notifications';
			case 'profile.security': return 'Security';
			case 'profile.change_password': return 'Change Password';
			case 'profile.two_factor_auth': return 'Two-Factor Authentication';
			case 'profile.privacy_settings': return 'Privacy Settings';
			case 'profile.account_settings': return 'Account Settings';
			case 'profile.logout': return 'Logout';
			case 'profile.sign_out': return 'Sign Out';
			case 'profile.delete_account': return 'Delete Account';
			case 'profile.save_changes': return 'Save Changes';
			case 'profile.cancel': return 'Cancel';
			case 'profile.empty': return 'No data available';
			case 'profile.settings_edit_profile': return 'Edit Profile';
			case 'profile.settings_change_password': return 'Change Password';
			case 'profile.settings_notifications': return 'Notifications';
			case 'profile.settings_about': return 'About';
			case 'profile.male': return 'Male';
			case 'profile.female': return 'Female';
			case 'profile.other': return 'Other';
			case 'profile.prefer_not_to_say': return 'Prefer not to say';
			case 'common.ok': return 'OK';
			case 'common.cancel': return 'Cancel';
			case 'common.yes': return 'Yes';
			case 'common.no': return 'No';
			case 'common.save': return 'Save';
			case 'common.delete': return 'Delete';
			case 'common.edit': return 'Edit';
			case 'common.add': return 'Add';
			case 'common.search': return 'Search';
			case 'common.filter': return 'Filter';
			case 'common.sort': return 'Sort';
			case 'common.refresh': return 'Refresh';
			case 'common.loading': return 'Loading...';
			case 'common.error': return 'Error';
			case 'common.success': return 'Success';
			case 'common.warning': return 'Warning';
			case 'common.info': return 'Information';
			case 'common.close': return 'Close';
			case 'common.back': return 'Back';
			case 'common.next': return 'Next';
			case 'common.previous': return 'Previous';
			case 'common.submit': return 'Submit';
			case 'common.retry': return 'Retry';
			case 'common.skip': return 'Skip';
			case 'common.continue_action': return 'Continue';
			case 'common.finish': return 'Finish';
			case 'common.home': return 'Home';
			case 'common.settings': return 'Settings';
			case 'common.profile': return 'Profile';
			case 'common.help': return 'Help';
			case 'common.about': return 'About';
			case 'common.feedback': return 'Feedback';
			case 'common.rate_us': return 'Rate Us';
			case 'common.share': return 'Share';
			case 'common.logout': return 'Logout';
			case 'common.login': return 'Login';
			case 'common.register': return 'Register';
			case 'common.welcome': return 'Welcome';
			case 'common.goodbye': return 'Goodbye';
			case 'common.thank_you': return 'Thank you';
			case 'common.please_wait': return 'Please wait...';
			case 'common.no_internet': return 'No internet connection';
			case 'common.server_error': return 'Server error. Please try again.';
			case 'common.something_went_wrong': return 'Something went wrong';
			case 'common.try_again': return 'Please try again';
			case 'common.bottom_nav.home': return 'Home';
			case 'common.bottom_nav.map': return 'Map';
			case 'common.bottom_nav.explore': return 'Explore';
			case 'common.bottom_nav.dashboard': return 'Dashboard';
			case 'common.bottom_nav.emergency': return 'Emergency';
			case 'common.bottom_nav.profile': return 'Profile';
			case 'common.bottom_nav.listing': return 'Listing';
			case 'common.bottom_nav.orders': return 'Orders';
			case 'common.bottom_nav.marketplace': return 'Marketplace';
			case 'common.bottom_nav.chat': return 'Chat';
			case 'destination.about': return 'About';
			case 'destination.opening_hours': return 'Opening Hours';
			case 'destination.open_24_7': return 'Open 24/7';
			case 'destination.entry_fee': return 'Entry Fee';
			case 'destination.free_entry': return 'Free Entry';
			case 'destination.adult': return 'Adult';
			case 'destination.child': return 'Child';
			case 'destination.foreigner': return 'Foreigner';
			case 'destination.id_required': return 'ID Required';
			case 'destination.id_proof_required': return 'ID Proof Required';
			case 'destination.id_proof_note': return 'Please carry a valid government ID for entry';
			case 'destination.location_details': return 'Location Details';
			case 'destination.address': return 'Address';
			case 'destination.coordinates': return 'Coordinates';
			case 'destination.map': return 'Map';
			case 'destination.get_directions': return 'Get Directions';
			case 'destination.add_to_trip': return 'Add to Trip';
			case 'destination.reviews': return 'Reviews';
			case 'destination.write_review': return 'Write a Review';
			case 'destination.your_rating': return 'Your Rating';
			case 'destination.review_placeholder': return 'Share your experience...';
			case 'destination.submit_review': return 'Submit Review';
			case 'destination.update_review': return 'Update Review';
			case 'destination.no_reviews': return 'No reviews yet';
			case 'destination.be_first_review': return 'Be the first to review!';
			case 'destination.helpful': return 'Helpful';
			case 'destination.report': return 'Report';
			case 'destination.edit_review': return 'Edit your review above';
			case 'destination.select_rating': return 'Please select a rating';
			case 'destination.review_submitted': return 'Review submitted!';
			case 'destination.review_updated': return 'Review updated!';
			case 'destination.open_in_maps': return 'Open in Maps';
			case 'destination.you': return 'You';
			case 'itinerary.title': return 'Your Itinerary Plan';
			case 'itinerary.add_activity': return 'Add Activity';
			case 'itinerary.edit_activity': return 'Edit Activity';
			case 'itinerary.delete_activity': return 'Delete Activity';
			case 'itinerary.day': return 'Day';
			case 'itinerary.morning': return 'Morning';
			case 'itinerary.afternoon': return 'Afternoon';
			case 'itinerary.evening': return 'Evening';
			case 'itinerary.night': return 'Night';
			case 'itinerary.duration': return 'Duration';
			case 'itinerary.notes': return 'Notes';
			case 'itinerary.save_itinerary': return 'Save Itinerary';
			case 'itinerary.share_itinerary': return 'Share Itinerary';
			case 'itinerary.download_pdf': return 'Download PDF';
			case 'itinerary.add_to_calendar': return 'Add to Calendar';
			case 'itinerary.opening_calendar': return 'Opening Google Calendar...';
			case 'itinerary.feature_coming_soon': return 'Feature coming soon';
			case 'itinerary.select_dates_first': return 'Please select your travel dates first.';
			case 'itinerary.trip_added_success': return 'Trip added to Google Calendar successfully!';
			case 'itinerary.calendar_opened_success': return 'Google Calendar opened successfully!';
			case 'itinerary.add_manually_title': return 'Add to Google Calendar Manually';
			case 'itinerary.add_manually_step1': return '1. Open Google Calendar app or go to calendar.google.com';
			case 'itinerary.add_manually_step2': return '2. Click on "+" to create new event';
			case 'itinerary.add_manually_step3': return '3. Use these details:';
			case 'itinerary.event_title': return 'Title: Sahayatri Trip - Jharkhand Adventure';
			case 'itinerary.event_location': return 'Location: Jharkhand, India';
			case 'itinerary.event_copied': return 'Event details copied to clipboard!';
			case 'itinerary.pdf_saved': return 'PDF saved and ready to share!';
			case 'itinerary.pdf_error': return 'Could not create PDF. Please try again.';
			case 'itinerary.bookmarked_success': return 'Itinerary bookmarked successfully!';
			case 'itinerary.add_coming_soon': return 'Add feature coming soon';
			case 'itinerary.edit_coming_soon': return 'Edit feature coming soon';
			case 'itinerary.adding_to_calendar': return 'Adding activities to Google Calendar...';
			case 'itinerary.all_added_success': return 'All itinerary activities added to Google Calendar successfully!';
			case 'itinerary.some_failed': return '{count} activities could not be added. Please check Google Calendar.';
			case 'itinerary.opening_browser': return 'Opening Google Calendar in browser...';
			case 'itinerary.calendar_error': return 'Could not open Google Calendar. Please add events manually.';
			case 'itinerary.add_manually_warning': return 'Please add the itinerary to Google Calendar manually.';
			case 'itinerary.jharkhand_adventure': return 'Jharkhand Adventure';
			case 'itinerary.sahayatri_travel_plan': return 'Sahayatri Travel Plan';
			case 'itinerary.save_as_pdf': return 'Save as PDF';
			case 'stay_food.title': return 'Stay & Food';
			case 'stay_food.hotels': return 'Hotels';
			case 'stay_food.restaurants': return 'Restaurants';
			case 'stay_food.homestays': return 'Homestays';
			case 'stay_food.resorts': return 'Resorts';
			case 'stay_food.no_items': return 'No items found';
			case 'stay_food.book_now': return 'Book Now';
			case 'stay_food.view_details': return 'View Details';
			case 'stay_food.price_per_night': return 'per night';
			case 'stay_food.opening_booking': return 'Opening booking page...';
			case 'marketplace.title': return 'Jharkhand Tourism Marketplace';
			case 'marketplace.handicrafts': return 'Handicrafts';
			case 'marketplace.souvenirs': return 'Souvenirs';
			case 'marketplace.local_products': return 'Local Products';
			case 'marketplace.add_to_cart': return 'Add to Cart';
			case 'marketplace.cart_coming_soon': return 'Cart feature coming soon!';
			case 'marketplace.buy_now': return 'Buy Now';
			case 'marketplace.price': return 'Price';
			case 'marketplace.featured_items': return 'Featured items';
			case 'marketplace.popular_handicrafts': return 'Popular Handicrafts';
			case 'marketplace.view_cart': return 'View Cart';
			case 'marketplace.search_placeholder': return 'Search for handicrafts, events, stay....';
			case 'marketplace.events': return 'Events';
			case 'marketplace.homestays': return 'Homestays';
			case 'marketplace.casting': return 'Casting';
			case 'marketplace.add': return 'ADD';
			case 'marketplace.added_to_cart': return '{name} added to cart!';
			case 'chat.title': return 'AI Assistant';
			case 'chat.type_message': return 'Type your message...';
			case 'chat.send': return 'Send';
			case 'chat.view_fullscreen': return 'View Full Screen & Save';
			case 'chat.clear_chat': return 'Clear Chat';
			case 'chat.ai_thinking': return 'AI is thinking...';
			case 'chat.chatbot_title': return 'Sahayatri ChatBot';
			case 'chat.generated_itinerary': return 'Generated Itinerary';
			case 'chat.ask_placeholder': return 'Ask about Jharkhand tourism...';
			case 'bookmarks.title': return 'Bookmarked Itineraries';
			case 'bookmarks.remove_bookmark': return 'Remove bookmark?';
			case 'bookmarks.remove_confirm': return 'This itinerary will be removed from bookmarks.';
			case 'bookmarks.remove': return 'Remove';
			case 'bookmarks.bookmark_removed': return 'Bookmark removed';
			case 'bookmarks.empty_title': return 'No bookmarked itineraries yet';
			case 'bookmarks.empty_subtitle': return 'Save an itinerary from the planner or chat to see it here.';
			case 'dialogs.exit_app': return 'Exit App?';
			case 'dialogs.exit_confirm': return 'Do you want to exit the app?';
			case 'dialogs.select_language': return 'Select Language';
			case 'dialogs.confirm': return 'Confirm';
			case 'dialogs.are_you_sure': return 'Are you sure?';
			case 'weather.current_temp': return 'Current Temperature';
			case 'weather.feels_like': return 'Feels like';
			case 'weather.humidity': return 'Humidity';
			case 'weather.wind_speed': return 'Wind Speed';
			case 'weather.weather_unavailable': return 'Weather data unavailable';
			case 'errors.load_failed': return 'Failed to load';
			case 'errors.network_error': return 'Network error';
			case 'errors.try_again': return 'Please try again';
			case 'errors.could_not_launch': return 'Could not launch';
			case 'errors.error_launching': return 'Error launching link';
			case 'errors.weather_unavailable': return 'Weather data unavailable: {error}';
			case 'errors.could_not_launch_url': return 'Could not launch {url}';
			case 'errors.error_launching_link': return 'Error launching link: {error}';
			case 'errors.generic_error': return 'Error: {error}';
			case 'actions.view': return 'View';
			case 'actions.view_all': return 'View All';
			case 'actions.see_all': return 'See All';
			case 'actions.retry': return 'Retry';
			case 'actions.refresh': return 'Refresh';
			case 'actions.share': return 'Share';
			case 'actions.save': return 'Save';
			case 'actions.cancel': return 'Cancel';
			case 'actions.confirm': return 'Confirm';
			case 'actions.done': return 'Done';
			case 'actions.apply': return 'Apply';
			case 'actions.clear': return 'Clear';
			case 'actions.register': return 'Register';
			case 'actions.continue_btn': return 'Continue';
			case 'actions.next': return 'Next';
			case 'actions.previous': return 'Previous';
			case 'actions.get_started': return 'Get Started';
			case 'actions.close': return 'Close';
			case 'actions.copy_details': return 'Copy Details';
			case 'ai_planner.title': return 'AI Itinerary Planner';
			case 'ai_planner.describe_trip': return 'Describe your ideal trip';
			case 'ai_planner.trip_placeholder': return 'E.g., I want to explore waterfalls and temples in 3 days...';
			case 'ai_planner.generate': return 'Generate Itinerary';
			case 'ai_planner.generating': return 'Generating your perfect itinerary...';
			case 'ai_planner.regenerate': return 'Regenerate';
			case 'ai_planner.save_plan': return 'Save Plan';
			case 'ai_planner.step_of': return 'Step {current} of {total}';
			case 'ai_planner.select_dates': return 'Select your travel dates';
			case 'ai_planner.choose_interests': return 'Choose your interests';
			case 'ai_planner.set_budget': return 'Set your budget & review';
			case 'ai_planner.select_travel_dates': return 'Select Your Travel Dates';
			case 'ai_planner.choose_when': return 'Choose when you want to travel';
			case 'ai_planner.start_date': return 'Start Date';
			case 'ai_planner.end_date': return 'End Date';
			case 'ai_planner.select_start_date': return 'Select start date';
			case 'ai_planner.select_end_date': return 'Select end date';
			case 'ai_planner.select_interests': return 'Select Your Interests';
			case 'ai_planner.select_multiple': return 'Choose what you enjoy doing (select multiple)';
			case 'ai_planner.set_your_budget': return 'Set Your Budget';
			case 'ai_planner.enter_budget': return 'Enter your approximate budget for the trip';
			case 'ai_planner.budget_inr': return 'Budget (INR)';
			case 'ai_planner.enter_your_budget': return 'Enter your budget';
			case 'ai_planner.trip_summary': return 'Trip Summary';
			case 'ai_planner.dates': return 'Dates';
			case 'ai_planner.interests': return 'Interests';
			case 'ai_planner.budget': return 'Budget';
			case 'ai_planner.add_to_calendar': return 'Add to Calendar';
			case 'ai_planner.calendar_success': return 'Trip added to Google Calendar successfully!';
			case 'ai_planner.calendar_opened': return 'Google Calendar opened successfully!';
			case 'ai_planner.select_both_dates': return 'Please select both start and end dates.';
			case 'ai_planner.select_one_interest': return 'Please select at least one interest.';
			case 'ai_planner.add_manually': return 'Add to Google Calendar Manually';
			case 'ai_planner.add_manually_desc': return 'Please add the event manually';
			case 'ai_planner.open_calendar': return 'Open Google Calendar app or go to calendar.google.com';
			case 'ai_planner.click_create': return 'Click on "+" to create new event';
			case 'ai_planner.use_details': return 'Use these details';
			case 'ai_planner.event_copied': return 'Event details copied to clipboard!';
			case 'vendor.registration': return 'Vendor Registration';
			case 'vendor.business_name': return 'Business Name';
			case 'vendor.business_category': return 'Business Category';
			case 'vendor.select_category': return 'Select your business category';
			case 'vendor.business_address': return 'Business Address';
			case 'vendor.business_phone': return 'Business Phone';
			case 'vendor.business_email': return 'Business Email';
			case 'vendor.submit_registration': return 'Submit Registration';
			case 'vendor.name': return 'Name';
			case 'vendor.phone': return 'Phone';
			case 'vendor.email': return 'Email';
			case 'vendor.category': return 'Category';
			case 'vendor.enter_name': return 'Enter your full name';
			case 'vendor.enter_phone': return 'Enter your phone number';
			case 'vendor.enter_email': return 'Enter your email address';
			case 'vendor.category_artisan': return 'Artisan';
			case 'vendor.category_homestay': return 'Homestay';
			case 'vendor.category_food': return 'Food Provider';
			case 'vendor.category_guide': return 'Cultural Guide';
			case 'vendor.business': return 'Business';
			case 'vendor.business_type': return 'Business type';
			case 'vendor.select_business_type': return 'Select your business type';
			case 'vendor.bank': return 'Bank';
			case 'vendor.account_holder_name': return 'Account Holder Name';
			case 'vendor.account_number': return 'Account Number';
			case 'vendor.ifsc_code': return 'IFSC Code';
			case 'vendor.upi_id': return 'UPI ID';
			case 'vendor.select_role': return 'Select Your Role';
			case 'vendor.choose_role': return 'Choose a role to continue';
			case 'vendor.understand_role': return 'Let\'s start by understanding what you do.';
			case 'vendor.what_role': return 'What role best describes you?';
			case 'onboarding.welcome_title': return 'Welcome to SahaYatri';
			case 'onboarding.welcome_subtitle': return 'Your AI-powered travel companion for Jharkhand';
			case 'onboarding.explore_title': return 'Explore Jharkhand';
			case 'onboarding.explore_subtitle': return 'Discover hidden gems and popular destinations';
			case 'onboarding.guide_title': return 'Find Local Guides';
			case 'onboarding.guide_subtitle': return 'Connect with verified local guides';
			case 'onboarding.plan_title': return 'Plan Your Trip';
			case 'onboarding.plan_subtitle': return 'Create personalized itineraries with AI';
			case 'onboarding.get_started': return 'Get Started';
			case 'onboarding.select_interests': return 'Select Your Interests';
			case 'onboarding.interests_subtitle': return 'Help us personalize your experience';
			case 'onboarding.your_interests': return 'Your Interests';
			case 'onboarding.what_do_you_love': return 'What do you love?';
			case 'onboarding.select_few_interests': return 'Select a few interests to help us personalize your experience.';
			case 'onboarding.interest_nature': return 'Nature';
			case 'onboarding.interest_culture': return 'Culture';
			case 'onboarding.interest_adventure': return 'Adventure';
			case 'onboarding.interest_spiritual': return 'Spiritual';
			case 'onboarding.interest_wildlife': return 'Wildlife';
			case 'onboarding.interest_food': return 'Food';
			case 'onboarding.interest_history': return 'History';
			case 'onboarding.interest_trekking': return 'Trekking';
			case 'onboarding.find_guides': return 'Find Expert Guides';
			case 'onboarding.connect_guides': return 'Connect with verified local guides for a personalized experience.';
			case 'onboarding.stay_safe': return 'Stay Safe';
			case 'onboarding.safety_features': return 'Integrated SOS and safety features for a worry-free journey.';
			case 'onboarding.discover_culture': return 'Discover Culture';
			case 'onboarding.immerse_heritage': return 'Immerse yourself in the rich tribal heritage and festivals.';
			case 'guides.title': return 'Find Guides';
			case 'guides.find_guide': return 'Find a Guide';
			case 'guides.search_hint': return 'Search guides...';
			case 'guides.no_guides': return 'No guides available';
			case 'guides.no_guides_match': return 'No guides match your filters';
			case 'guides.book_now': return 'Book Now';
			case 'guides.per_day': return 'per day';
			case 'guides.per_hour': return '/hr';
			case 'guides.languages': return 'Languages';
			case 'guides.experience': return 'Experience';
			case 'guides.years': return 'years';
			case 'guides.years_exp': return 'yrs exp';
			case 'guides.specializations': return 'Specializations';
			case 'guides.verified': return 'Verified Guide';
			case 'guides.rating': return 'Rating';
			case 'guides.reviews': return 'reviews';
			case 'guides.contact': return 'Contact';
			case 'guides.contact_guide': return 'Contact Guide';
			case 'guides.view_profile': return 'View Profile';
			case 'guides.filter_guides': return 'Filter Guides';
			case 'guides.min_rating': return 'Minimum Rating';
			case 'guides.max_price': return 'Maximum Price per Hour';
			case 'guides.apply_filters': return 'Apply Filters';
			case 'guides.about': return 'About';
			case 'guides.certifications': return 'Certifications';
			case 'guides.book_a_guide': return 'Book a Guide';
			case 'guides.select_date': return 'Select Date';
			case 'guides.select_time': return 'Select Time';
			case 'guides.no_date_selected': return 'No date selected';
			case 'guides.no_time_selected': return 'No time selected';
			case 'guides.duration_hours': return 'Duration (hours)';
			case 'guides.total_price': return 'Total Price';
			case 'guides.confirm_booking': return 'Confirm Booking';
			case 'guides.booking_confirmed': return 'Booking Confirmed!';
			case 'guides.booking_success': return 'Your booking with {name} has been confirmed!';
			case 'guides.confirmation_sent': return 'You will receive a confirmation on your registered email and phone number.';
			case 'category_grid.all_destinations': return 'All Destinations';
			case 'category_grid.food_cuisine': return 'Food & Cuisine';
			case 'category_grid.stays_hotels': return 'Stays & Hotels';
			case 'category_grid.no_destinations': return 'No destinations found';
			case 'category_grid.search_destinations': return 'Search destinations...';
			case 'category_grid.destinations_found': return '{count} destination(s) found';
			case 'category_grid.no_results_for': return 'No results for "{query}"';
			case 'category_grid.try_different': return 'Try a different search term';
			case 'category_grid.error_prefix': return 'Error:';
			case 'interests_list.adventure': return 'Adventure';
			case 'interests_list.cultural': return 'Cultural';
			case 'interests_list.nature_wildlife': return 'Nature & Wildlife';
			case 'interests_list.historical': return 'Historical';
			case 'interests_list.food_cuisine': return 'Food & Cuisine';
			case 'interests_list.beach_relaxation': return 'Beach & Relaxation';
			case 'interests_list.mountain_trekking': return 'Mountain Trekking';
			case 'interests_list.spiritual': return 'Spiritual';
			case 'interests_list.shopping': return 'Shopping';
			case 'interests_list.nightlife': return 'Nightlife';
			case 'interests_list.photography': return 'Photography';
			case 'interests_list.architecture': return 'Architecture';
			case 'signup.title': return 'Create Account';
			case 'signup.subtitle': return 'Please fill in the details to sign up';
			case 'signup.i_am_a': return 'I am a';
			case 'signup.confirm_password': return 'Confirm Password';
			case 'signup.already_have_account': return 'Already have an account? ';
			case 'signup.signup_error': return 'An error occurred during signup';
			case 'language_picker.change_language': return 'Change Language';
			case 'language_picker.jharkhand_languages': return '— Jharkhand Languages —';
			case 'language_picker.other_languages': return '— Other Languages —';
			case 'arvr.panoview': return 'Panoview';
			case 'arvr.ar_view': return 'AR View';
			case 'price.per_hour': return '₹{amount}/hr';
			case 'price.currency': return '₹{amount}';
			case 'price.range_min': return '₹0';
			case 'price.range_max': return '₹2000';
			case 'trip_connections.title': return 'Trip Connections';
			case 'trip_connections.active_trips': return 'Active Trips';
			case 'trip_connections.my_trips': return 'My Trips';
			case 'trip_connections.joined': return 'Joined';
			case 'trip_connections.create_trip': return 'Create Trip';
			case 'trip_connections.no_trips': return 'No trips available';
			case 'trip_connections.destination': return 'Destination';
			case 'trip_connections.select_destination': return 'Select a destination';
			case 'trip_connections.max_members': return 'Maximum Members';
			case 'trip_connections.people': return 'people';
			case 'trip_connections.start_datetime': return 'Start Date & Time';
			case 'trip_connections.end_datetime': return 'End Date & Time';
			case 'trip_connections.members': return 'Members';
			case 'trip_connections.full': return 'FULL';
			case 'trip_connections.slots_left': return 'slots left';
			case 'trip_connections.created_by': return 'Created by';
			case 'trip_connections.you': return 'You';
			case 'trip_connections.join': return 'Join Trip';
			case 'trip_connections.cancel': return 'Cancel Trip';
			case 'trip_connections.cancel_trip': return 'Cancel Trip?';
			case 'trip_connections.cancel_confirm': return 'Are you sure you want to cancel this trip? All members will be notified.';
			case 'trip_connections.joined_success': return 'Successfully joined the trip!';
			case 'trip_connections.cancelled_success': return 'Trip cancelled successfully';
			case 'trip_connections.created_success': return 'Trip created successfully!';
			case 'trip_connections.trip_cancelled': return 'This trip has been cancelled';
			case 'trip_connections.trip_expired': return 'This trip has expired';
			case 'trip_connections.already_joined': return 'Already Joined';
			case 'trip_connections.end_before_start': return 'End time must be after start time';
			default: return null;
		}
	}
}

extension on _StringsHi {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'login.title': return 'लॉगिन';
			case 'login.mobile': return 'मोबाइल नंबर दर्ज करें';
			case 'login.email': return 'ई-मेल पता';
			case 'login.password': return 'पासवर्ड';
			case 'login.forgot_password': return 'पासवर्ड भूल गए ?';
			case 'login.login_button': return 'लॉगिन';
			case 'login.signup_prompt': return 'क्या आपका खाता नहीं है?';
			case 'login.signup_cta': return 'साइन अप';
			case 'login.role_prompt': return 'जारी रखने के लिए अपनी भूमिका चुनें';
			case 'login.tourist': return 'पर्यटक';
			case 'login.vendor': return 'विक्रेता';
			case 'login.welcome_header': return 'स्वागत है...';
			case 'login.dept_header': return 'झारखंड पर्यटन विभाग';
			case 'login.language': return 'भाषा';
			case 'login.enter_credentials': return 'कृपया अपना ईमेल और पासवर्ड दर्ज करें';
			case 'login.login_error': return 'लॉगिन के दौरान एक त्रुटि हुई';
			case 'login.invalid_credentials': return 'अमान्य ईमेल या पासवर्ड';
			case 'login.too_many_attempts': return 'बहुत अधिक लॉगिन प्रयास हुए हैं। कृपया बाद में पुनः प्रयास करें';
			case 'home.welcome': return 'सहयात्री में आपका स्वागत है';
			case 'home.greeting': return 'स्वागत है';
			case 'home.guest': return 'अतिथि';
			case 'home.explore_title': return 'झारखंड का अन्वेषण करें';
			case 'home.explore_subtitle': return 'एआई-संचालित डिजिटल पर्यटन';
			case 'home.explore_cta': return 'अभी अन्वेषण करें';
			case 'home.current_temp': return 'वर्तमान तापमान';
			case 'home.aqi': return 'वायु गुणवत्ता सूचकांक (AQI)';
			case 'home.destinations': return 'गंतव्य';
			case 'home.see_all': return 'सभी देखें';
			case 'home.category_nature': return 'प्रकृति';
			case 'home.category_cultural': return 'सांस्कृतिक';
			case 'home.category_adventure': return 'रोमांच';
			case 'home.category_food': return 'भोजन';
			case 'home.category_spiritual': return 'आध्यात्मिक';
			case 'home.category_culture': return 'संस्कृति';
			case 'home.arvr_title': return 'एआर/वीआर अनुभव\nवर्चुअल झारखंड में कदम रखें';
			case 'home.arvr_cta': return '360° दृश्य';
			case 'home.upcoming_events': return 'आगामी कार्यक्रम';
			case 'home.sos': return 'एसओएस';
			case 'home.recommended_for_you': return 'आपके लिए अनुशंसित';
			case 'home.gallery': return 'गैलरी';
			case 'home.connect_with_jharkhand': return 'झारखंड से जुड़ें';
			case 'home.explore_arrow': return 'अन्वेषण करें →';
			case 'home.weather': return 'मौसम';
			case 'home.air_quality': return 'वायु गुणवत्ता';
			case 'home.no_destinations': return 'कोई गंतव्य उपलब्ध नहीं';
			case 'home.social_instagram': return 'इंस्टाग्राम';
			case 'home.social_twitter': return 'ट्विटर';
			case 'home.social_youtube': return 'यूट्यूब';
			case 'home.good_morning': return ({required Object name}) => 'सुप्रभात, ${name}! ☀️';
			case 'home.good_afternoon': return ({required Object name}) => 'नमस्कार, ${name}! 🌤️';
			case 'home.good_evening': return ({required Object name}) => 'शुभ संध्या, ${name}! 🌙';
			case 'home.event_sarhul': return 'सरहुल पर्व';
			case 'home.event_sarhul_desc': return 'प्रकृति और साल वृक्ष का जश्न मनाने वाला सबसे लोकप्रिय आदिवासी त्योहार।';
			case 'home.event_karma': return 'करमा पूजा';
			case 'home.event_karma_desc': return 'प्रकृति और फसल का त्योहार, करम वृक्ष का उत्सव।';
			case 'map.title': return 'सहयात्री मानचित्र';
			case 'map.search_hint': return 'स्थानों की खोज करें...';
			case 'map.error_location_denied': return 'स्थान तक पहुंचा नहीं जा सका';
			case 'map.tooltip_current_location': return 'वर्तमान स्थान पर जाएं';
			case 'map.all_destinations': return 'सभी गंतव्य';
			case 'map.load_failed': return 'गंतव्य लोड करने में विफल: {error}';
			case 'explore.appbar_title': return 'झारखंड का अन्वेषण करें';
			case 'explore.search_hint': return 'गंतव्यों की खोज करें';
			case 'explore.popular': return 'लोकप्रिय गंतव्य';
			case 'explore.quick_links': return 'त्वरित लिंक';
			case 'explore.quick_map': return 'मानचित्र';
			case 'explore.quick_hotels': return 'होटल';
			case 'explore.quick_transport': return 'परिवहन';
			case 'explore.quick_events': return 'कार्यक्रम';
			case 'explore.quick_services': return 'सेवाएं';
			case 'explore.quick_saved': return 'सहेजे गए';
			case 'explore.categories': return 'श्रेणियां';
			case 'explore.category_all': return 'सभी';
			case 'explore.category_temples': return 'मंदिर';
			case 'explore.category_waterfalls': return 'झरने';
			case 'explore.category_hills': return 'पहाड़ी';
			case 'explore.category_wildlife': return 'वन्यजीव';
			case 'explore.category_museums': return 'संग्रहालय';
			case 'explore.no_results': return 'कोई गंतव्य नहीं मिला';
			case 'explore.try_different': return 'एक अलग खोज का प्रयास करें';
			case 'explore.recommended': return 'अनुशंसित';
			case 'explore.card_betla_sub': return 'बाघों और विविध वन्यजीव के लिए प्रसिद्ध राष्ट्रीय उद्यान';
			case 'explore.card_rajrappa_sub': return 'दामोदर नदी के किनारे स्थित प्राचीन शक्ति पीठ';
			case 'dashboard.title': return 'डैशबोर्ड';
			case 'dashboard.welcome_back': return 'स्वागत वापस';
			case 'dashboard.profile_completion': return 'प्रोफाइल पूर्णता';
			case 'dashboard.complete_profile': return 'बेहतर अनुशंसाओं के लिए अपना प्रोफाइल पूरा करें';
			case 'dashboard.edit_profile': return 'प्रोफाइल संपादित करें';
			case 'dashboard.stats': return 'आंकड़े';
			case 'dashboard.total_listings': return 'कुल लिस्टिंग';
			case 'dashboard.total_sales': return 'कुल बिक्री';
			case 'dashboard.active_listings': return 'सक्रिय लिस्टिंग';
			case 'dashboard.pending_orders': return 'लंबित ऑर्डर';
			case 'dashboard.average_rating': return 'औसत रेटिंग';
			case 'dashboard.active_bookings': return 'सक्रिय बुकिंग';
			case 'dashboard.monthly_revenue': return 'मासिक राजस्व';
			case 'dashboard.revenue_this_month': return 'इस महीने का राजस्व';
			case 'dashboard.last_updated': return 'अंतिम अपडेट';
			case 'dashboard.performance': return 'प्रदर्शन';
			case 'dashboard.view_analytics': return 'एनालिटिक्स देखें';
			case 'dashboard.order_completion_rate': return 'ऑर्डर पूर्ति दर';
			case 'dashboard.week_1': return 'सप्ताह 1';
			case 'dashboard.week_2': return 'सप्ताह 2';
			case 'dashboard.week_3': return 'सप्ताह 3';
			case 'dashboard.week_4': return 'सप्ताह 4';
			case 'dashboard.quick_actions': return 'त्वरित क्रियाएं';
			case 'dashboard.add_listing': return 'लिस्टिंग जोड़ें';
			case 'dashboard.manage_bookings': return 'बुकिंग प्रबंधित करें';
			case 'dashboard.promote_business': return 'व्यवसाय को बढ़ावा दें';
			case 'dashboard.view_reviews': return 'समीक्षाएं देखें';
			case 'dashboard.recent_activity': return 'हाल की गतिविधि';
			case 'dashboard.recent_bookings': return 'हाल की बुकिंग';
			case 'dashboard.recent_reviews': return 'हाल की समीक्षाएं';
			case 'dashboard.no_recent_activity': return 'कोई हाल की गतिविधि नहीं';
			case 'dashboard.notifications': return 'सूचनाएं';
			case 'dashboard.view_all': return 'सभी देखें';
			case 'dashboard.mark_all_read': return 'सभी को पढ़ा हुआ मार्क करें';
			case 'dashboard.no_notifications': return 'कोई नई सूचना नहीं';
			case 'emergency.title': return 'आपातकालीन सेवाएं';
			case 'emergency.subtitle': return 'आपात स्थिति के मामले में तेजी से मदद प्राप्त करें';
			case 'emergency.header': return 'आपातकालीन सेवाएं';
			case 'emergency.subheader': return 'आपात स्थिति के मामले में तेजी से मदद प्राप्त करें';
			case 'emergency.call_services': return 'आपातकालीन सेवाओं को कॉल करें';
			case 'emergency.notify_contacts': return 'आपातकालीन संपर्कों को सूचित करें';
			case 'emergency.contacts_header': return 'आपातकालीन संपर्क';
			case 'emergency.police': return 'पुलिस';
			case 'emergency.medical': return 'चिकित्सा';
			case 'emergency.fire_department': return 'अग्निशमन विभाग';
			case 'emergency.ambulance_services': return 'एम्बुलेंस सेवाएं';
			case 'emergency.disaster_management': return 'आपदा प्रबंधन';
			case 'emergency.ambulance': return 'एम्बुलेंस';
			case 'emergency.fire': return 'फायर ब्रिगेड';
			case 'emergency.hospital': return 'अस्पताल';
			case 'emergency.tourist_police': return 'पर्यटक पुलिस';
			case 'emergency.helpline': return 'हेल्पलाइन';
			case 'emergency.women_helpline': return 'महिला हेल्पलाइन';
			case 'emergency.child_helpline': return 'बाल हेल्पलाइन';
			case 'emergency.disaster': return 'आपदा प्रबंधन';
			case 'emergency.emergency_contacts': return 'आपातकालीन संपर्क';
			case 'emergency.tourist_helpline': return 'पर्यटक हेल्पलाइन';
			case 'emergency.personal_contacts': return 'व्यक्तिगत संपर्क';
			case 'emergency.call_now': return 'अभी कॉल करें';
			case 'emergency.important_note': return 'महत्वपूर्ण नोट';
			case 'emergency.emergency_note': return 'आपात स्थिति में, तत्काल सहायता के लिए 112 डायल करें';
			case 'emergency.contact_picker_soon': return 'संपर्क चयनकर्ता जल्द आ रहा है!';
			case 'profile.title': return 'प्रोफाइल';
			case 'profile.edit_profile': return 'प्रोफाइल संपादित करें';
			case 'profile.personal_info': return 'व्यक्तिगत जानकारी';
			case 'profile.full_name': return 'पूरा नाम';
			case 'profile.email': return 'ईमेल';
			case 'profile.phone': return 'फोन';
			case 'profile.date_of_birth': return 'जन्म तिथि';
			case 'profile.gender': return 'लिंग';
			case 'profile.nationality': return 'राष्ट्रीयता';
			case 'profile.address': return 'पता';
			case 'profile.account': return 'खाता';
			case 'profile.country': return 'देश';
			case 'profile.joined': return 'शामिल हुए';
			case 'profile.preferences': return 'प्राथमिकताएं';
			case 'profile.language': return 'भाषा';
			case 'profile.currency': return 'मुद्रा';
			case 'profile.notifications': return 'सूचनाएं';
			case 'profile.email_notifications': return 'ईमेल सूचनाएं';
			case 'profile.push_notifications': return 'पुश सूचनाएं';
			case 'profile.security': return 'सुरक्षा';
			case 'profile.change_password': return 'पासवर्ड बदलें';
			case 'profile.two_factor_auth': return 'दो-कारक प्रमाणीकरण';
			case 'profile.privacy_settings': return 'गोपनीयता सेटिंग्स';
			case 'profile.account_settings': return 'खाता सेटिंग्स';
			case 'profile.logout': return 'लॉगआउट';
			case 'profile.sign_out': return 'साइन आउट';
			case 'profile.delete_account': return 'खाता हटाएं';
			case 'profile.save_changes': return 'परिवर्तन सहेजें';
			case 'profile.cancel': return 'रद्द करें';
			case 'profile.empty': return 'कोई डेटा उपलब्ध नहीं';
			case 'profile.settings_edit_profile': return 'प्रोफाइल संपादित करें';
			case 'profile.settings_change_password': return 'पासवर्ड बदलें';
			case 'profile.settings_notifications': return 'सूचनाएं';
			case 'profile.settings_about': return 'के बारे में';
			case 'profile.male': return 'पुरुष';
			case 'profile.female': return 'महिला';
			case 'profile.other': return 'अन्य';
			case 'profile.prefer_not_to_say': return 'नहीं बताना पसंद करें';
			case 'common.ok': return 'ठीक है';
			case 'common.cancel': return 'रद्द करें';
			case 'common.yes': return 'हाँ';
			case 'common.no': return 'नहीं';
			case 'common.save': return 'सहेजें';
			case 'common.delete': return 'हटाएं';
			case 'common.edit': return 'संपादित करें';
			case 'common.add': return 'जोड़ें';
			case 'common.search': return 'खोजें';
			case 'common.filter': return 'फ़िल्टर करें';
			case 'common.sort': return 'छांटें';
			case 'common.refresh': return 'रिफ्रेश करें';
			case 'common.loading': return 'लोड हो रहा है...';
			case 'common.error': return 'त्रुटि';
			case 'common.success': return 'सफलता';
			case 'common.warning': return 'चेतावनी';
			case 'common.info': return 'जानकारी';
			case 'common.close': return 'बंद करें';
			case 'common.back': return 'पीछे';
			case 'common.next': return 'अगला';
			case 'common.previous': return 'पिछला';
			case 'common.submit': return 'जमा करें';
			case 'common.retry': return 'पुनः प्रयास करें';
			case 'common.skip': return 'छोड़ें';
			case 'common.continue_action': return 'जारी रखें';
			case 'common.finish': return 'समाप्त करें';
			case 'common.home': return 'होम';
			case 'common.settings': return 'सेटिंग्स';
			case 'common.profile': return 'प्रोफाइल';
			case 'common.help': return 'सहायता';
			case 'common.about': return 'के बारे में';
			case 'common.feedback': return 'फीडबैक';
			case 'common.rate_us': return 'हमें रेट करें';
			case 'common.share': return 'साझा करें';
			case 'common.logout': return 'लॉगआउट';
			case 'common.login': return 'लॉगिन';
			case 'common.register': return 'रजिस्टर करें';
			case 'common.welcome': return 'स्वागत है';
			case 'common.goodbye': return 'अलविदा';
			case 'common.thank_you': return 'धन्यवाद';
			case 'common.please_wait': return 'कृपया प्रतीक्षा करें...';
			case 'common.no_internet': return 'कोई इंटरनेट कनेक्शन नहीं';
			case 'common.server_error': return 'सर्वर त्रुटि। कृपया पुनः प्रयास करें।';
			case 'common.something_went_wrong': return 'कुछ गलत हो गया';
			case 'common.try_again': return 'कृपया पुनः प्रयास करें';
			case 'common.bottom_nav.home': return 'होम';
			case 'common.bottom_nav.map': return 'मानचित्र';
			case 'common.bottom_nav.explore': return 'अन्वेषण करें';
			case 'common.bottom_nav.dashboard': return 'डैशबोर्ड';
			case 'common.bottom_nav.emergency': return 'आपातकालीन';
			case 'common.bottom_nav.profile': return 'प्रोफाइल';
			case 'common.bottom_nav.listing': return 'लिस्टिंग';
			case 'common.bottom_nav.orders': return 'ऑर्डर्स';
			case 'common.bottom_nav.marketplace': return 'मार्केटप्लेस';
			case 'common.bottom_nav.chat': return 'चैट';
			case 'destination.about': return 'परिचय';
			case 'destination.opening_hours': return 'खुलने का समय';
			case 'destination.open_24_7': return '24/7 खुला';
			case 'destination.entry_fee': return 'प्रवेश शुल्क';
			case 'destination.free_entry': return 'निःशुल्क प्रवेश';
			case 'destination.adult': return 'वयस्क';
			case 'destination.child': return 'बच्चा';
			case 'destination.foreigner': return 'विदेशी';
			case 'destination.id_required': return 'पहचान पत्र आवश्यक';
			case 'destination.id_proof_required': return 'पहचान प्रमाण आवश्यक';
			case 'destination.id_proof_note': return 'कृपया प्रवेश के लिए वैध सरकारी पहचान पत्र साथ रखें';
			case 'destination.location_details': return 'स्थान विवरण';
			case 'destination.address': return 'पता';
			case 'destination.coordinates': return 'निर्देशांक';
			case 'destination.map': return 'नक्शा';
			case 'destination.get_directions': return 'दिशा-निर्देश प्राप्त करें';
			case 'destination.add_to_trip': return 'यात्रा में जोड़ें';
			case 'destination.reviews': return 'समीक्षाएं';
			case 'destination.write_review': return 'समीक्षा लिखें';
			case 'destination.your_rating': return 'आपकी रेटिंग';
			case 'destination.review_placeholder': return 'अपना अनुभव साझा करें...';
			case 'destination.submit_review': return 'समीक्षा जमा करें';
			case 'destination.update_review': return 'समीक्षा अपडेट करें';
			case 'destination.no_reviews': return 'अभी तक कोई समीक्षा नहीं';
			case 'destination.be_first_review': return 'पहली समीक्षा लिखें!';
			case 'destination.helpful': return 'सहायक';
			case 'destination.report': return 'रिपोर्ट करें';
			case 'destination.edit_review': return 'ऊपर अपनी समीक्षा संपादित करें';
			case 'destination.select_rating': return 'कृपया रेटिंग चुनें';
			case 'destination.review_submitted': return 'समीक्षा जमा हो गई!';
			case 'destination.review_updated': return 'समीक्षा अपडेट हो गई!';
			case 'destination.open_in_maps': return 'मैप में खोलें';
			case 'destination.you': return 'आप';
			case 'itinerary.title': return 'आपकी यात्रा योजना';
			case 'itinerary.add_activity': return 'गतिविधि जोड़ें';
			case 'itinerary.edit_activity': return 'गतिविधि संपादित करें';
			case 'itinerary.delete_activity': return 'गतिविधि हटाएं';
			case 'itinerary.day': return 'दिन';
			case 'itinerary.morning': return 'सुबह';
			case 'itinerary.afternoon': return 'दोपहर';
			case 'itinerary.evening': return 'शाम';
			case 'itinerary.night': return 'रात';
			case 'itinerary.duration': return 'अवधि';
			case 'itinerary.notes': return 'नोट्स';
			case 'itinerary.save_itinerary': return 'यात्रा योजना सहेजें';
			case 'itinerary.share_itinerary': return 'यात्रा योजना साझा करें';
			case 'itinerary.download_pdf': return 'PDF डाउनलोड करें';
			case 'itinerary.add_to_calendar': return 'कैलेंडर में जोड़ें';
			case 'itinerary.opening_calendar': return 'Google कैलेंडर खोल रहे हैं...';
			case 'itinerary.feature_coming_soon': return 'सुविधा जल्द आ रही है';
			case 'itinerary.select_dates_first': return 'कृपया पहले अपनी यात्रा तिथियां चुनें।';
			case 'itinerary.trip_added_success': return 'यात्रा Google कैलेंडर में सफलतापूर्वक जोड़ी गई!';
			case 'itinerary.calendar_opened_success': return 'Google कैलेंडर सफलतापूर्वक खोला गया!';
			case 'itinerary.add_manually_title': return 'Google कैलेंडर में मैन्युअल रूप से जोड़ें';
			case 'itinerary.add_manually_step1': return '1. Google कैलेंडर ऐप खोलें या calendar.google.com पर जाएं';
			case 'itinerary.add_manually_step2': return '2. नया इवेंट बनाने के लिए "+" पर क्लिक करें';
			case 'itinerary.add_manually_step3': return '3. इन विवरणों का उपयोग करें:';
			case 'itinerary.event_title': return 'शीर्षक: सहयात्री यात्रा - झारखंड रोमांच';
			case 'itinerary.event_location': return 'स्थान: झारखंड, भारत';
			case 'itinerary.event_copied': return 'इवेंट विवरण क्लिपबोर्ड पर कॉपी किया गया!';
			case 'itinerary.pdf_saved': return 'PDF सहेजा गया और साझा करने के लिए तैयार!';
			case 'itinerary.pdf_error': return 'PDF नहीं बना सका। कृपया पुनः प्रयास करें।';
			case 'itinerary.bookmarked_success': return 'यात्रा योजना सफलतापूर्वक बुकमार्क की गई!';
			case 'itinerary.add_coming_soon': return 'जोड़ने की सुविधा जल्द आ रही है';
			case 'itinerary.edit_coming_soon': return 'संपादन सुविधा जल्द आ रही है';
			case 'itinerary.adding_to_calendar': return 'Google कैलेंडर में गतिविधियां जोड़ रहे हैं...';
			case 'itinerary.all_added_success': return 'सभी यात्रा गतिविधियां Google कैलेंडर में सफलतापूर्वक जोड़ी गईं!';
			case 'itinerary.some_failed': return '{count} गतिविधियां नहीं जोड़ी जा सकीं। कृपया Google कैलेंडर जांचें।';
			case 'itinerary.opening_browser': return 'ब्राउज़र में Google कैलेंडर खोल रहे हैं...';
			case 'itinerary.calendar_error': return 'Google कैलेंडर नहीं खोल सका। कृपया मैन्युअल रूप से इवेंट जोड़ें।';
			case 'itinerary.add_manually_warning': return 'कृपया यात्रा योजना को Google कैलेंडर में मैन्युअल रूप से जोड़ें।';
			case 'itinerary.jharkhand_adventure': return 'झारखंड रोमांच';
			case 'itinerary.sahayatri_travel_plan': return 'सहयात्री यात्रा योजना';
			case 'itinerary.save_as_pdf': return 'PDF के रूप में सहेजें';
			case 'stay_food.title': return 'रहना और खाना';
			case 'stay_food.hotels': return 'होटल';
			case 'stay_food.restaurants': return 'रेस्तरां';
			case 'stay_food.homestays': return 'होमस्टे';
			case 'stay_food.resorts': return 'रिसॉर्ट';
			case 'stay_food.no_items': return 'कोई आइटम नहीं मिला';
			case 'stay_food.book_now': return 'अभी बुक करें';
			case 'stay_food.view_details': return 'विवरण देखें';
			case 'stay_food.price_per_night': return 'प्रति रात';
			case 'stay_food.opening_booking': return 'बुकिंग पेज खोल रहे हैं...';
			case 'marketplace.title': return 'झारखंड पर्यटन बाज़ार';
			case 'marketplace.handicrafts': return 'हस्तशिल्प';
			case 'marketplace.souvenirs': return 'स्मृति चिन्ह';
			case 'marketplace.local_products': return 'स्थानीय उत्पाद';
			case 'marketplace.add_to_cart': return 'कार्ट में जोड़ें';
			case 'marketplace.cart_coming_soon': return 'कार्ट सुविधा जल्द आ रही है!';
			case 'marketplace.buy_now': return 'अभी खरीदें';
			case 'marketplace.price': return 'कीमत';
			case 'marketplace.featured_items': return 'विशेष आइटम';
			case 'marketplace.popular_handicrafts': return 'लोकप्रिय हस्तशिल्प';
			case 'marketplace.view_cart': return 'कार्ट देखें';
			case 'marketplace.search_placeholder': return 'हस्तशिल्प, कार्यक्रम, रहना खोजें....';
			case 'marketplace.events': return 'कार्यक्रम';
			case 'marketplace.homestays': return 'होमस्टे';
			case 'marketplace.casting': return 'कास्टिंग';
			case 'marketplace.add': return 'जोड़ें';
			case 'marketplace.added_to_cart': return '{name} कार्ट में जोड़ा गया!';
			case 'chat.title': return 'AI सहायक';
			case 'chat.type_message': return 'अपना संदेश लिखें...';
			case 'chat.send': return 'भेजें';
			case 'chat.view_fullscreen': return 'पूर्ण स्क्रीन देखें और सहेजें';
			case 'chat.clear_chat': return 'चैट साफ़ करें';
			case 'chat.ai_thinking': return 'AI सोच रहा है...';
			case 'chat.chatbot_title': return 'सहयात्री चैटबॉट';
			case 'chat.generated_itinerary': return 'बनाई गई यात्रा योजना';
			case 'chat.ask_placeholder': return 'झारखंड पर्यटन के बारे में पूछें...';
			case 'bookmarks.title': return 'बुकमार्क की गई यात्राएं';
			case 'bookmarks.remove_bookmark': return 'बुकमार्क हटाएं?';
			case 'bookmarks.remove_confirm': return 'यह यात्रा बुकमार्क से हटा दी जाएगी।';
			case 'bookmarks.remove': return 'हटाएं';
			case 'bookmarks.bookmark_removed': return 'बुकमार्क हटा दिया गया';
			case 'bookmarks.empty_title': return 'अभी तक कोई बुकमार्क की गई यात्रा नहीं';
			case 'bookmarks.empty_subtitle': return 'यहां देखने के लिए प्लानर या चैट से यात्रा सहेजें।';
			case 'dialogs.exit_app': return 'ऐप से बाहर निकलें?';
			case 'dialogs.exit_confirm': return 'क्या आप ऐप से बाहर निकलना चाहते हैं?';
			case 'dialogs.select_language': return 'भाषा चुनें';
			case 'dialogs.confirm': return 'पुष्टि करें';
			case 'dialogs.are_you_sure': return 'क्या आप सुनिश्चित हैं?';
			case 'weather.current_temp': return 'वर्तमान तापमान';
			case 'weather.feels_like': return 'महसूस होता है';
			case 'weather.humidity': return 'आर्द्रता';
			case 'weather.wind_speed': return 'हवा की गति';
			case 'weather.weather_unavailable': return 'मौसम डेटा उपलब्ध नहीं';
			case 'errors.load_failed': return 'लोड करने में विफल';
			case 'errors.network_error': return 'नेटवर्क त्रुटि';
			case 'errors.try_again': return 'कृपया पुनः प्रयास करें';
			case 'errors.could_not_launch': return 'लॉन्च नहीं कर सका';
			case 'errors.error_launching': return 'लिंक खोलने में त्रुटि';
			case 'errors.weather_unavailable': return 'मौसम डेटा उपलब्ध नहीं: {error}';
			case 'errors.could_not_launch_url': return '{url} लॉन्च नहीं कर सका';
			case 'errors.error_launching_link': return 'लिंक खोलने में त्रुटि: {error}';
			case 'errors.generic_error': return 'त्रुटि: {error}';
			case 'actions.view': return 'देखें';
			case 'actions.view_all': return 'सभी देखें';
			case 'actions.see_all': return 'सभी देखें';
			case 'actions.retry': return 'पुनः प्रयास करें';
			case 'actions.refresh': return 'रिफ्रेश करें';
			case 'actions.share': return 'साझा करें';
			case 'actions.save': return 'सहेजें';
			case 'actions.cancel': return 'रद्द करें';
			case 'actions.confirm': return 'पुष्टि करें';
			case 'actions.done': return 'हो गया';
			case 'actions.apply': return 'लागू करें';
			case 'actions.clear': return 'साफ़ करें';
			case 'actions.register': return 'रजिस्टर करें';
			case 'actions.continue_btn': return 'जारी रखें';
			case 'actions.next': return 'अगला';
			case 'actions.previous': return 'पिछला';
			case 'actions.get_started': return 'शुरू करें';
			case 'actions.close': return 'बंद करें';
			case 'actions.copy_details': return 'विवरण कॉपी करें';
			case 'ai_planner.title': return 'AI यात्रा योजनाकार';
			case 'ai_planner.describe_trip': return 'अपनी आदर्श यात्रा का वर्णन करें';
			case 'ai_planner.trip_placeholder': return 'उदा., मैं 3 दिनों में झरने और मंदिरों का अन्वेषण करना चाहता हूं...';
			case 'ai_planner.generate': return 'यात्रा कार्यक्रम बनाएं';
			case 'ai_planner.generating': return 'आपकी सही यात्रा योजना बना रहे हैं...';
			case 'ai_planner.regenerate': return 'फिर से बनाएं';
			case 'ai_planner.save_plan': return 'योजना सहेजें';
			case 'ai_planner.step_of': return 'चरण {current} का {total}';
			case 'ai_planner.select_dates': return 'अपनी यात्रा तिथियां चुनें';
			case 'ai_planner.choose_interests': return 'अपनी रुचियां चुनें';
			case 'ai_planner.set_budget': return 'अपना बजट सेट करें और समीक्षा करें';
			case 'ai_planner.select_travel_dates': return 'अपनी यात्रा तिथियां चुनें';
			case 'ai_planner.choose_when': return 'चुनें कि आप कब यात्रा करना चाहते हैं';
			case 'ai_planner.start_date': return 'प्रारंभ तिथि';
			case 'ai_planner.end_date': return 'समाप्ति तिथि';
			case 'ai_planner.select_start_date': return 'प्रारंभ तिथि चुनें';
			case 'ai_planner.select_end_date': return 'समाप्ति तिथि चुनें';
			case 'ai_planner.select_interests': return 'अपनी रुचियां चुनें';
			case 'ai_planner.select_multiple': return 'चुनें कि आप क्या करना पसंद करते हैं (कई चुनें)';
			case 'ai_planner.set_your_budget': return 'अपना बजट सेट करें';
			case 'ai_planner.enter_budget': return 'यात्रा के लिए अपना अनुमानित बजट दर्ज करें';
			case 'ai_planner.budget_inr': return 'बजट (INR)';
			case 'ai_planner.enter_your_budget': return 'अपना बजट दर्ज करें';
			case 'ai_planner.trip_summary': return 'यात्रा सारांश';
			case 'ai_planner.dates': return 'तिथियां';
			case 'ai_planner.interests': return 'रुचियां';
			case 'ai_planner.budget': return 'बजट';
			case 'ai_planner.add_to_calendar': return 'कैलेंडर में जोड़ें';
			case 'ai_planner.calendar_success': return 'यात्रा Google कैलेंडर में सफलतापूर्वक जोड़ी गई!';
			case 'ai_planner.calendar_opened': return 'Google कैलेंडर सफलतापूर्वक खोला गया!';
			case 'ai_planner.select_both_dates': return 'कृपया प्रारंभ और समाप्ति दोनों तिथियां चुनें।';
			case 'ai_planner.select_one_interest': return 'कृपया कम से कम एक रुचि चुनें।';
			case 'ai_planner.add_manually': return 'Google कैलेंडर में मैन्युअल रूप से जोड़ें';
			case 'ai_planner.add_manually_desc': return 'कृपया इवेंट मैन्युअल रूप से जोड़ें';
			case 'ai_planner.open_calendar': return 'Google कैलेंडर ऐप खोलें या calendar.google.com पर जाएं';
			case 'ai_planner.click_create': return 'नया इवेंट बनाने के लिए "+" पर क्लिक करें';
			case 'ai_planner.use_details': return 'इन विवरणों का उपयोग करें';
			case 'ai_planner.event_copied': return 'इवेंट विवरण क्लिपबोर्ड पर कॉपी किया गया!';
			case 'vendor.enter_name': return 'अपना पूरा नाम दर्ज करें';
			case 'vendor.enter_phone': return 'अपना फोन नंबर दर्ज करें';
			case 'vendor.enter_email': return 'अपना ईमेल पता दर्ज करें';
			case 'vendor.category_artisan': return 'कारीगर';
			case 'vendor.category_homestay': return 'होमस्टे';
			case 'vendor.category_food': return 'खाद्य प्रदाता';
			case 'vendor.category_guide': return 'सांस्कृतिक गाइड';
			case 'onboarding.your_interests': return 'आपकी रुचियां';
			case 'onboarding.what_do_you_love': return 'आपको क्या पसंद है?';
			case 'onboarding.select_few_interests': return 'अपने अनुभव को व्यक्तिगत बनाने में हमारी मदद के लिए कुछ रुचियां चुनें।';
			case 'onboarding.interest_nature': return 'प्रकृति';
			case 'onboarding.interest_culture': return 'संस्कृति';
			case 'onboarding.interest_adventure': return 'रोमांच';
			case 'onboarding.interest_spiritual': return 'आध्यात्मिक';
			case 'onboarding.interest_wildlife': return 'वन्यजीव';
			case 'onboarding.interest_food': return 'भोजन';
			case 'onboarding.interest_history': return 'इतिहास';
			case 'onboarding.interest_trekking': return 'ट्रेकिंग';
			case 'onboarding.find_guides': return 'विशेषज्ञ गाइड खोजें';
			case 'onboarding.connect_guides': return 'व्यक्तिगत अनुभव के लिए सत्यापित स्थानीय गाइड से जुड़ें।';
			case 'onboarding.stay_safe': return 'सुरक्षित रहें';
			case 'onboarding.safety_features': return 'चिंता मुक्त यात्रा के लिए एकीकृत SOS और सुरक्षा सुविधाएं।';
			case 'onboarding.discover_culture': return 'संस्कृति की खोज करें';
			case 'onboarding.immerse_heritage': return 'समृद्ध आदिवासी विरासत और त्योहारों में डूबें।';
			case 'guides.find_guide': return 'गाइड खोजें';
			case 'guides.no_guides_match': return 'आपके फ़िल्टर से कोई गाइड मेल नहीं खाता';
			case 'guides.per_hour': return '/घंटा';
			case 'guides.years_exp': return 'वर्ष अनुभव';
			case 'guides.contact_guide': return 'गाइड से संपर्क करें';
			case 'guides.filter_guides': return 'गाइड फ़िल्टर करें';
			case 'guides.min_rating': return 'न्यूनतम रेटिंग';
			case 'guides.max_price': return 'प्रति घंटा अधिकतम मूल्य';
			case 'guides.apply_filters': return 'फ़िल्टर लागू करें';
			case 'guides.about': return 'परिचय';
			case 'guides.certifications': return 'प्रमाणपत्र';
			case 'guides.book_a_guide': return 'गाइड बुक करें';
			case 'guides.select_date': return 'तिथि चुनें';
			case 'guides.select_time': return 'समय चुनें';
			case 'guides.no_date_selected': return 'कोई तिथि नहीं चुनी गई';
			case 'guides.no_time_selected': return 'कोई समय नहीं चुना गया';
			case 'guides.duration_hours': return 'अवधि (घंटे)';
			case 'guides.total_price': return 'कुल मूल्य';
			case 'guides.confirm_booking': return 'बुकिंग की पुष्टि करें';
			case 'guides.booking_confirmed': return 'बुकिंग की पुष्टि हो गई!';
			case 'guides.booking_success': return '{name} के साथ आपकी बुकिंग की पुष्टि हो गई है!';
			case 'guides.confirmation_sent': return 'आपको अपने पंजीकृत ईमेल और फोन नंबर पर पुष्टि प्राप्त होगी।';
			case 'category_grid.all_destinations': return 'सभी गंतव्य';
			case 'category_grid.food_cuisine': return 'भोजन और व्यंजन';
			case 'category_grid.stays_hotels': return 'रहना और होटल';
			case 'category_grid.no_destinations': return 'कोई गंतव्य नहीं मिला';
			case 'category_grid.search_destinations': return 'गंतव्य खोजें...';
			case 'category_grid.destinations_found': return '{count} गंतव्य मिले';
			case 'category_grid.no_results_for': return '"{query}" के लिए कोई परिणाम नहीं';
			case 'category_grid.try_different': return 'एक अलग खोज शब्द आज़माएं';
			case 'category_grid.error_prefix': return 'त्रुटि:';
			case 'interests_list.adventure': return 'रोमांच';
			case 'interests_list.cultural': return 'सांस्कृतिक';
			case 'interests_list.nature_wildlife': return 'प्रकृति और वन्यजीव';
			case 'interests_list.historical': return 'ऐतिहासिक';
			case 'interests_list.food_cuisine': return 'भोजन और व्यंजन';
			case 'interests_list.beach_relaxation': return 'समुद्र तट और आराम';
			case 'interests_list.mountain_trekking': return 'पर्वत ट्रेकिंग';
			case 'interests_list.spiritual': return 'आध्यात्मिक';
			case 'interests_list.shopping': return 'खरीदारी';
			case 'interests_list.nightlife': return 'नाइटलाइफ';
			case 'interests_list.photography': return 'फोटोग्राफी';
			case 'interests_list.architecture': return 'वास्तुकला';
			case 'signup.title': return 'खाता बनाएं';
			case 'signup.subtitle': return 'साइन अप करने के लिए कृपया विवरण भरें';
			case 'signup.i_am_a': return 'मैं एक हूं';
			case 'signup.confirm_password': return 'पासवर्ड की पुष्टि करें';
			case 'signup.already_have_account': return 'पहले से खाता है? ';
			case 'signup.signup_error': return 'साइन अप के दौरान एक त्रुटि हुई';
			case 'language_picker.change_language': return 'भाषा बदलें';
			case 'language_picker.jharkhand_languages': return '— झारखंड की भाषाएं —';
			case 'language_picker.other_languages': return '— अन्य भाषाएं —';
			case 'arvr.panoview': return 'पैनोव्यू';
			case 'arvr.ar_view': return 'AR दृश्य';
			case 'price.per_hour': return '₹{amount}/घंटा';
			case 'price.currency': return '₹{amount}';
			case 'price.range_min': return '₹0';
			case 'price.range_max': return '₹2000';
			case 'trip_connections.title': return 'यात्रा कनेक्शन';
			case 'trip_connections.active_trips': return 'सक्रिय यात्राएं';
			case 'trip_connections.my_trips': return 'मेरी यात्राएं';
			case 'trip_connections.joined': return 'शामिल हुए';
			case 'trip_connections.create_trip': return 'यात्रा बनाएं';
			case 'trip_connections.no_trips': return 'कोई यात्रा उपलब्ध नहीं';
			case 'trip_connections.destination': return 'गंतव्य';
			case 'trip_connections.select_destination': return 'गंतव्य चुनें';
			case 'trip_connections.max_members': return 'अधिकतम सदस्य';
			case 'trip_connections.people': return 'लोग';
			case 'trip_connections.start_datetime': return 'प्रारंभ तिथि और समय';
			case 'trip_connections.end_datetime': return 'समाप्ति तिथि और समय';
			case 'trip_connections.members': return 'सदस्य';
			case 'trip_connections.full': return 'भरा हुआ';
			case 'trip_connections.slots_left': return 'स्लॉट बाकी';
			case 'trip_connections.created_by': return 'द्वारा बनाया गया';
			case 'trip_connections.you': return 'आप';
			case 'trip_connections.join': return 'यात्रा में शामिल हों';
			case 'trip_connections.cancel': return 'यात्रा रद्द करें';
			case 'trip_connections.cancel_trip': return 'यात्रा रद्द करें?';
			case 'trip_connections.cancel_confirm': return 'क्या आप वाकई इस यात्रा को रद्द करना चाहते हैं? सभी सदस्यों को सूचित किया जाएगा।';
			case 'trip_connections.joined_success': return 'यात्रा में सफलतापूर्वक शामिल हुए!';
			case 'trip_connections.cancelled_success': return 'यात्रा सफलतापूर्वक रद्द हो गई';
			case 'trip_connections.created_success': return 'यात्रा सफलतापूर्वक बनाई गई!';
			case 'trip_connections.trip_cancelled': return 'यह यात्रा रद्द कर दी गई है';
			case 'trip_connections.trip_expired': return 'यह यात्रा समाप्त हो गई है';
			case 'trip_connections.already_joined': return 'पहले से शामिल';
			case 'trip_connections.end_before_start': return 'समाप्ति समय प्रारंभ समय के बाद होना चाहिए';
			default: return null;
		}
	}
}

extension on _StringsKhr {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'login.title': return 'लॉगिन';
			case 'login.mobile': return 'मोबाइल नंबर दर्ज करो';
			case 'login.email': return 'ई-मेल पता';
			case 'login.password': return 'पासवर्ड';
			case 'login.forgot_password': return 'पासवर्ड भूल गेलो ?';
			case 'login.login_button': return 'लॉगिन';
			case 'login.signup_prompt': return 'तोर खाता नइखे?';
			case 'login.signup_cta': return 'साइन अप करो';
			case 'login.role_prompt': return 'आगे बढ़े खातिर अपन भूमिका चुनो';
			case 'login.tourist': return 'पर्यटक';
			case 'login.vendor': return 'दुकानदार';
			case 'login.welcome_header': return 'स्वागत हे...';
			case 'login.dept_header': return 'झारखंड पर्यटन विभाग';
			case 'login.language': return 'भाषा';
			case 'login.enter_credentials': return 'कृपया अपन ईमेल आ पासवर्ड दर्ज करो';
			case 'login.login_error': return 'लॉगिन में गड़बड़ी भेल';
			case 'login.invalid_credentials': return 'गलत ईमेल या पासवर्ड';
			case 'login.too_many_attempts': return 'बहुत बेर कोशिश भेल। बाद में फिर कोशिश करो';
			case 'home.welcome': return 'सहयात्री में तोर स्वागत हे';
			case 'home.greeting': return 'सहयात्री';
			case 'home.guest': return 'मेहमान';
			case 'home.explore_title': return 'झारखंड घूमो';
			case 'home.explore_subtitle': return 'AI-संचालित डिजिटल पर्यटन';
			case 'home.explore_cta': return 'अभी घूमो';
			case 'home.current_temp': return 'अभी के तापमान';
			case 'home.aqi': return 'हवा गुणवत्ता';
			case 'home.destinations': return 'जगह सब';
			case 'home.see_all': return 'सब देखो';
			case 'home.category_nature': return 'प्रकृति';
			case 'home.category_cultural': return 'संस्कृति';
			case 'home.category_adventure': return 'रोमांच';
			case 'home.category_food': return 'खाना';
			case 'home.arvr_title': return 'AR/VR अनुभव\nवर्चुअल झारखंड में आओ';
			case 'home.arvr_cta': return '360° देखो';
			case 'home.upcoming_events': return 'आवे वाला कार्यक्रम';
			case 'home.sos': return 'SOS';
			case 'map.title': return 'सहयात्री नक्शा';
			case 'map.search_hint': return 'जगह खोजो...';
			case 'map.error_location_denied': return 'जगह नइ मिलल';
			case 'map.tooltip_current_location': return 'अभी के जगह पर जाओ';
			case 'explore.appbar_title': return 'झारखंड घूमो';
			case 'explore.search_hint': return 'जगह खोजो';
			case 'explore.popular': return 'मशहूर जगह';
			case 'explore.quick_links': return 'जल्दी लिंक';
			case 'explore.quick_map': return 'नक्शा';
			case 'explore.quick_hotels': return 'होटल';
			case 'explore.quick_transport': return 'यातायात';
			case 'explore.quick_events': return 'कार्यक्रम';
			case 'explore.quick_services': return 'सेवा';
			case 'explore.quick_saved': return 'सेव कइल';
			case 'explore.categories': return 'श्रेणी';
			case 'explore.category_all': return 'सब';
			case 'explore.category_temples': return 'मंदिर';
			case 'explore.category_waterfalls': return 'झरना';
			case 'explore.category_hills': return 'पहाड़';
			case 'explore.category_wildlife': return 'जंगली जानवर';
			case 'explore.category_museums': return 'संग्रहालय';
			case 'explore.no_results': return 'कोई जगह नइ मिलल';
			case 'explore.try_different': return 'दोसर खोज करो';
			case 'explore.recommended': return 'सिफारिश कइल';
			case 'explore.card_betla_sub': return 'बाघ आ जंगली जानवर खातिर मशहूर राष्ट्रीय उद्यान';
			case 'explore.card_rajrappa_sub': return 'दामोदर नदी के किनारे प्राचीन शक्ति पीठ';
			case 'dashboard.title': return 'डैशबोर्ड';
			case 'dashboard.welcome_back': return 'फिर से स्वागत हे';
			case 'dashboard.profile_completion': return 'प्रोफाइल पूरा';
			case 'dashboard.complete_profile': return 'बढ़िया सिफारिश खातिर प्रोफाइल पूरा करो';
			case 'dashboard.edit_profile': return 'प्रोफाइल बदलो';
			case 'dashboard.stats': return 'आंकड़ा';
			case 'dashboard.total_listings': return 'कुल लिस्टिंग';
			case 'dashboard.total_sales': return 'कुल बिक्री';
			case 'dashboard.active_listings': return 'चालू लिस्टिंग';
			case 'dashboard.pending_orders': return 'बाकी ऑर्डर';
			case 'dashboard.average_rating': return 'औसत रेटिंग';
			case 'dashboard.active_bookings': return 'चालू बुकिंग';
			case 'dashboard.monthly_revenue': return 'महीना के कमाई';
			case 'dashboard.revenue_this_month': return 'एह महीना के कमाई';
			case 'dashboard.last_updated': return 'आखिरी अपडेट';
			case 'dashboard.performance': return 'प्रदर्शन';
			case 'dashboard.view_analytics': return 'एनालिटिक्स देखो';
			case 'dashboard.order_completion_rate': return 'ऑर्डर पूरा होवे के दर';
			case 'dashboard.week_1': return 'हफ्ता 1';
			case 'dashboard.week_2': return 'हफ्ता 2';
			case 'dashboard.week_3': return 'हफ्ता 3';
			case 'dashboard.week_4': return 'हफ्ता 4';
			case 'dashboard.quick_actions': return 'जल्दी काम';
			case 'dashboard.add_listing': return 'लिस्टिंग जोड़ो';
			case 'dashboard.manage_bookings': return 'बुकिंग संभालो';
			case 'dashboard.promote_business': return 'व्यापार बढ़ाओ';
			case 'dashboard.view_reviews': return 'समीक्षा देखो';
			case 'dashboard.recent_activity': return 'हाल के गतिविधि';
			case 'dashboard.recent_bookings': return 'हाल के बुकिंग';
			case 'dashboard.recent_reviews': return 'हाल के समीक्षा';
			case 'dashboard.no_recent_activity': return 'कोई हाल के गतिविधि नइखे';
			case 'dashboard.notifications': return 'सूचना';
			case 'dashboard.view_all': return 'सब देखो';
			case 'dashboard.mark_all_read': return 'सब पढ़ल मार्क करो';
			case 'dashboard.no_notifications': return 'कोई नया सूचना नइखे';
			case 'emergency.title': return 'आपातकालीन सेवा';
			case 'emergency.subtitle': return 'मुसीबत में जल्दी मदद लो';
			case 'emergency.header': return 'आपातकालीन सेवा';
			case 'emergency.subheader': return 'मुसीबत में जल्दी मदद लो';
			case 'emergency.call_services': return 'आपातकालीन सेवा के फोन करो';
			case 'emergency.notify_contacts': return 'आपातकालीन संपर्क के बताओ';
			case 'emergency.contacts_header': return 'आपातकालीन संपर्क';
			case 'emergency.police': return 'पुलिस';
			case 'emergency.medical': return 'चिकित्सा';
			case 'emergency.fire_department': return 'अग्निशमन विभाग';
			case 'emergency.ambulance_services': return 'एम्बुलेंस सेवा';
			case 'emergency.disaster_management': return 'आपदा प्रबंधन';
			case 'emergency.ambulance': return 'एम्बुलेंस';
			case 'emergency.fire': return 'फायर ब्रिगेड';
			case 'emergency.hospital': return 'अस्पताल';
			case 'emergency.tourist_police': return 'पर्यटक पुलिस';
			case 'emergency.helpline': return 'हेल्पलाइन';
			case 'emergency.women_helpline': return 'महिला हेल्पलाइन';
			case 'emergency.child_helpline': return 'बच्चा हेल्पलाइन';
			case 'emergency.disaster': return 'आपदा प्रबंधन';
			case 'emergency.emergency_contacts': return 'आपातकालीन संपर्क';
			case 'emergency.tourist_helpline': return 'पर्यटक हेल्पलाइन';
			case 'emergency.personal_contacts': return 'निजी संपर्क';
			case 'emergency.call_now': return 'अभी फोन करो';
			case 'emergency.important_note': return 'जरूरी बात';
			case 'emergency.emergency_note': return 'मुसीबत में तुरंत मदद खातिर 112 डायल करो';
			case 'profile.title': return 'प्रोफाइल';
			case 'profile.edit_profile': return 'प्रोफाइल बदलो';
			case 'profile.personal_info': return 'निजी जानकारी';
			case 'profile.full_name': return 'पूरा नाम';
			case 'profile.email': return 'ईमेल';
			case 'profile.phone': return 'फोन';
			case 'profile.date_of_birth': return 'जन्म तारीख';
			case 'profile.gender': return 'लिंग';
			case 'profile.nationality': return 'राष्ट्रीयता';
			case 'profile.address': return 'पता';
			case 'profile.account': return 'खाता';
			case 'profile.country': return 'देश';
			case 'profile.joined': return 'जुड़ल';
			case 'profile.preferences': return 'पसंद';
			case 'profile.language': return 'भाषा';
			case 'profile.currency': return 'मुद्रा';
			case 'profile.notifications': return 'सूचना';
			case 'profile.email_notifications': return 'ईमेल सूचना';
			case 'profile.push_notifications': return 'पुश सूचना';
			case 'profile.security': return 'सुरक्षा';
			case 'profile.change_password': return 'पासवर्ड बदलो';
			case 'profile.two_factor_auth': return 'दो-कारक प्रमाणीकरण';
			case 'profile.privacy_settings': return 'गोपनीयता सेटिंग';
			case 'profile.account_settings': return 'खाता सेटिंग';
			case 'profile.logout': return 'लॉगआउट';
			case 'profile.sign_out': return 'साइन आउट';
			case 'profile.delete_account': return 'खाता हटाओ';
			case 'profile.save_changes': return 'बदलाव सेव करो';
			case 'profile.cancel': return 'रद्द करो';
			case 'profile.empty': return 'कोई डेटा नइखे';
			case 'profile.settings_edit_profile': return 'प्रोफाइल बदलो';
			case 'profile.settings_change_password': return 'पासवर्ड बदलो';
			case 'profile.settings_notifications': return 'सूचना';
			case 'profile.settings_about': return 'बारे में';
			case 'profile.male': return 'पुरुष';
			case 'profile.female': return 'महिला';
			case 'profile.other': return 'अन्य';
			case 'profile.prefer_not_to_say': return 'नइ बताना चाहो';
			case 'common.ok': return 'ठीक हे';
			case 'common.cancel': return 'रद्द करो';
			case 'common.yes': return 'हां';
			case 'common.no': return 'नइ';
			case 'common.save': return 'सेव करो';
			case 'common.delete': return 'हटाओ';
			case 'common.edit': return 'बदलो';
			case 'common.add': return 'जोड़ो';
			case 'common.search': return 'खोजो';
			case 'common.filter': return 'छांटो';
			case 'common.sort': return 'क्रम करो';
			case 'common.refresh': return 'रिफ्रेश करो';
			case 'common.loading': return 'लोड हो रहल हे...';
			case 'common.error': return 'गड़बड़ी';
			case 'common.success': return 'सफल';
			case 'common.warning': return 'चेतावनी';
			case 'common.info': return 'जानकारी';
			case 'common.close': return 'बंद करो';
			case 'common.back': return 'पीछे';
			case 'common.next': return 'आगे';
			case 'common.previous': return 'पहिले';
			case 'common.submit': return 'जमा करो';
			case 'common.retry': return 'फिर कोशिश करो';
			case 'common.skip': return 'छोड़ो';
			case 'common.continue_action': return 'जारी रखो';
			case 'common.finish': return 'खत्म करो';
			case 'common.home': return 'होम';
			case 'common.settings': return 'सेटिंग';
			case 'common.profile': return 'प्रोफाइल';
			case 'common.help': return 'मदद';
			case 'common.about': return 'बारे में';
			case 'common.feedback': return 'फीडबैक';
			case 'common.rate_us': return 'रेट करो';
			case 'common.share': return 'शेयर करो';
			case 'common.logout': return 'लॉगआउट';
			case 'common.login': return 'लॉगिन';
			case 'common.register': return 'रजिस्टर करो';
			case 'common.welcome': return 'स्वागत हे';
			case 'common.goodbye': return 'अलविदा';
			case 'common.thank_you': return 'धन्यवाद';
			case 'common.please_wait': return 'कृपया रुको...';
			case 'common.no_internet': return 'इंटरनेट नइखे';
			case 'common.server_error': return 'सर्वर में गड़बड़ी। फिर कोशिश करो।';
			case 'common.something_went_wrong': return 'कुछ गड़बड़ हो गेल';
			case 'common.try_again': return 'फिर कोशिश करो';
			case 'common.bottom_nav.home': return 'होम';
			case 'common.bottom_nav.map': return 'नक्शा';
			case 'common.bottom_nav.explore': return 'घूमो';
			case 'common.bottom_nav.dashboard': return 'डैशबोर्ड';
			case 'common.bottom_nav.emergency': return 'आपातकालीन';
			case 'common.bottom_nav.profile': return 'प्रोफाइल';
			case 'common.bottom_nav.listing': return 'लिस्टिंग';
			case 'common.bottom_nav.orders': return 'ऑर्डर';
			case 'common.bottom_nav.marketplace': return 'बाजार';
			case 'common.bottom_nav.chat': return 'चैट';
			case 'destination.about': return 'बारे में';
			case 'destination.opening_hours': return 'खुले के समय';
			case 'destination.open_24_7': return '24/7 खुला हे';
			case 'destination.entry_fee': return 'प्रवेश शुल्क';
			case 'destination.free_entry': return 'मुफ्त प्रवेश';
			case 'destination.adult': return 'बड़का';
			case 'destination.child': return 'छोटका';
			case 'destination.foreigner': return 'विदेशी';
			case 'destination.id_required': return 'पहचान पत्र चाही';
			case 'destination.id_proof_required': return 'पहचान प्रमाण चाही';
			case 'destination.id_proof_note': return 'प्रवेश खातिर सरकारी पहचान पत्र लेके आओ';
			case 'destination.location_details': return 'जगह के बारे में';
			case 'destination.address': return 'पता';
			case 'destination.coordinates': return 'निर्देशांक';
			case 'destination.map': return 'नक्शा';
			case 'destination.get_directions': return 'रास्ता देखो';
			case 'destination.add_to_trip': return 'यात्रा में जोड़ो';
			case 'destination.reviews': return 'समीक्षा';
			case 'destination.write_review': return 'समीक्षा लिखो';
			case 'destination.your_rating': return 'तोर रेटिंग';
			case 'destination.review_placeholder': return 'अपन अनुभव बताओ...';
			case 'destination.submit_review': return 'समीक्षा जमा करो';
			case 'destination.update_review': return 'समीक्षा अपडेट करो';
			case 'destination.no_reviews': return 'अभी तक कोई समीक्षा नइखे';
			case 'destination.be_first_review': return 'पहिला समीक्षा लिखो!';
			case 'destination.helpful': return 'मददगार';
			case 'destination.report': return 'रिपोर्ट करो';
			case 'destination.edit_review': return 'ऊपर अपन समीक्षा बदलो';
			case 'destination.select_rating': return 'रेटिंग चुनो';
			case 'destination.review_submitted': return 'समीक्षा जमा हो गेल!';
			case 'destination.review_updated': return 'समीक्षा अपडेट हो गेल!';
			case 'itinerary.title': return 'तोर यात्रा योजना';
			case 'itinerary.add_activity': return 'काम जोड़ो';
			case 'itinerary.edit_activity': return 'काम बदलो';
			case 'itinerary.delete_activity': return 'काम हटाओ';
			case 'itinerary.day': return 'दिन';
			case 'itinerary.morning': return 'बिहान';
			case 'itinerary.afternoon': return 'दोपहर';
			case 'itinerary.evening': return 'सांझ';
			case 'itinerary.night': return 'रात';
			case 'itinerary.duration': return 'समय';
			case 'itinerary.notes': return 'नोट';
			case 'itinerary.save_itinerary': return 'योजना बचाओ';
			case 'itinerary.share_itinerary': return 'योजना बांटो';
			case 'itinerary.download_pdf': return 'PDF डाउनलोड करो';
			case 'itinerary.add_to_calendar': return 'कैलेंडर में जोड़ो';
			case 'itinerary.opening_calendar': return 'Google कैलेंडर खुल रहल हे...';
			case 'itinerary.feature_coming_soon': return 'सुविधा जल्दी आवे वाला हे';
			case 'stay_food.title': return 'रहना आ खाना';
			case 'stay_food.hotels': return 'होटल';
			case 'stay_food.restaurants': return 'रेस्तरां';
			case 'stay_food.homestays': return 'होमस्टे';
			case 'stay_food.resorts': return 'रिसॉर्ट';
			case 'stay_food.no_items': return 'कुछ नइ मिलल';
			case 'stay_food.book_now': return 'अभी बुक करो';
			case 'stay_food.view_details': return 'विवरण देखो';
			case 'stay_food.price_per_night': return 'प्रति रात';
			case 'stay_food.opening_booking': return 'बुकिंग पेज खुल रहल हे...';
			case 'marketplace.title': return 'झारखंड पर्यटन बाजार';
			case 'marketplace.handicrafts': return 'हस्तशिल्प';
			case 'marketplace.souvenirs': return 'यादगार';
			case 'marketplace.local_products': return 'स्थानीय सामान';
			case 'marketplace.add_to_cart': return 'कार्ट में जोड़ो';
			case 'marketplace.cart_coming_soon': return 'कार्ट जल्दी आवे वाला हे!';
			case 'marketplace.buy_now': return 'अभी खरीदो';
			case 'marketplace.price': return 'दाम';
			case 'chat.title': return 'AI सहायक';
			case 'chat.type_message': return 'संदेश लिखो...';
			case 'chat.send': return 'भेजो';
			case 'chat.view_fullscreen': return 'पूरा स्क्रीन देखो आ बचाओ';
			case 'chat.clear_chat': return 'चैट साफ करो';
			case 'chat.ai_thinking': return 'AI सोच रहल हे...';
			case 'bookmarks.title': return 'बुकमार्क कइल यात्रा';
			case 'bookmarks.remove_bookmark': return 'बुकमार्क हटाओ?';
			case 'bookmarks.remove_confirm': return 'ई यात्रा बुकमार्क से हट जाई।';
			case 'bookmarks.remove': return 'हटाओ';
			case 'bookmarks.bookmark_removed': return 'बुकमार्क हट गेल';
			case 'dialogs.exit_app': return 'ऐप से बाहर निकलो?';
			case 'dialogs.exit_confirm': return 'का तू ऐप से बाहर निकलना चाहो हे?';
			case 'dialogs.select_language': return 'भाषा चुनो';
			case 'dialogs.confirm': return 'पक्का करो';
			case 'dialogs.are_you_sure': return 'का तू पक्का हे?';
			case 'weather.current_temp': return 'अभी के तापमान';
			case 'weather.feels_like': return 'लागे हे';
			case 'weather.humidity': return 'नमी';
			case 'weather.wind_speed': return 'हवा के गति';
			case 'weather.weather_unavailable': return 'मौसम डेटा नइखे';
			case 'errors.load_failed': return 'लोड नइ हो पाइल';
			case 'errors.network_error': return 'नेटवर्क गड़बड़ी';
			case 'errors.try_again': return 'फिर कोशिश करो';
			case 'errors.could_not_launch': return 'खोल नइ पाइल';
			case 'errors.error_launching': return 'लिंक खोले में गड़बड़ी';
			case 'actions.view': return 'देखो';
			case 'actions.view_all': return 'सब देखो';
			case 'actions.see_all': return 'सब देखो';
			case 'actions.retry': return 'फिर कोशिश करो';
			case 'actions.refresh': return 'रिफ्रेश करो';
			case 'actions.share': return 'बांटो';
			case 'actions.save': return 'बचाओ';
			case 'actions.cancel': return 'रद्द करो';
			case 'actions.confirm': return 'पक्का करो';
			case 'actions.done': return 'हो गेल';
			case 'actions.apply': return 'लागू करो';
			case 'actions.clear': return 'साफ करो';
			case 'actions.register': return 'रजिस्टर करो';
			case 'actions.continue_btn': return 'जारी रखो';
			case 'actions.next': return 'आगे';
			case 'actions.previous': return 'पहिले';
			case 'actions.get_started': return 'शुरू करो';
			case 'actions.close': return 'बंद करो';
			case 'actions.copy_details': return 'विवरण कॉपी करो';
			case 'ai_planner.title': return 'AI यात्रा योजनाकार';
			case 'ai_planner.describe_trip': return 'अपन मनपसंद यात्रा बताओ';
			case 'ai_planner.trip_placeholder': return 'जइसे, हम 3 दिन में झरना आ मंदिर घुमना चाहो हे...';
			case 'ai_planner.generate': return 'यात्रा योजना बनाओ';
			case 'ai_planner.generating': return 'तोर सही यात्रा योजना बन रहल हे...';
			case 'ai_planner.regenerate': return 'फिर से बनाओ';
			case 'ai_planner.save_plan': return 'योजना बचाओ';
			case 'ai_planner.step_of': return 'चरण {current} के {total}';
			case 'ai_planner.select_dates': return 'अपन यात्रा तारीख चुनो';
			case 'ai_planner.choose_interests': return 'अपन रुचि चुनो';
			case 'ai_planner.set_budget': return 'अपन बजट सेट करो आ देखो';
			case 'ai_planner.select_travel_dates': return 'अपन यात्रा तारीख चुनो';
			case 'ai_planner.choose_when': return 'चुनो कब यात्रा करना चाहो हे';
			case 'ai_planner.start_date': return 'शुरू तारीख';
			case 'ai_planner.end_date': return 'खत्म तारीख';
			case 'ai_planner.select_start_date': return 'शुरू तारीख चुनो';
			case 'ai_planner.select_end_date': return 'खत्म तारीख चुनो';
			case 'ai_planner.select_interests': return 'अपन रुचि चुनो';
			case 'ai_planner.select_multiple': return 'चुनो का करना पसंद हे (बहुत चुनो)';
			case 'ai_planner.set_your_budget': return 'अपन बजट सेट करो';
			case 'ai_planner.enter_budget': return 'यात्रा खातिर अपन अंदाजा बजट डालो';
			case 'ai_planner.budget_inr': return 'बजट (INR)';
			case 'ai_planner.enter_your_budget': return 'अपन बजट डालो';
			case 'ai_planner.trip_summary': return 'यात्रा सारांश';
			case 'ai_planner.dates': return 'तारीख';
			case 'ai_planner.interests': return 'रुचि';
			case 'ai_planner.budget': return 'बजट';
			case 'ai_planner.add_to_calendar': return 'कैलेंडर में जोड़ो';
			case 'ai_planner.calendar_success': return 'यात्रा Google कैलेंडर में जुड़ गेल!';
			case 'ai_planner.calendar_opened': return 'Google कैलेंडर खुल गेल!';
			case 'ai_planner.select_both_dates': return 'दोनों तारीख चुनो।';
			case 'ai_planner.select_one_interest': return 'कम से कम एक रुचि चुनो।';
			case 'ai_planner.add_manually': return 'Google कैलेंडर में खुद जोड़ो';
			case 'ai_planner.add_manually_desc': return 'इवेंट खुद जोड़ो';
			case 'ai_planner.open_calendar': return 'Google कैलेंडर ऐप खोलो या calendar.google.com पर जाओ';
			case 'ai_planner.click_create': return 'नया इवेंट बनावे खातिर "+" पर क्लिक करो';
			case 'ai_planner.use_details': return 'ई विवरण इस्तेमाल करो';
			case 'ai_planner.event_copied': return 'इवेंट विवरण कॉपी हो गेल!';
			case 'vendor.enter_name': return 'अपन पूरा नाम डालो';
			case 'vendor.enter_phone': return 'अपन फोन नंबर डालो';
			case 'vendor.enter_email': return 'अपन ईमेल पता डालो';
			case 'vendor.category_artisan': return 'कारीगर';
			case 'vendor.category_homestay': return 'होमस्टे';
			case 'vendor.category_food': return 'खाना वाला';
			case 'vendor.category_guide': return 'संस्कृति गाइड';
			case 'onboarding.your_interests': return 'तोर रुचि';
			case 'onboarding.what_do_you_love': return 'तोके का पसंद हे?';
			case 'onboarding.select_few_interests': return 'अपन अनुभव बढ़िया बनावे खातिर कुछ रुचि चुनो।';
			case 'onboarding.interest_nature': return 'प्रकृति';
			case 'onboarding.interest_culture': return 'संस्कृति';
			case 'onboarding.interest_adventure': return 'रोमांच';
			case 'onboarding.interest_spiritual': return 'आध्यात्मिक';
			case 'onboarding.interest_wildlife': return 'जंगली जानवर';
			case 'onboarding.interest_food': return 'खाना';
			case 'onboarding.interest_history': return 'इतिहास';
			case 'onboarding.interest_trekking': return 'ट्रेकिंग';
			case 'onboarding.find_guides': return 'माहिर गाइड खोजो';
			case 'onboarding.connect_guides': return 'अपन अनुभव खातिर सत्यापित स्थानीय गाइड से जुड़ो।';
			case 'onboarding.stay_safe': return 'सुरक्षित रहो';
			case 'onboarding.safety_features': return 'बिना चिंता यात्रा खातिर SOS आ सुरक्षा सुविधा।';
			case 'onboarding.discover_culture': return 'संस्कृति खोजो';
			case 'onboarding.immerse_heritage': return 'आदिवासी विरासत आ त्योहार में डूबो।';
			case 'guides.find_guide': return 'गाइड खोजो';
			case 'guides.no_guides_match': return 'तोर फ़िल्टर से कोई गाइड नइ मिलल';
			case 'guides.per_hour': return '/घंटा';
			case 'guides.years_exp': return 'साल अनुभव';
			case 'guides.contact_guide': return 'गाइड से संपर्क करो';
			case 'guides.filter_guides': return 'गाइड फ़िल्टर करो';
			case 'guides.min_rating': return 'कम से कम रेटिंग';
			case 'guides.max_price': return 'प्रति घंटा ज्यादा दाम';
			case 'guides.apply_filters': return 'फ़िल्टर लागू करो';
			case 'guides.about': return 'बारे में';
			case 'guides.certifications': return 'प्रमाणपत्र';
			case 'guides.book_a_guide': return 'गाइड बुक करो';
			case 'guides.select_date': return 'तारीख चुनो';
			case 'guides.select_time': return 'समय चुनो';
			case 'guides.no_date_selected': return 'कोई तारीख नइ चुनल';
			case 'guides.no_time_selected': return 'कोई समय नइ चुनल';
			case 'guides.duration_hours': return 'समय (घंटा)';
			case 'guides.total_price': return 'कुल दाम';
			case 'guides.confirm_booking': return 'बुकिंग पक्का करो';
			case 'guides.booking_confirmed': return 'बुकिंग पक्का हो गेल!';
			case 'guides.booking_success': return '{name} के साथ तोर बुकिंग पक्का हो गेल!';
			case 'guides.confirmation_sent': return 'तोके अपन ईमेल आ फोन पर पुष्टि मिली।';
			case 'category_grid.all_destinations': return 'सब जगह';
			case 'category_grid.food_cuisine': return 'खाना आ व्यंजन';
			case 'category_grid.stays_hotels': return 'रहना आ होटल';
			case 'category_grid.no_destinations': return 'कोई जगह नइ मिलल';
			case 'category_grid.search_destinations': return 'जगह खोजो...';
			case 'category_grid.destinations_found': return '{count} जगह मिलल';
			case 'category_grid.no_results_for': return '"{query}" खातिर कुछ नइ मिलल';
			case 'category_grid.try_different': return 'दोसर खोज करो';
			case 'category_grid.error_prefix': return 'गड़बड़ी:';
			case 'interests_list.adventure': return 'रोमांच';
			case 'interests_list.cultural': return 'सांस्कृतिक';
			case 'interests_list.nature_wildlife': return 'प्रकृति आ जंगली जानवर';
			case 'interests_list.historical': return 'ऐतिहासिक';
			case 'interests_list.food_cuisine': return 'खाना आ व्यंजन';
			case 'interests_list.beach_relaxation': return 'समुद्र तट आ आराम';
			case 'interests_list.mountain_trekking': return 'पहाड़ ट्रेकिंग';
			case 'interests_list.spiritual': return 'आध्यात्मिक';
			case 'interests_list.shopping': return 'खरीदारी';
			case 'interests_list.nightlife': return 'नाइटलाइफ';
			case 'interests_list.photography': return 'फोटोग्राफी';
			case 'interests_list.architecture': return 'वास्तुकला';
			default: return null;
		}
	}
}

extension on _StringsMun {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'login.title': return 'लॉगिन';
			case 'login.mobile': return 'मोबाइल नंबर दो';
			case 'login.email': return 'ई-मेल ठिकाना';
			case 'login.password': return 'पासवर्ड';
			case 'login.forgot_password': return 'पासवर्ड हिलांग गेया ?';
			case 'login.login_button': return 'लॉगिन';
			case 'login.signup_prompt': return 'आम खाता बाको आ?';
			case 'login.signup_cta': return 'साइन अप';
			case 'login.role_prompt': return 'आगे सेन लागिद आम काम बाछाव';
			case 'login.tourist': return 'घुमनिया';
			case 'login.vendor': return 'बेपारी';
			case 'login.welcome_header': return 'जोहार...';
			case 'login.dept_header': return 'झारखंड घुमाक विभाग';
			case 'login.language': return 'रोड़';
			case 'login.enter_credentials': return 'दया कर के आम ईमेल आर पासवर्ड दो';
			case 'login.login_error': return 'लॉगिन में भुल होय गेया';
			case 'login.invalid_credentials': return 'भुल ईमेल नाहाक पासवर्ड';
			case 'login.too_many_attempts': return 'बहुत बार कोसिस होय गेया। तायोम फिर कोसिस करा';
			case 'home.welcome': return 'सहयात्री में आम जोहार';
			case 'home.greeting': return 'सहयात्री';
			case 'home.guest': return 'पाहुना';
			case 'home.explore_title': return 'झारखंड घुमाक';
			case 'home.explore_subtitle': return 'AI-संचालित डिजिटल घुमाक';
			case 'home.explore_cta': return 'नित घुमाक';
			case 'home.current_temp': return 'नितोक तापमान';
			case 'home.aqi': return 'हावा गुणवत्ता';
			case 'home.destinations': return 'जायगा';
			case 'home.see_all': return 'सब नेल';
			case 'home.category_nature': return 'बिर';
			case 'home.category_cultural': return 'संस्कृति';
			case 'home.category_adventure': return 'रोमांच';
			case 'home.category_food': return 'जोम';
			case 'home.arvr_title': return 'AR/VR अनुभव\nवर्चुअल झारखंड में हिजुक';
			case 'home.arvr_cta': return '360° नेल';
			case 'home.upcoming_events': return 'हिजुक वाला कार्यक्रम';
			case 'home.sos': return 'SOS';
			case 'home.recommended_for_you': return 'आम लागिद सिफारिस';
			case 'home.gallery': return 'गैलरी';
			case 'home.connect_with_jharkhand': return 'झारखंड संगे मेल';
			case 'home.explore_arrow': return 'घुमाक →';
			case 'home.weather': return 'मौसम';
			case 'home.air_quality': return 'हावा गुणवत्ता';
			case 'home.no_destinations': return 'कोय जायगा बाको आ';
			case 'map.title': return 'सहयात्री नक्शा';
			case 'map.search_hint': return 'जायगा सेंदरा...';
			case 'map.error_location_denied': return 'जायगा बाड़ बाय';
			case 'map.tooltip_current_location': return 'नितोक जायगा में सेन';
			case 'map.all_destinations': return 'जोतो जायगा';
			case 'map.load_failed': return 'जायगा लोड बाय होय पारल: {error}';
			case 'explore.appbar_title': return 'झारखंड घुमाक';
			case 'explore.search_hint': return 'जायगा सेंदरा';
			case 'explore.popular': return 'नामी जायगा';
			case 'explore.quick_links': return 'जालदी लिंक';
			case 'explore.quick_map': return 'नक्शा';
			case 'explore.quick_hotels': return 'होटल';
			case 'explore.quick_transport': return 'यातायात';
			case 'explore.quick_events': return 'कार्यक्रम';
			case 'explore.quick_services': return 'सेवा';
			case 'explore.quick_saved': return 'बाचाव आकाना';
			case 'explore.categories': return 'भाग';
			case 'explore.category_all': return 'सब';
			case 'explore.category_temples': return 'थान';
			case 'explore.category_waterfalls': return 'दाक झरना';
			case 'explore.category_hills': return 'बुरु';
			case 'explore.category_wildlife': return 'बिर जानवार';
			case 'explore.category_museums': return 'संग्रहालय';
			case 'explore.no_results': return 'कोय जायगा बाड़ बाय';
			case 'explore.try_different': return 'आर सेंदरा करा';
			case 'explore.recommended': return 'सिफारिस आकाना';
			case 'explore.card_betla_sub': return 'बाघ आर बिर जानवार लागिद नामी राष्ट्रीय उद्यान';
			case 'explore.card_rajrappa_sub': return 'दामोदर गाड़ा तीर में पुरान शक्ति पीठ';
			case 'dashboard.title': return 'डैशबोर्ड';
			case 'dashboard.welcome_back': return 'फिर जोहार';
			case 'dashboard.profile_completion': return 'प्रोफाइल पूरा';
			case 'dashboard.complete_profile': return 'बढ़िया सिफारिस लागिद प्रोफाइल पूरा करा';
			case 'dashboard.edit_profile': return 'प्रोफाइल बदला';
			case 'dashboard.stats': return 'आंकड़ा';
			case 'dashboard.total_listings': return 'सब लिस्टिंग';
			case 'dashboard.total_sales': return 'सब बिक्री';
			case 'dashboard.active_listings': return 'चालू लिस्टिंग';
			case 'dashboard.pending_orders': return 'बाकी ऑर्डर';
			case 'dashboard.average_rating': return 'औसत रेटिंग';
			case 'dashboard.active_bookings': return 'चालू बुकिंग';
			case 'dashboard.monthly_revenue': return 'चांदो में कमाई';
			case 'dashboard.revenue_this_month': return 'नोवा चांदो में कमाई';
			case 'dashboard.last_updated': return 'आखिर अपडेट';
			case 'dashboard.performance': return 'प्रदर्शन';
			case 'dashboard.view_analytics': return 'एनालिटिक्स नेल';
			case 'dashboard.order_completion_rate': return 'ऑर्डर पूरा होवाक दर';
			case 'dashboard.week_1': return 'हाप्ता 1';
			case 'dashboard.week_2': return 'हाप्ता 2';
			case 'dashboard.week_3': return 'हाप्ता 3';
			case 'dashboard.week_4': return 'हाप्ता 4';
			case 'dashboard.quick_actions': return 'जालदी काम';
			case 'dashboard.add_listing': return 'लिस्टिंग मेसा';
			case 'dashboard.manage_bookings': return 'बुकिंग संभाला';
			case 'dashboard.promote_business': return 'बेपार बाड़हाव';
			case 'dashboard.view_reviews': return 'समीक्षा नेल';
			case 'dashboard.recent_activity': return 'नावा गतिविधि';
			case 'dashboard.recent_bookings': return 'नावा बुकिंग';
			case 'dashboard.recent_reviews': return 'नावा समीक्षा';
			case 'dashboard.no_recent_activity': return 'कोय नावा गतिविधि बाको आ';
			case 'dashboard.notifications': return 'खबर';
			case 'dashboard.view_all': return 'सब नेल';
			case 'dashboard.mark_all_read': return 'सब पढ़ल मार्क करा';
			case 'dashboard.no_notifications': return 'कोय नावा खबर बाको आ';
			case 'emergency.title': return 'आपातकालीन सेवा';
			case 'emergency.subtitle': return 'मुसीबत में जालदी गोड़ो ला';
			case 'emergency.header': return 'आपातकालीन सेवा';
			case 'emergency.subheader': return 'मुसीबत में जालदी गोड़ो ला';
			case 'emergency.call_services': return 'आपातकालीन सेवा में फोन करा';
			case 'emergency.notify_contacts': return 'आपातकालीन संपर्क के खबर दा';
			case 'emergency.contacts_header': return 'आपातकालीन संपर्क';
			case 'emergency.police': return 'पुलिस';
			case 'emergency.medical': return 'दाक्तर';
			case 'emergency.fire_department': return 'सेंगेल बुझाव विभाग';
			case 'emergency.ambulance_services': return 'एम्बुलेंस सेवा';
			case 'emergency.disaster_management': return 'आपदा प्रबंधन';
			case 'emergency.ambulance': return 'एम्बुलेंस';
			case 'emergency.fire': return 'फायर ब्रिगेड';
			case 'emergency.hospital': return 'दाक्तर खाना';
			case 'emergency.tourist_police': return 'घुमनिया पुलिस';
			case 'emergency.helpline': return 'हेल्पलाइन';
			case 'emergency.women_helpline': return 'एरा हेल्पलाइन';
			case 'emergency.child_helpline': return 'होन हेल्पलाइन';
			case 'emergency.disaster': return 'आपदा प्रबंधन';
			case 'emergency.emergency_contacts': return 'आपातकालीन संपर्क';
			case 'emergency.tourist_helpline': return 'घुमनिया हेल्पलाइन';
			case 'emergency.personal_contacts': return 'आम संपर्क';
			case 'emergency.call_now': return 'नित फोन करा';
			case 'emergency.important_note': return 'जरूरी कथा';
			case 'emergency.emergency_note': return 'मुसीबत में तुरंत गोड़ो लागिद 112 डायल करा';
			case 'emergency.contact_picker_soon': return 'संपर्क बाछाव जालदी हिजुक आकाना!';
			case 'profile.title': return 'प्रोफाइल';
			case 'profile.edit_profile': return 'प्रोफाइल बदला';
			case 'profile.personal_info': return 'आम जानकारी';
			case 'profile.full_name': return 'पूरा नुतुम';
			case 'profile.email': return 'ईमेल';
			case 'profile.phone': return 'फोन';
			case 'profile.date_of_birth': return 'जानाम तारीख';
			case 'profile.gender': return 'लिंग';
			case 'profile.nationality': return 'राष्ट्रीयता';
			case 'profile.address': return 'ठिकाना';
			case 'profile.account': return 'खाता';
			case 'profile.country': return 'दिसोम';
			case 'profile.joined': return 'मेल आकाना';
			case 'profile.preferences': return 'पसंद';
			case 'profile.language': return 'रोड़';
			case 'profile.currency': return 'टाका';
			case 'profile.notifications': return 'खबर';
			case 'profile.email_notifications': return 'ईमेल खबर';
			case 'profile.push_notifications': return 'पुश खबर';
			case 'profile.security': return 'सुरक्षा';
			case 'profile.change_password': return 'पासवर्ड बदला';
			case 'profile.two_factor_auth': return 'दो-कारक प्रमाणीकरण';
			case 'profile.privacy_settings': return 'गोपनीयता सेटिंग';
			case 'profile.account_settings': return 'खाता सेटिंग';
			case 'profile.logout': return 'लॉगआउट';
			case 'profile.sign_out': return 'साइन आउट';
			case 'profile.delete_account': return 'खाता मेटाव';
			case 'profile.save_changes': return 'बदलाव बाचाव';
			case 'profile.cancel': return 'बंद करा';
			case 'profile.empty': return 'कोय डेटा बाको आ';
			case 'profile.settings_edit_profile': return 'प्रोफाइल बदला';
			case 'profile.settings_change_password': return 'पासवर्ड बदला';
			case 'profile.settings_notifications': return 'खबर';
			case 'profile.settings_about': return 'बारे में';
			case 'profile.male': return 'कोड़ा';
			case 'profile.female': return 'एरा';
			case 'profile.other': return 'आर';
			case 'profile.prefer_not_to_say': return 'बाय उदुक मन';
			case 'common.ok': return 'ठीक आ';
			case 'common.cancel': return 'बंद करा';
			case 'common.yes': return 'हां';
			case 'common.no': return 'बाय';
			case 'common.save': return 'बाचाव';
			case 'common.delete': return 'मेटाव';
			case 'common.edit': return 'बदला';
			case 'common.add': return 'मेसा';
			case 'common.search': return 'सेंदरा';
			case 'common.filter': return 'छांटा';
			case 'common.sort': return 'क्रम करा';
			case 'common.refresh': return 'रिफ्रेश करा';
			case 'common.loading': return 'लोड होय आकाना...';
			case 'common.error': return 'भुल';
			case 'common.success': return 'सफल';
			case 'common.warning': return 'चेतावनी';
			case 'common.info': return 'जानकारी';
			case 'common.close': return 'बंद करा';
			case 'common.back': return 'पाछे';
			case 'common.next': return 'आगे';
			case 'common.previous': return 'पहिले';
			case 'common.submit': return 'जमा करा';
			case 'common.retry': return 'फिर कोसिस करा';
			case 'common.skip': return 'छोड़ा';
			case 'common.continue_action': return 'जारी राखा';
			case 'common.finish': return 'खतम करा';
			case 'common.home': return 'ओड़ाक';
			case 'common.settings': return 'सेटिंग';
			case 'common.profile': return 'प्रोफाइल';
			case 'common.help': return 'गोड़ो';
			case 'common.about': return 'बारे में';
			case 'common.feedback': return 'फीडबैक';
			case 'common.rate_us': return 'रेट करा';
			case 'common.share': return 'हाटिंग करा';
			case 'common.logout': return 'लॉगआउट';
			case 'common.login': return 'लॉगिन';
			case 'common.register': return 'रजिस्टर करा';
			case 'common.welcome': return 'जोहार';
			case 'common.goodbye': return 'जोहार';
			case 'common.thank_you': return 'सरहाव';
			case 'common.please_wait': return 'दया कर के रुका...';
			case 'common.no_internet': return 'इंटरनेट बाको आ';
			case 'common.server_error': return 'सर्वर में भुल। फिर कोसिस करा।';
			case 'common.something_went_wrong': return 'किछु भुल होय गेया';
			case 'common.try_again': return 'फिर कोसिस करा';
			case 'common.bottom_nav.home': return 'ओड़ाक';
			case 'common.bottom_nav.map': return 'नक्शा';
			case 'common.bottom_nav.explore': return 'घुमाक';
			case 'common.bottom_nav.dashboard': return 'डैशबोर्ड';
			case 'common.bottom_nav.emergency': return 'आपातकालीन';
			case 'common.bottom_nav.profile': return 'प्रोफाइल';
			case 'common.bottom_nav.listing': return 'लिस्टिंग';
			case 'common.bottom_nav.orders': return 'ऑर्डर';
			case 'common.bottom_nav.marketplace': return 'हाट';
			case 'common.bottom_nav.chat': return 'गालमाराव';
			case 'destination.about': return 'बारे में';
			case 'destination.opening_hours': return 'खुलाक समय';
			case 'destination.open_24_7': return '24/7 खुला आ';
			case 'destination.entry_fee': return 'प्रवेश शुल्क';
			case 'destination.free_entry': return 'मुफ्त प्रवेश';
			case 'destination.adult': return 'बड़का';
			case 'destination.child': return 'होन';
			case 'destination.foreigner': return 'विदेशी';
			case 'destination.id_required': return 'पहचान पत्र लागिद';
			case 'destination.id_proof_required': return 'पहचान प्रमाण लागिद';
			case 'destination.id_proof_note': return 'प्रवेश लागिद सरकारी पहचान पत्र आना';
			case 'destination.location_details': return 'जायगा बारे में';
			case 'destination.address': return 'ठिकाना';
			case 'destination.coordinates': return 'निर्देशांक';
			case 'destination.map': return 'नक्शा';
			case 'destination.get_directions': return 'रास्ता नेल';
			case 'destination.add_to_trip': return 'घुमाक में मेसा';
			case 'destination.reviews': return 'समीक्षा';
			case 'destination.write_review': return 'समीक्षा लिखा';
			case 'destination.your_rating': return 'आम रेटिंग';
			case 'destination.review_placeholder': return 'आम अनुभव उदुक...';
			case 'destination.submit_review': return 'समीक्षा जमा करा';
			case 'destination.update_review': return 'समीक्षा अपडेट करा';
			case 'destination.no_reviews': return 'नितोक कोय समीक्षा बाको आ';
			case 'destination.be_first_review': return 'पहिला समीक्षा लिखा!';
			case 'destination.helpful': return 'गोड़ोवाला';
			case 'destination.report': return 'रिपोर्ट करा';
			case 'destination.edit_review': return 'चेत में आम समीक्षा बदला';
			case 'destination.select_rating': return 'रेटिंग बाछाव';
			case 'destination.review_submitted': return 'समीक्षा जमा होय गेया!';
			case 'destination.review_updated': return 'समीक्षा अपडेट होय गेया!';
			case 'destination.open_in_maps': return 'नक्शा में खोला';
			case 'destination.you': return 'आम';
			case 'itinerary.title': return 'आम घुमाक योजना';
			case 'itinerary.add_activity': return 'काम मेसा';
			case 'itinerary.edit_activity': return 'काम बदला';
			case 'itinerary.delete_activity': return 'काम मेटाव';
			case 'itinerary.day': return 'दिन';
			case 'itinerary.morning': return 'सेता';
			case 'itinerary.afternoon': return 'तिकिन';
			case 'itinerary.evening': return 'आयुब';
			case 'itinerary.night': return 'नीदा';
			case 'itinerary.duration': return 'समय';
			case 'itinerary.notes': return 'नोट';
			case 'itinerary.save_itinerary': return 'योजना बाचाव';
			case 'itinerary.share_itinerary': return 'योजना हाटिंग करा';
			case 'itinerary.download_pdf': return 'PDF डाउनलोड करा';
			case 'itinerary.add_to_calendar': return 'कैलेंडर में मेसा';
			case 'itinerary.opening_calendar': return 'Google कैलेंडर खुलाक आकाना...';
			case 'itinerary.feature_coming_soon': return 'सुविधा जालदी हिजुक आकाना';
			case 'itinerary.select_dates_first': return 'पहिले आम घुमाक तारीख बाछाव।';
			case 'itinerary.trip_added_success': return 'घुमाक Google कैलेंडर में मेसा होय गेया!';
			case 'itinerary.calendar_opened_success': return 'Google कैलेंडर खुला होय गेया!';
			case 'itinerary.add_manually_title': return 'Google कैलेंडर में आपे मेसा';
			case 'itinerary.add_manually_step1': return '1. Google कैलेंडर ऐप खोला नाहाक calendar.google.com में सेन';
			case 'itinerary.add_manually_step2': return '2. नावा इवेंट बानाव लागिद "+" में क्लिक करा';
			case 'itinerary.add_manually_step3': return '3. नोवा विवरण इस्तेमाल करा:';
			case 'itinerary.event_title': return 'नुतुम: सहयात्री घुमाक - झारखंड रोमांच';
			case 'itinerary.event_location': return 'जायगा: झारखंड, भारत';
			case 'itinerary.event_copied': return 'इवेंट विवरण कॉपी होय गेया!';
			case 'itinerary.pdf_saved': return 'PDF बाचाव होय गेया आर हाटिंग लागिद तैयार!';
			case 'itinerary.pdf_error': return 'PDF बाय बाना पारल। फिर कोसिस करा।';
			case 'itinerary.bookmarked_success': return 'घुमाक योजना बुकमार्क होय गेया!';
			case 'itinerary.add_coming_soon': return 'मेसा सुविधा जालदी हिजुक आकाना';
			case 'itinerary.edit_coming_soon': return 'बदला सुविधा जालदी हिजुक आकाना';
			case 'itinerary.adding_to_calendar': return 'Google कैलेंडर में काम मेसाक आकाना...';
			case 'itinerary.all_added_success': return 'जोतो घुमाक काम Google कैलेंडर में मेसा होय गेया!';
			case 'itinerary.some_failed': return '{count} काम बाय मेसा होय पारल। Google कैलेंडर नेल।';
			case 'itinerary.opening_browser': return 'ब्राउज़र में Google कैलेंडर खुलाक आकाना...';
			case 'itinerary.calendar_error': return 'Google कैलेंडर बाय खुला पारल। आपे इवेंट मेसा।';
			case 'itinerary.add_manually_warning': return 'घुमाक योजना Google कैलेंडर में आपे मेसा।';
			case 'itinerary.jharkhand_adventure': return 'झारखंड रोमांच';
			case 'itinerary.sahayatri_travel_plan': return 'सहयात्री घुमाक योजना';
			case 'itinerary.save_as_pdf': return 'PDF में बाचाव';
			case 'stay_food.title': return 'थिराक आर जोम';
			case 'stay_food.hotels': return 'होटल';
			case 'stay_food.restaurants': return 'रेस्तरां';
			case 'stay_food.homestays': return 'होमस्टे';
			case 'stay_food.resorts': return 'रिसॉर्ट';
			case 'stay_food.no_items': return 'किछु बाड़ बाय';
			case 'stay_food.book_now': return 'नित बुक करा';
			case 'stay_food.view_details': return 'विवरण नेल';
			case 'stay_food.price_per_night': return 'नीदा में';
			case 'stay_food.opening_booking': return 'बुकिंग पेज खुलाक आकाना...';
			case 'marketplace.title': return 'झारखंड घुमाक हाट';
			case 'marketplace.handicrafts': return 'हस्तशिल्प';
			case 'marketplace.souvenirs': return 'यादगार';
			case 'marketplace.local_products': return 'आपनार सामान';
			case 'marketplace.add_to_cart': return 'कार्ट में मेसा';
			case 'marketplace.cart_coming_soon': return 'कार्ट जालदी हिजुक आकाना!';
			case 'marketplace.buy_now': return 'नित किना';
			case 'marketplace.price': return 'दाम';
			case 'marketplace.featured_items': return 'खास सामान';
			case 'marketplace.popular_handicrafts': return 'नामी हस्तशिल्प';
			case 'marketplace.view_cart': return 'कार्ट नेल';
			case 'marketplace.search_placeholder': return 'हस्तशिल्प, कार्यक्रम, थिराक सेंदरा....';
			case 'chat.title': return 'AI गोड़ोवाला';
			case 'chat.type_message': return 'संदेश लिखा...';
			case 'chat.send': return 'पाठाव';
			case 'chat.view_fullscreen': return 'पूरा स्क्रीन नेल आर बाचाव';
			case 'chat.clear_chat': return 'चैट साफ करा';
			case 'chat.ai_thinking': return 'AI सोचाक आकाना...';
			case 'chat.chatbot_title': return 'सहयात्री चैटबॉट';
			case 'chat.generated_itinerary': return 'बानाव आकाना घुमाक योजना';
			case 'chat.ask_placeholder': return 'झारखंड घुमाक बारे में पुछा...';
			case 'bookmarks.title': return 'बुकमार्क आकाना घुमाक';
			case 'bookmarks.remove_bookmark': return 'बुकमार्क मेटाव?';
			case 'bookmarks.remove_confirm': return 'नोवा घुमाक बुकमार्क रेन मेटाव होय जाय।';
			case 'bookmarks.remove': return 'मेटाव';
			case 'bookmarks.bookmark_removed': return 'बुकमार्क मेटाव होय गेया';
			case 'bookmarks.empty_title': return 'नितोक कोय बुकमार्क आकाना घुमाक बाको आ';
			case 'bookmarks.empty_subtitle': return 'नेल लागिद प्लानर नाहाक चैट रेन घुमाक बाचाव।';
			case 'dialogs.exit_app': return 'ऐप रेन बाहिर सेन?';
			case 'dialogs.exit_confirm': return 'आम ऐप रेन बाहिर सेन मन आ?';
			case 'dialogs.select_language': return 'रोड़ बाछाव';
			case 'dialogs.confirm': return 'पक्का करा';
			case 'dialogs.are_you_sure': return 'आम पक्का आ?';
			case 'weather.current_temp': return 'नितोक तापमान';
			case 'weather.feels_like': return 'लागाक आकाना';
			case 'weather.humidity': return 'नमी';
			case 'weather.wind_speed': return 'हावा गति';
			case 'weather.weather_unavailable': return 'मौसम डेटा बाको आ';
			case 'errors.load_failed': return 'लोड बाय होय पारल';
			case 'errors.network_error': return 'नेटवर्क भुल';
			case 'errors.try_again': return 'फिर कोसिस करा';
			case 'errors.could_not_launch': return 'खोला बाय होय पारल';
			case 'errors.error_launching': return 'लिंक खोला में भुल';
			case 'errors.weather_unavailable': return 'मौसम डेटा बाको आ: {error}';
			case 'errors.could_not_launch_url': return '{url} खोला बाय होय पारल';
			case 'errors.error_launching_link': return 'लिंक खोला में भुल: {error}';
			case 'errors.generic_error': return 'भुल: {error}';
			case 'actions.view': return 'नेल';
			case 'actions.view_all': return 'सब नेल';
			case 'actions.see_all': return 'सब नेल';
			case 'actions.retry': return 'फिर कोसिस करा';
			case 'actions.refresh': return 'रिफ्रेश करा';
			case 'actions.share': return 'हाटिंग करा';
			case 'actions.save': return 'बाचाव';
			case 'actions.cancel': return 'बंद करा';
			case 'actions.confirm': return 'पक्का करा';
			case 'actions.done': return 'होय गेया';
			case 'actions.apply': return 'लागाव';
			case 'actions.clear': return 'साफ करा';
			case 'actions.register': return 'रजिस्टर करा';
			case 'actions.continue_btn': return 'जारी राखा';
			case 'actions.next': return 'आगे';
			case 'actions.previous': return 'पहिले';
			case 'actions.get_started': return 'सुरु करा';
			case 'actions.close': return 'बंद करा';
			case 'actions.copy_details': return 'विवरण कॉपी करा';
			case 'ai_planner.title': return 'AI घुमाक योजनाकार';
			case 'ai_planner.describe_trip': return 'आम मनपसंद घुमाक उदुक';
			case 'ai_planner.trip_placeholder': return 'जेलेका, आइंज 3 दिन में दाक झरना आर थान घुमाक मन...';
			case 'ai_planner.generate': return 'घुमाक योजना बानाव';
			case 'ai_planner.generating': return 'आम ठीक घुमाक योजना बानाक आकाना...';
			case 'ai_planner.regenerate': return 'फिर बानाव';
			case 'ai_planner.save_plan': return 'योजना बाचाव';
			case 'ai_planner.step_of': return 'चरण {current} में {total}';
			case 'ai_planner.select_dates': return 'आम घुमाक तारीख बाछाव';
			case 'ai_planner.choose_interests': return 'आम पसंद बाछाव';
			case 'ai_planner.set_budget': return 'आम बजट सेट करा आर नेल';
			case 'ai_planner.select_travel_dates': return 'आम घुमाक तारीख बाछाव';
			case 'ai_planner.choose_when': return 'बाछाव ओकते घुमाक मन';
			case 'ai_planner.start_date': return 'सुरु तारीख';
			case 'ai_planner.end_date': return 'खतम तारीख';
			case 'ai_planner.select_start_date': return 'सुरु तारीख बाछाव';
			case 'ai_planner.select_end_date': return 'खतम तारीख बाछाव';
			case 'ai_planner.select_interests': return 'आम पसंद बाछाव';
			case 'ai_planner.select_multiple': return 'बाछाव चिका करा मन (बाड़ती बाछाव)';
			case 'ai_planner.set_your_budget': return 'आम बजट सेट करा';
			case 'ai_planner.enter_budget': return 'घुमाक लागिद आम अंदाजा बजट दो';
			case 'ai_planner.budget_inr': return 'बजट (INR)';
			case 'ai_planner.enter_your_budget': return 'आम बजट दो';
			case 'ai_planner.trip_summary': return 'घुमाक सारांश';
			case 'ai_planner.dates': return 'तारीख';
			case 'ai_planner.interests': return 'पसंद';
			case 'ai_planner.budget': return 'बजट';
			case 'ai_planner.add_to_calendar': return 'कैलेंडर में मेसा';
			case 'ai_planner.calendar_success': return 'घुमाक Google कैलेंडर में मेसा होय गेया!';
			case 'ai_planner.calendar_opened': return 'Google कैलेंडर खुला होय गेया!';
			case 'ai_planner.select_both_dates': return 'बार तारीख बाछाव।';
			case 'ai_planner.select_one_interest': return 'कम में कम मित पसंद बाछाव।';
			case 'ai_planner.add_manually': return 'Google कैलेंडर में आपे मेसा';
			case 'ai_planner.add_manually_desc': return 'इवेंट आपे मेसा';
			case 'ai_planner.open_calendar': return 'Google कैलेंडर ऐप खोला नाहाक calendar.google.com में सेन';
			case 'ai_planner.click_create': return 'नावा इवेंट बानाव लागिद "+" में क्लिक करा';
			case 'ai_planner.use_details': return 'नोवा विवरण इस्तेमाल करा';
			case 'ai_planner.event_copied': return 'इवेंट विवरण कॉपी होय गेया!';
			case 'vendor.enter_name': return 'आम पूरा नुतुम दो';
			case 'vendor.enter_phone': return 'आम फोन नंबर दो';
			case 'vendor.enter_email': return 'आम ईमेल ठिकाना दो';
			case 'vendor.category_artisan': return 'कारीगर';
			case 'vendor.category_homestay': return 'होमस्टे';
			case 'vendor.category_food': return 'जोम वाला';
			case 'vendor.category_guide': return 'संस्कृति गाइड';
			case 'onboarding.your_interests': return 'आम पसंद';
			case 'onboarding.what_do_you_love': return 'आम चिका मन?';
			case 'onboarding.select_few_interests': return 'आम अनुभव बढ़िया बानाव लागिद किछु पसंद बाछाव।';
			case 'onboarding.interest_nature': return 'बिर';
			case 'onboarding.interest_culture': return 'संस्कृति';
			case 'onboarding.interest_adventure': return 'रोमांच';
			case 'onboarding.interest_spiritual': return 'आध्यात्मिक';
			case 'onboarding.interest_wildlife': return 'बिर जानवार';
			case 'onboarding.interest_food': return 'जोम';
			case 'onboarding.interest_history': return 'इतिहास';
			case 'onboarding.interest_trekking': return 'ट्रेकिंग';
			case 'onboarding.find_guides': return 'माहिर गाइड सेंदरा';
			case 'onboarding.connect_guides': return 'आम अनुभव लागिद सत्यापित आपनार गाइड संगे मेल।';
			case 'onboarding.stay_safe': return 'सुरक्षित थिरा';
			case 'onboarding.safety_features': return 'बिना चिंता घुमाक लागिद SOS आर सुरक्षा सुविधा।';
			case 'onboarding.discover_culture': return 'संस्कृति सेंदरा';
			case 'onboarding.immerse_heritage': return 'आदिवासी विरासत आर परब में डूबा।';
			case 'guides.find_guide': return 'गाइड सेंदरा';
			case 'guides.no_guides_match': return 'आम फ़िल्टर रेन कोय गाइड बाड़ बाय';
			case 'guides.per_hour': return '/घंटा';
			case 'guides.years_exp': return 'सेरमा अनुभव';
			case 'guides.contact_guide': return 'गाइड संगे संपर्क करा';
			case 'guides.filter_guides': return 'गाइड फ़िल्टर करा';
			case 'guides.min_rating': return 'कम में कम रेटिंग';
			case 'guides.max_price': return 'घंटा में बाड़ती दाम';
			case 'guides.apply_filters': return 'फ़िल्टर लागाव';
			case 'guides.about': return 'बारे में';
			case 'guides.certifications': return 'प्रमाणपत्र';
			case 'guides.book_a_guide': return 'गाइड बुक करा';
			case 'guides.select_date': return 'तारीख बाछाव';
			case 'guides.select_time': return 'समय बाछाव';
			case 'guides.no_date_selected': return 'कोय तारीख बाछाव बाय';
			case 'guides.no_time_selected': return 'कोय समय बाछाव बाय';
			case 'guides.duration_hours': return 'समय (घंटा)';
			case 'guides.total_price': return 'जोतो दाम';
			case 'guides.confirm_booking': return 'बुकिंग पक्का करा';
			case 'guides.booking_confirmed': return 'बुकिंग पक्का होय गेया!';
			case 'guides.booking_success': return '{name} संगे आम बुकिंग पक्का होय गेया!';
			case 'guides.confirmation_sent': return 'आम ईमेल आर फोन में पुष्टि हिजुक।';
			case 'category_grid.all_destinations': return 'जोतो जायगा';
			case 'category_grid.food_cuisine': return 'जोम आर व्यंजन';
			case 'category_grid.stays_hotels': return 'थिराक आर होटल';
			case 'category_grid.no_destinations': return 'कोय जायगा बाड़ बाय';
			case 'category_grid.search_destinations': return 'जायगा सेंदरा...';
			case 'category_grid.destinations_found': return '{count} जायगा बाड़ आकाना';
			case 'category_grid.no_results_for': return '"{query}" लागिद किछु बाड़ बाय';
			case 'category_grid.try_different': return 'आर सेंदरा करा';
			case 'category_grid.error_prefix': return 'भुल:';
			case 'interests_list.adventure': return 'रोमांच';
			case 'interests_list.cultural': return 'सांस्कृतिक';
			case 'interests_list.nature_wildlife': return 'बिर आर बिर जानवार';
			case 'interests_list.historical': return 'ऐतिहासिक';
			case 'interests_list.food_cuisine': return 'जोम आर व्यंजन';
			case 'interests_list.beach_relaxation': return 'समुद्र तीर आर आराम';
			case 'interests_list.mountain_trekking': return 'बुरु ट्रेकिंग';
			case 'interests_list.spiritual': return 'आध्यात्मिक';
			case 'interests_list.shopping': return 'किना';
			case 'interests_list.nightlife': return 'नाइटलाइफ';
			case 'interests_list.photography': return 'फोटोग्राफी';
			case 'interests_list.architecture': return 'वास्तुकला';
			case 'signup.title': return 'खाता बानाव';
			case 'signup.subtitle': return 'साइन अप लागिद विवरण भरा';
			case 'signup.i_am_a': return 'आइंज मित';
			case 'signup.confirm_password': return 'पासवर्ड पक्का करा';
			case 'signup.already_have_account': return 'पहिले रेन खाता आ? ';
			case 'signup.signup_error': return 'साइन अप में भुल होय गेया';
			case 'language_picker.change_language': return 'रोड़ बदला';
			case 'language_picker.jharkhand_languages': return '— झारखंड रोड़ —';
			case 'language_picker.other_languages': return '— आर रोड़ —';
			case 'arvr.panoview': return 'पैनोव्यू';
			case 'arvr.ar_view': return 'AR नेल';
			case 'price.per_hour': return '₹{amount}/घंटा';
			case 'price.currency': return '₹{amount}';
			case 'price.range_min': return '₹0';
			case 'price.range_max': return '₹2000';
			default: return null;
		}
	}
}

extension on _StringsNgp {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'login.title': return 'लॉगिन';
			case 'login.mobile': return 'मोबाइल नंबर डालो';
			case 'login.email': return 'ई-मेल पता';
			case 'login.password': return 'पासवर्ड';
			case 'login.forgot_password': return 'पासवर्ड भुला गेलो ?';
			case 'login.login_button': return 'लॉगिन';
			case 'login.signup_prompt': return 'तोर खाता नइखे?';
			case 'login.signup_cta': return 'साइन अप करो';
			case 'login.role_prompt': return 'आगे बढ़े खातिर अपन काम चुनो';
			case 'login.tourist': return 'घुमनिहार';
			case 'login.vendor': return 'बेपारी';
			case 'login.welcome_header': return 'स्वागत हे...';
			case 'login.dept_header': return 'झारखंड पर्यटन विभाग';
			case 'login.language': return 'भाषा';
			case 'login.enter_credentials': return 'मेहरबानी कर के अपन ईमेल आ पासवर्ड डालो';
			case 'login.login_error': return 'लॉगिन में गड़बड़ी हो गेल';
			case 'login.invalid_credentials': return 'गलत ईमेल या पासवर्ड';
			case 'login.too_many_attempts': return 'बहुत बार कोशिश हो गेल। बाद में फिर कोशिश करो';
			case 'home.welcome': return 'सहयात्री में तोर स्वागत हे';
			case 'home.greeting': return 'सहयात्री';
			case 'home.guest': return 'पाहुन';
			case 'home.explore_title': return 'झारखंड घुमो';
			case 'home.explore_subtitle': return 'AI-संचालित डिजिटल पर्यटन';
			case 'home.explore_cta': return 'अभी घुमो';
			case 'home.current_temp': return 'अभी के तापमान';
			case 'home.aqi': return 'हवा गुणवत्ता';
			case 'home.destinations': return 'जगह सब';
			case 'home.see_all': return 'सब देखो';
			case 'home.category_nature': return 'प्रकृति';
			case 'home.category_cultural': return 'संस्कृति';
			case 'home.category_adventure': return 'रोमांच';
			case 'home.category_food': return 'खाना-पीना';
			case 'home.arvr_title': return 'AR/VR अनुभव\nवर्चुअल झारखंड में आओ';
			case 'home.arvr_cta': return '360° देखो';
			case 'home.upcoming_events': return 'आवे वाला कार्यक्रम';
			case 'home.sos': return 'SOS';
			case 'map.title': return 'सहयात्री नक्शा';
			case 'map.search_hint': return 'जगह खोजो...';
			case 'map.error_location_denied': return 'जगह नइ मिलल';
			case 'map.tooltip_current_location': return 'अभी के जगह पर जाओ';
			case 'explore.appbar_title': return 'झारखंड घुमो';
			case 'explore.search_hint': return 'जगह खोजो';
			case 'explore.popular': return 'मशहूर जगह';
			case 'explore.quick_links': return 'जल्दी लिंक';
			case 'explore.quick_map': return 'नक्शा';
			case 'explore.quick_hotels': return 'होटल';
			case 'explore.quick_transport': return 'यातायात';
			case 'explore.quick_events': return 'कार्यक्रम';
			case 'explore.quick_services': return 'सेवा';
			case 'explore.quick_saved': return 'बचाइल';
			case 'explore.categories': return 'श्रेणी';
			case 'explore.category_all': return 'सब';
			case 'explore.category_temples': return 'मंदिर';
			case 'explore.category_waterfalls': return 'झरना';
			case 'explore.category_hills': return 'पहाड़';
			case 'explore.category_wildlife': return 'जंगली जानवर';
			case 'explore.category_museums': return 'संग्रहालय';
			case 'explore.no_results': return 'कोई जगह नइ मिलल';
			case 'explore.try_different': return 'दोसर खोज करो';
			case 'explore.recommended': return 'सिफारिश कइल';
			case 'explore.card_betla_sub': return 'बाघ आ जंगली जानवर खातिर मशहूर राष्ट्रीय उद्यान';
			case 'explore.card_rajrappa_sub': return 'दामोदर नदी के किनारे पुरान शक्ति पीठ';
			case 'dashboard.title': return 'डैशबोर्ड';
			case 'dashboard.welcome_back': return 'फिर से स्वागत हे';
			case 'dashboard.profile_completion': return 'प्रोफाइल पूरा';
			case 'dashboard.complete_profile': return 'बढ़िया सिफारिश खातिर प्रोफाइल पूरा करो';
			case 'dashboard.edit_profile': return 'प्रोफाइल बदलो';
			case 'dashboard.stats': return 'आंकड़ा';
			case 'dashboard.total_listings': return 'कुल लिस्टिंग';
			case 'dashboard.total_sales': return 'कुल बिक्री';
			case 'dashboard.active_listings': return 'चालू लिस्टिंग';
			case 'dashboard.pending_orders': return 'बाकी ऑर्डर';
			case 'dashboard.average_rating': return 'औसत रेटिंग';
			case 'dashboard.active_bookings': return 'चालू बुकिंग';
			case 'dashboard.monthly_revenue': return 'महीना के कमाई';
			case 'dashboard.revenue_this_month': return 'एह महीना के कमाई';
			case 'dashboard.last_updated': return 'आखिरी अपडेट';
			case 'dashboard.performance': return 'प्रदर्शन';
			case 'dashboard.view_analytics': return 'एनालिटिक्स देखो';
			case 'dashboard.order_completion_rate': return 'ऑर्डर पूरा होवे के दर';
			case 'dashboard.week_1': return 'हफ्ता 1';
			case 'dashboard.week_2': return 'हफ्ता 2';
			case 'dashboard.week_3': return 'हफ्ता 3';
			case 'dashboard.week_4': return 'हफ्ता 4';
			case 'dashboard.quick_actions': return 'जल्दी काम';
			case 'dashboard.add_listing': return 'लिस्टिंग जोड़ो';
			case 'dashboard.manage_bookings': return 'बुकिंग संभालो';
			case 'dashboard.promote_business': return 'बेपार बढ़ाओ';
			case 'dashboard.view_reviews': return 'समीक्षा देखो';
			case 'dashboard.recent_activity': return 'हाल के गतिविधि';
			case 'dashboard.recent_bookings': return 'हाल के बुकिंग';
			case 'dashboard.recent_reviews': return 'हाल के समीक्षा';
			case 'dashboard.no_recent_activity': return 'कोई हाल के गतिविधि नइखे';
			case 'dashboard.notifications': return 'खबर';
			case 'dashboard.view_all': return 'सब देखो';
			case 'dashboard.mark_all_read': return 'सब पढ़ल मार्क करो';
			case 'dashboard.no_notifications': return 'कोई नया खबर नइखे';
			case 'emergency.title': return 'आपातकालीन सेवा';
			case 'emergency.subtitle': return 'मुसीबत में जल्दी मदद लो';
			case 'emergency.header': return 'आपातकालीन सेवा';
			case 'emergency.subheader': return 'मुसीबत में जल्दी मदद लो';
			case 'emergency.call_services': return 'आपातकालीन सेवा के फोन करो';
			case 'emergency.notify_contacts': return 'आपातकालीन संपर्क के बताओ';
			case 'emergency.contacts_header': return 'आपातकालीन संपर्क';
			case 'emergency.police': return 'पुलिस';
			case 'emergency.medical': return 'डॉक्टर';
			case 'emergency.fire_department': return 'आग बुझावे वाला विभाग';
			case 'emergency.ambulance_services': return 'एम्बुलेंस सेवा';
			case 'emergency.disaster_management': return 'आपदा प्रबंधन';
			case 'emergency.ambulance': return 'एम्बुलेंस';
			case 'emergency.fire': return 'फायर ब्रिगेड';
			case 'emergency.hospital': return 'अस्पताल';
			case 'emergency.tourist_police': return 'घुमनिहार पुलिस';
			case 'emergency.helpline': return 'हेल्पलाइन';
			case 'emergency.women_helpline': return 'महिला हेल्पलाइन';
			case 'emergency.child_helpline': return 'बच्चा हेल्पलाइन';
			case 'emergency.disaster': return 'आपदा प्रबंधन';
			case 'emergency.emergency_contacts': return 'आपातकालीन संपर्क';
			case 'emergency.tourist_helpline': return 'घुमनिहार हेल्पलाइन';
			case 'emergency.personal_contacts': return 'अपन संपर्क';
			case 'emergency.call_now': return 'अभी फोन करो';
			case 'emergency.important_note': return 'जरूरी बात';
			case 'emergency.emergency_note': return 'मुसीबत में तुरंत मदद खातिर 112 डायल करो';
			case 'profile.title': return 'प्रोफाइल';
			case 'profile.edit_profile': return 'प्रोफाइल बदलो';
			case 'profile.personal_info': return 'अपन जानकारी';
			case 'profile.full_name': return 'पूरा नाम';
			case 'profile.email': return 'ईमेल';
			case 'profile.phone': return 'फोन';
			case 'profile.date_of_birth': return 'जनम तारीख';
			case 'profile.gender': return 'लिंग';
			case 'profile.nationality': return 'राष्ट्रीयता';
			case 'profile.address': return 'पता';
			case 'profile.account': return 'खाता';
			case 'profile.country': return 'देश';
			case 'profile.joined': return 'जुड़ल';
			case 'profile.preferences': return 'पसंद';
			case 'profile.language': return 'भाषा';
			case 'profile.currency': return 'पइसा';
			case 'profile.notifications': return 'खबर';
			case 'profile.email_notifications': return 'ईमेल खबर';
			case 'profile.push_notifications': return 'पुश खबर';
			case 'profile.security': return 'सुरक्षा';
			case 'profile.change_password': return 'पासवर्ड बदलो';
			case 'profile.two_factor_auth': return 'दो-कारक प्रमाणीकरण';
			case 'profile.privacy_settings': return 'गोपनीयता सेटिंग';
			case 'profile.account_settings': return 'खाता सेटिंग';
			case 'profile.logout': return 'लॉगआउट';
			case 'profile.sign_out': return 'साइन आउट';
			case 'profile.delete_account': return 'खाता हटाओ';
			case 'profile.save_changes': return 'बदलाव बचाओ';
			case 'profile.cancel': return 'रद्द करो';
			case 'profile.empty': return 'कोई डेटा नइखे';
			case 'profile.settings_edit_profile': return 'प्रोफाइल बदलो';
			case 'profile.settings_change_password': return 'पासवर्ड बदलो';
			case 'profile.settings_notifications': return 'खबर';
			case 'profile.settings_about': return 'बारे में';
			case 'profile.male': return 'मरद';
			case 'profile.female': return 'मेहरारू';
			case 'profile.other': return 'अन्य';
			case 'profile.prefer_not_to_say': return 'नइ बताना चाहो';
			case 'common.ok': return 'ठीक हे';
			case 'common.cancel': return 'रद्द करो';
			case 'common.yes': return 'हां';
			case 'common.no': return 'नइ';
			case 'common.save': return 'बचाओ';
			case 'common.delete': return 'हटाओ';
			case 'common.edit': return 'बदलो';
			case 'common.add': return 'जोड़ो';
			case 'common.search': return 'खोजो';
			case 'common.filter': return 'छांटो';
			case 'common.sort': return 'क्रम करो';
			case 'common.refresh': return 'रिफ्रेश करो';
			case 'common.loading': return 'लोड हो रहल हे...';
			case 'common.error': return 'गड़बड़ी';
			case 'common.success': return 'सफल';
			case 'common.warning': return 'चेतावनी';
			case 'common.info': return 'जानकारी';
			case 'common.close': return 'बंद करो';
			case 'common.back': return 'पीछे';
			case 'common.next': return 'आगे';
			case 'common.previous': return 'पहिले';
			case 'common.submit': return 'जमा करो';
			case 'common.retry': return 'फिर कोशिश करो';
			case 'common.skip': return 'छोड़ो';
			case 'common.continue_action': return 'जारी रखो';
			case 'common.finish': return 'खतम करो';
			case 'common.home': return 'घर';
			case 'common.settings': return 'सेटिंग';
			case 'common.profile': return 'प्रोफाइल';
			case 'common.help': return 'मदद';
			case 'common.about': return 'बारे में';
			case 'common.feedback': return 'फीडबैक';
			case 'common.rate_us': return 'रेट करो';
			case 'common.share': return 'बांटो';
			case 'common.logout': return 'लॉगआउट';
			case 'common.login': return 'लॉगिन';
			case 'common.register': return 'रजिस्टर करो';
			case 'common.welcome': return 'स्वागत हे';
			case 'common.goodbye': return 'जोहार';
			case 'common.thank_you': return 'धन्यवाद';
			case 'common.please_wait': return 'मेहरबानी कर के रुको...';
			case 'common.no_internet': return 'इंटरनेट नइखे';
			case 'common.server_error': return 'सर्वर में गड़बड़ी। फिर कोशिश करो।';
			case 'common.something_went_wrong': return 'कुछ गड़बड़ हो गेल';
			case 'common.try_again': return 'फिर कोशिश करो';
			case 'common.bottom_nav.home': return 'घर';
			case 'common.bottom_nav.map': return 'नक्शा';
			case 'common.bottom_nav.explore': return 'घुमो';
			case 'common.bottom_nav.dashboard': return 'डैशबोर्ड';
			case 'common.bottom_nav.emergency': return 'आपातकालीन';
			case 'common.bottom_nav.profile': return 'प्रोफाइल';
			case 'common.bottom_nav.listing': return 'लिस्टिंग';
			case 'common.bottom_nav.orders': return 'ऑर्डर';
			case 'common.bottom_nav.marketplace': return 'बाजार';
			case 'common.bottom_nav.chat': return 'बात-चीत';
			case 'destination.about': return 'बारे में';
			case 'destination.opening_hours': return 'खुले के समय';
			case 'destination.open_24_7': return '24/7 खुला हे';
			case 'destination.entry_fee': return 'प्रवेश शुल्क';
			case 'destination.free_entry': return 'मुफ्त प्रवेश';
			case 'destination.adult': return 'बड़का';
			case 'destination.child': return 'छोटका';
			case 'destination.foreigner': return 'विदेशी';
			case 'destination.id_required': return 'पहचान पत्र चाही';
			case 'destination.id_proof_required': return 'पहचान प्रमाण चाही';
			case 'destination.id_proof_note': return 'प्रवेश खातिर सरकारी पहचान पत्र लेके आओ';
			case 'destination.location_details': return 'जगह के बारे में';
			case 'destination.address': return 'पता';
			case 'destination.coordinates': return 'निर्देशांक';
			case 'destination.map': return 'नक्शा';
			case 'destination.get_directions': return 'रास्ता देखो';
			case 'destination.add_to_trip': return 'यात्रा में जोड़ो';
			case 'destination.reviews': return 'समीक्षा';
			case 'destination.write_review': return 'समीक्षा लिखो';
			case 'destination.your_rating': return 'तोर रेटिंग';
			case 'destination.review_placeholder': return 'अपन अनुभव बताओ...';
			case 'destination.submit_review': return 'समीक्षा जमा करो';
			case 'destination.update_review': return 'समीक्षा अपडेट करो';
			case 'destination.no_reviews': return 'अभी तक कोई समीक्षा नइखे';
			case 'destination.be_first_review': return 'पहिला समीक्षा लिखो!';
			case 'destination.helpful': return 'मददगार';
			case 'destination.report': return 'रिपोर्ट करो';
			case 'destination.edit_review': return 'ऊपर अपन समीक्षा बदलो';
			case 'destination.select_rating': return 'रेटिंग चुनो';
			case 'destination.review_submitted': return 'समीक्षा जमा हो गेल!';
			case 'destination.review_updated': return 'समीक्षा अपडेट हो गेल!';
			case 'itinerary.title': return 'तोर यात्रा योजना';
			case 'itinerary.add_activity': return 'काम जोड़ो';
			case 'itinerary.edit_activity': return 'काम बदलो';
			case 'itinerary.delete_activity': return 'काम हटाओ';
			case 'itinerary.day': return 'दिन';
			case 'itinerary.morning': return 'बिहान';
			case 'itinerary.afternoon': return 'दोपहर';
			case 'itinerary.evening': return 'सांझ';
			case 'itinerary.night': return 'रात';
			case 'itinerary.duration': return 'समय';
			case 'itinerary.notes': return 'नोट';
			case 'itinerary.save_itinerary': return 'योजना बचाओ';
			case 'itinerary.share_itinerary': return 'योजना बांटो';
			case 'itinerary.download_pdf': return 'PDF डाउनलोड करो';
			case 'itinerary.add_to_calendar': return 'कैलेंडर में जोड़ो';
			case 'itinerary.opening_calendar': return 'Google कैलेंडर खुल रहल हे...';
			case 'itinerary.feature_coming_soon': return 'सुविधा जल्दी आवे वाला हे';
			case 'stay_food.title': return 'रहना आ खाना';
			case 'stay_food.hotels': return 'होटल';
			case 'stay_food.restaurants': return 'रेस्तरां';
			case 'stay_food.homestays': return 'होमस्टे';
			case 'stay_food.resorts': return 'रिसॉर्ट';
			case 'stay_food.no_items': return 'कुछ नइ मिलल';
			case 'stay_food.book_now': return 'अभी बुक करो';
			case 'stay_food.view_details': return 'विवरण देखो';
			case 'stay_food.price_per_night': return 'प्रति रात';
			case 'stay_food.opening_booking': return 'बुकिंग पेज खुल रहल हे...';
			case 'marketplace.title': return 'झारखंड पर्यटन बाजार';
			case 'marketplace.handicrafts': return 'हस्तशिल्प';
			case 'marketplace.souvenirs': return 'यादगार';
			case 'marketplace.local_products': return 'स्थानीय सामान';
			case 'marketplace.add_to_cart': return 'कार्ट में जोड़ो';
			case 'marketplace.cart_coming_soon': return 'कार्ट जल्दी आवे वाला हे!';
			case 'marketplace.buy_now': return 'अभी खरीदो';
			case 'marketplace.price': return 'दाम';
			case 'chat.title': return 'AI सहायक';
			case 'chat.type_message': return 'संदेश लिखो...';
			case 'chat.send': return 'भेजो';
			case 'chat.view_fullscreen': return 'पूरा स्क्रीन देखो आ बचाओ';
			case 'chat.clear_chat': return 'चैट साफ करो';
			case 'chat.ai_thinking': return 'AI सोच रहल हे...';
			case 'bookmarks.title': return 'बुकमार्क कइल यात्रा';
			case 'bookmarks.remove_bookmark': return 'बुकमार्क हटाओ?';
			case 'bookmarks.remove_confirm': return 'ई यात्रा बुकमार्क से हट जाई।';
			case 'bookmarks.remove': return 'हटाओ';
			case 'bookmarks.bookmark_removed': return 'बुकमार्क हट गेल';
			case 'dialogs.exit_app': return 'ऐप से बाहर निकलो?';
			case 'dialogs.exit_confirm': return 'का तू ऐप से बाहर निकलना चाहो हे?';
			case 'dialogs.select_language': return 'भाषा चुनो';
			case 'dialogs.confirm': return 'पक्का करो';
			case 'dialogs.are_you_sure': return 'का तू पक्का हे?';
			case 'weather.current_temp': return 'अभी के तापमान';
			case 'weather.feels_like': return 'लागे हे';
			case 'weather.humidity': return 'नमी';
			case 'weather.wind_speed': return 'हवा के गति';
			case 'weather.weather_unavailable': return 'मौसम डेटा नइखे';
			case 'errors.load_failed': return 'लोड नइ हो पाइल';
			case 'errors.network_error': return 'नेटवर्क गड़बड़ी';
			case 'errors.try_again': return 'फिर कोशिश करो';
			case 'errors.could_not_launch': return 'खोल नइ पाइल';
			case 'errors.error_launching': return 'लिंक खोले में गड़बड़ी';
			case 'actions.view': return 'देखो';
			case 'actions.view_all': return 'सब देखो';
			case 'actions.see_all': return 'सब देखो';
			case 'actions.retry': return 'फिर कोशिश करो';
			case 'actions.refresh': return 'रिफ्रेश करो';
			case 'actions.share': return 'बांटो';
			case 'actions.save': return 'बचाओ';
			case 'actions.cancel': return 'रद्द करो';
			case 'actions.confirm': return 'पक्का करो';
			case 'actions.done': return 'हो गेल';
			case 'actions.apply': return 'लागू करो';
			case 'actions.clear': return 'साफ करो';
			case 'actions.register': return 'रजिस्टर करो';
			case 'actions.continue_btn': return 'जारी रखो';
			case 'actions.next': return 'आगे';
			case 'actions.previous': return 'पहिले';
			case 'actions.get_started': return 'शुरू करो';
			case 'actions.close': return 'बंद करो';
			case 'actions.copy_details': return 'विवरण कॉपी करो';
			case 'ai_planner.title': return 'AI यात्रा योजनाकार';
			case 'ai_planner.describe_trip': return 'अपन मनपसंद यात्रा बताओ';
			case 'ai_planner.trip_placeholder': return 'जइसे, हम 3 दिन में झरना आ मंदिर घुमना चाहो हे...';
			case 'ai_planner.generate': return 'यात्रा योजना बनाओ';
			case 'ai_planner.generating': return 'तोर सही यात्रा योजना बन रहल हे...';
			case 'ai_planner.regenerate': return 'फिर से बनाओ';
			case 'ai_planner.save_plan': return 'योजना बचाओ';
			case 'ai_planner.step_of': return 'चरण {current} के {total}';
			case 'ai_planner.select_dates': return 'अपन यात्रा तारीख चुनो';
			case 'ai_planner.choose_interests': return 'अपन रुचि चुनो';
			case 'ai_planner.set_budget': return 'अपन बजट सेट करो आ देखो';
			case 'ai_planner.select_travel_dates': return 'अपन यात्रा तारीख चुनो';
			case 'ai_planner.choose_when': return 'चुनो कब यात्रा करना चाहो हे';
			case 'ai_planner.start_date': return 'शुरू तारीख';
			case 'ai_planner.end_date': return 'खत्म तारीख';
			case 'ai_planner.select_start_date': return 'शुरू तारीख चुनो';
			case 'ai_planner.select_end_date': return 'खत्म तारीख चुनो';
			case 'ai_planner.select_interests': return 'अपन रुचि चुनो';
			case 'ai_planner.select_multiple': return 'चुनो का करना पसंद हे (बहुत चुनो)';
			case 'ai_planner.set_your_budget': return 'अपन बजट सेट करो';
			case 'ai_planner.enter_budget': return 'यात्रा खातिर अपन अंदाजा बजट डालो';
			case 'ai_planner.budget_inr': return 'बजट (INR)';
			case 'ai_planner.enter_your_budget': return 'अपन बजट डालो';
			case 'ai_planner.trip_summary': return 'यात्रा सारांश';
			case 'ai_planner.dates': return 'तारीख';
			case 'ai_planner.interests': return 'रुचि';
			case 'ai_planner.budget': return 'बजट';
			case 'ai_planner.add_to_calendar': return 'कैलेंडर में जोड़ो';
			case 'ai_planner.calendar_success': return 'यात्रा Google कैलेंडर में जुड़ गेल!';
			case 'ai_planner.calendar_opened': return 'Google कैलेंडर खुल गेल!';
			case 'ai_planner.select_both_dates': return 'दोनों तारीख चुनो।';
			case 'ai_planner.select_one_interest': return 'कम से कम एक रुचि चुनो।';
			case 'ai_planner.add_manually': return 'Google कैलेंडर में खुद जोड़ो';
			case 'ai_planner.add_manually_desc': return 'इवेंट खुद जोड़ो';
			case 'ai_planner.open_calendar': return 'Google कैलेंडर ऐप खोलो या calendar.google.com पर जाओ';
			case 'ai_planner.click_create': return 'नया इवेंट बनावे खातिर "+" पर क्लिक करो';
			case 'ai_planner.use_details': return 'ई विवरण इस्तेमाल करो';
			case 'ai_planner.event_copied': return 'इवेंट विवरण कॉपी हो गेल!';
			case 'vendor.enter_name': return 'अपन पूरा नाम डालो';
			case 'vendor.enter_phone': return 'अपन फोन नंबर डालो';
			case 'vendor.enter_email': return 'अपन ईमेल पता डालो';
			case 'vendor.category_artisan': return 'कारीगर';
			case 'vendor.category_homestay': return 'होमस्टे';
			case 'vendor.category_food': return 'खाना वाला';
			case 'vendor.category_guide': return 'संस्कृति गाइड';
			case 'onboarding.your_interests': return 'तोर रुचि';
			case 'onboarding.what_do_you_love': return 'तोके का पसंद हे?';
			case 'onboarding.select_few_interests': return 'अपन अनुभव बढ़िया बनावे खातिर कुछ रुचि चुनो।';
			case 'onboarding.interest_nature': return 'प्रकृति';
			case 'onboarding.interest_culture': return 'संस्कृति';
			case 'onboarding.interest_adventure': return 'रोमांच';
			case 'onboarding.interest_spiritual': return 'आध्यात्मिक';
			case 'onboarding.interest_wildlife': return 'जंगली जानवर';
			case 'onboarding.interest_food': return 'खाना';
			case 'onboarding.interest_history': return 'इतिहास';
			case 'onboarding.interest_trekking': return 'ट्रेकिंग';
			case 'onboarding.find_guides': return 'माहिर गाइड खोजो';
			case 'onboarding.connect_guides': return 'अपन अनुभव खातिर सत्यापित स्थानीय गाइड से जुड़ो।';
			case 'onboarding.stay_safe': return 'सुरक्षित रहो';
			case 'onboarding.safety_features': return 'बिना चिंता यात्रा खातिर SOS आ सुरक्षा सुविधा।';
			case 'onboarding.discover_culture': return 'संस्कृति खोजो';
			case 'onboarding.immerse_heritage': return 'आदिवासी विरासत आ त्योहार में डूबो।';
			case 'guides.find_guide': return 'गाइड खोजो';
			case 'guides.no_guides_match': return 'तोर फ़िल्टर से कोई गाइड नइ मिलल';
			case 'guides.per_hour': return '/घंटा';
			case 'guides.years_exp': return 'साल अनुभव';
			case 'guides.contact_guide': return 'गाइड से संपर्क करो';
			case 'guides.filter_guides': return 'गाइड फ़िल्टर करो';
			case 'guides.min_rating': return 'कम से कम रेटिंग';
			case 'guides.max_price': return 'प्रति घंटा ज्यादा दाम';
			case 'guides.apply_filters': return 'फ़िल्टर लागू करो';
			case 'guides.about': return 'बारे में';
			case 'guides.certifications': return 'प्रमाणपत्र';
			case 'guides.book_a_guide': return 'गाइड बुक करो';
			case 'guides.select_date': return 'तारीख चुनो';
			case 'guides.select_time': return 'समय चुनो';
			case 'guides.no_date_selected': return 'कोई तारीख नइ चुनल';
			case 'guides.no_time_selected': return 'कोई समय नइ चुनल';
			case 'guides.duration_hours': return 'समय (घंटा)';
			case 'guides.total_price': return 'कुल दाम';
			case 'guides.confirm_booking': return 'बुकिंग पक्का करो';
			case 'guides.booking_confirmed': return 'बुकिंग पक्का हो गेल!';
			case 'guides.booking_success': return '{name} के साथ तोर बुकिंग पक्का हो गेल!';
			case 'guides.confirmation_sent': return 'तोके अपन ईमेल आ फोन पर पुष्टि मिली।';
			case 'category_grid.all_destinations': return 'सब जगह';
			case 'category_grid.food_cuisine': return 'खाना आ व्यंजन';
			case 'category_grid.stays_hotels': return 'रहना आ होटल';
			case 'category_grid.no_destinations': return 'कोई जगह नइ मिलल';
			case 'category_grid.search_destinations': return 'जगह खोजो...';
			case 'category_grid.destinations_found': return '{count} जगह मिलल';
			case 'category_grid.no_results_for': return '"{query}" खातिर कुछ नइ मिलल';
			case 'category_grid.try_different': return 'दोसर खोज करो';
			case 'category_grid.error_prefix': return 'गड़बड़ी:';
			case 'interests_list.adventure': return 'रोमांच';
			case 'interests_list.cultural': return 'सांस्कृतिक';
			case 'interests_list.nature_wildlife': return 'प्रकृति आ जंगली जानवर';
			case 'interests_list.historical': return 'ऐतिहासिक';
			case 'interests_list.food_cuisine': return 'खाना आ व्यंजन';
			case 'interests_list.beach_relaxation': return 'समुद्र तट आ आराम';
			case 'interests_list.mountain_trekking': return 'पहाड़ ट्रेकिंग';
			case 'interests_list.spiritual': return 'आध्यात्मिक';
			case 'interests_list.shopping': return 'खरीदारी';
			case 'interests_list.nightlife': return 'नाइटलाइफ';
			case 'interests_list.photography': return 'फोटोग्राफी';
			case 'interests_list.architecture': return 'वास्तुकला';
			default: return null;
		}
	}
}

extension on _StringsSat {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'login.title': return 'लॉगिन';
			case 'login.mobile': return 'मोबाइल नंबर टिकाक';
			case 'login.email': return 'ई-मेल ठिकाना';
			case 'login.password': return 'पासवर्ड';
			case 'login.forgot_password': return 'पासवर्ड हाराओ आकाना ?';
			case 'login.login_button': return 'लॉगिन';
			case 'login.signup_prompt': return 'आमाक खाता बानुक आ?';
			case 'login.signup_cta': return 'साइन अप';
			case 'login.role_prompt': return 'आगे सेन लागित आमाक काम बाछाव';
			case 'login.tourist': return 'घुमाक मानवा';
			case 'login.vendor': return 'बेपारी';
			case 'login.welcome_header': return 'सुस्वागतम...';
			case 'login.dept_header': return 'झारखंड घुमाक विभाग';
			case 'login.language': return 'रोड़';
			case 'login.enter_credentials': return 'दाया करे आमाक ईमेल आर पासवर्ड टिकाक';
			case 'login.login_error': return 'लॉगिन रे भुल होय आकाना';
			case 'login.invalid_credentials': return 'भुल ईमेल नाहाक पासवर्ड';
			case 'login.too_many_attempts': return 'बाड़ती बार कोसिस होय गेया। तायोम फिर कोसिस करा';
			case 'home.welcome': return 'सहयात्री रे आमाक सुस्वागतम';
			case 'home.greeting': return 'सहयात्री';
			case 'home.guest': return 'पाहुना';
			case 'home.explore_title': return 'झारखंड घुमाक';
			case 'home.explore_subtitle': return 'AI-संचालित डिजिटल घुमाक';
			case 'home.explore_cta': return 'नित घुमाक';
			case 'home.current_temp': return 'नितोक तापमान';
			case 'home.aqi': return 'हावा गुणवत्ता';
			case 'home.destinations': return 'ठाइं';
			case 'home.see_all': return 'जोतो नेल';
			case 'home.category_nature': return 'जंगल';
			case 'home.category_cultural': return 'संस्कृति';
			case 'home.category_adventure': return 'रोमांच';
			case 'home.category_food': return 'जोम';
			case 'home.arvr_title': return 'AR/VR अनुभव\nवर्चुअल झारखंड रे हिजुक';
			case 'home.arvr_cta': return '360° नेल';
			case 'home.upcoming_events': return 'हिजुक वाला कार्यक्रम';
			case 'home.sos': return 'SOS';
			case 'map.title': return 'सहयात्री नक्शा';
			case 'map.search_hint': return 'ठाइं सेंदरा...';
			case 'map.error_location_denied': return 'ठाइं बाड़ बाय';
			case 'map.tooltip_current_location': return 'नितोक ठाइं रे सेन';
			case 'explore.appbar_title': return 'झारखंड घुमाक';
			case 'explore.search_hint': return 'ठाइं सेंदरा';
			case 'explore.popular': return 'नामी ठाइं';
			case 'explore.quick_links': return 'जालदी लिंक';
			case 'explore.quick_map': return 'नक्शा';
			case 'explore.quick_hotels': return 'होटल';
			case 'explore.quick_transport': return 'यातायात';
			case 'explore.quick_events': return 'कार्यक्रम';
			case 'explore.quick_services': return 'सेवा';
			case 'explore.quick_saved': return 'बाचाव आकाना';
			case 'explore.categories': return 'भाग';
			case 'explore.category_all': return 'जोतो';
			case 'explore.category_temples': return 'थान';
			case 'explore.category_waterfalls': return 'दाक झरना';
			case 'explore.category_hills': return 'बुरु';
			case 'explore.category_wildlife': return 'जंगली जानवार';
			case 'explore.category_museums': return 'संग्रहालय';
			case 'explore.no_results': return 'कोय ठाइं बाड़ बाय';
			case 'explore.try_different': return 'आर सेंदरा करा';
			case 'explore.recommended': return 'सिफारिस आकाना';
			case 'explore.card_betla_sub': return 'बाघ आर जंगली जानवार लागित नामी राष्ट्रीय उद्यान';
			case 'explore.card_rajrappa_sub': return 'दामोदर गाड़ा तीर रे पुरान शक्ति पीठ';
			case 'dashboard.title': return 'डैशबोर्ड';
			case 'dashboard.welcome_back': return 'फिर सुस्वागतम';
			case 'dashboard.profile_completion': return 'प्रोफाइल पूरा';
			case 'dashboard.complete_profile': return 'बढ़िया सिफारिस लागित प्रोफाइल पूरा करा';
			case 'dashboard.edit_profile': return 'प्रोफाइल बदला';
			case 'dashboard.stats': return 'आंकड़ा';
			case 'dashboard.total_listings': return 'जोतो लिस्टिंग';
			case 'dashboard.total_sales': return 'जोतो बिक्री';
			case 'dashboard.active_listings': return 'चालू लिस्टिंग';
			case 'dashboard.pending_orders': return 'बाकी ऑर्डर';
			case 'dashboard.average_rating': return 'औसत रेटिंग';
			case 'dashboard.active_bookings': return 'चालू बुकिंग';
			case 'dashboard.monthly_revenue': return 'चांदो रे कमाई';
			case 'dashboard.revenue_this_month': return 'नोवा चांदो रे कमाई';
			case 'dashboard.last_updated': return 'आखिर अपडेट';
			case 'dashboard.performance': return 'प्रदर्शन';
			case 'dashboard.view_analytics': return 'एनालिटिक्स नेल';
			case 'dashboard.order_completion_rate': return 'ऑर्डर पूरा होवाक दर';
			case 'dashboard.week_1': return 'हाप्ता 1';
			case 'dashboard.week_2': return 'हाप्ता 2';
			case 'dashboard.week_3': return 'हाप्ता 3';
			case 'dashboard.week_4': return 'हाप्ता 4';
			case 'dashboard.quick_actions': return 'जालदी काम';
			case 'dashboard.add_listing': return 'लिस्टिंग मेसा';
			case 'dashboard.manage_bookings': return 'बुकिंग संभाला';
			case 'dashboard.promote_business': return 'बेपार बाड़हाव';
			case 'dashboard.view_reviews': return 'समीक्षा नेल';
			case 'dashboard.recent_activity': return 'नावा गतिविधि';
			case 'dashboard.recent_bookings': return 'नावा बुकिंग';
			case 'dashboard.recent_reviews': return 'नावा समीक्षा';
			case 'dashboard.no_recent_activity': return 'कोय नावा गतिविधि बानुक आ';
			case 'dashboard.notifications': return 'खबर';
			case 'dashboard.view_all': return 'जोतो नेल';
			case 'dashboard.mark_all_read': return 'जोतो पढ़ल मार्क करा';
			case 'dashboard.no_notifications': return 'कोय नावा खबर बानुक आ';
			case 'emergency.title': return 'आपातकालीन सेवा';
			case 'emergency.subtitle': return 'मुसीबत रे जालदी गोड़ो ला';
			case 'emergency.header': return 'आपातकालीन सेवा';
			case 'emergency.subheader': return 'मुसीबत रे जालदी गोड़ो ला';
			case 'emergency.call_services': return 'आपातकालीन सेवा रे फोन करा';
			case 'emergency.notify_contacts': return 'आपातकालीन संपर्क के खबर दा';
			case 'emergency.contacts_header': return 'आपातकालीन संपर्क';
			case 'emergency.police': return 'पुलिस';
			case 'emergency.medical': return 'दाक्तर';
			case 'emergency.fire_department': return 'सेंगेल बुझाव विभाग';
			case 'emergency.ambulance_services': return 'एम्बुलेंस सेवा';
			case 'emergency.disaster_management': return 'आपदा प्रबंधन';
			case 'emergency.ambulance': return 'एम्बुलेंस';
			case 'emergency.fire': return 'फायर ब्रिगेड';
			case 'emergency.hospital': return 'दाक्तर खाना';
			case 'emergency.tourist_police': return 'घुमाक पुलिस';
			case 'emergency.helpline': return 'हेल्पलाइन';
			case 'emergency.women_helpline': return 'कुड़ी हेल्पलाइन';
			case 'emergency.child_helpline': return 'गिदरा हेल्पलाइन';
			case 'emergency.disaster': return 'आपदा प्रबंधन';
			case 'emergency.emergency_contacts': return 'आपातकालीन संपर्क';
			case 'emergency.tourist_helpline': return 'घुमाक हेल्पलाइन';
			case 'emergency.personal_contacts': return 'आपनार संपर्क';
			case 'emergency.call_now': return 'नित फोन करा';
			case 'emergency.important_note': return 'जरूरी कथा';
			case 'emergency.emergency_note': return 'मुसीबत रे तुरंत गोड़ो लागित 112 डायल करा';
			case 'profile.title': return 'प्रोफाइल';
			case 'profile.edit_profile': return 'प्रोफाइल बदला';
			case 'profile.personal_info': return 'आपनार जानकारी';
			case 'profile.full_name': return 'पूरा नुतुम';
			case 'profile.email': return 'ईमेल';
			case 'profile.phone': return 'फोन';
			case 'profile.date_of_birth': return 'जानाम तारीख';
			case 'profile.gender': return 'लिंग';
			case 'profile.nationality': return 'राष्ट्रीयता';
			case 'profile.address': return 'ठिकाना';
			case 'profile.account': return 'खाता';
			case 'profile.country': return 'दिसोम';
			case 'profile.joined': return 'मेल आकाना';
			case 'profile.preferences': return 'पसंद';
			case 'profile.language': return 'रोड़';
			case 'profile.currency': return 'टाका';
			case 'profile.notifications': return 'खबर';
			case 'profile.email_notifications': return 'ईमेल खबर';
			case 'profile.push_notifications': return 'पुश खबर';
			case 'profile.security': return 'सुरक्षा';
			case 'profile.change_password': return 'पासवर्ड बदला';
			case 'profile.two_factor_auth': return 'दो-कारक प्रमाणीकरण';
			case 'profile.privacy_settings': return 'गोपनीयता सेटिंग';
			case 'profile.account_settings': return 'खाता सेटिंग';
			case 'profile.logout': return 'लॉगआउट';
			case 'profile.sign_out': return 'साइन आउट';
			case 'profile.delete_account': return 'खाता मेटाव';
			case 'profile.save_changes': return 'बदलाव बाचाव';
			case 'profile.cancel': return 'बंद करा';
			case 'profile.empty': return 'कोय डेटा बानुक आ';
			case 'profile.settings_edit_profile': return 'प्रोफाइल बदला';
			case 'profile.settings_change_password': return 'पासवर्ड बदला';
			case 'profile.settings_notifications': return 'खबर';
			case 'profile.settings_about': return 'बारे रे';
			case 'profile.male': return 'कोड़ा';
			case 'profile.female': return 'कुड़ी';
			case 'profile.other': return 'आर';
			case 'profile.prefer_not_to_say': return 'बाय उदुक मन';
			case 'common.ok': return 'ठीक आ';
			case 'common.cancel': return 'बंद करा';
			case 'common.yes': return 'हां';
			case 'common.no': return 'बाय';
			case 'common.save': return 'बाचाव';
			case 'common.delete': return 'मेटाव';
			case 'common.edit': return 'बदला';
			case 'common.add': return 'मेसा';
			case 'common.search': return 'सेंदरा';
			case 'common.filter': return 'छांटा';
			case 'common.sort': return 'क्रम करा';
			case 'common.refresh': return 'रिफ्रेश करा';
			case 'common.loading': return 'लोड होय आकाना...';
			case 'common.error': return 'भुल';
			case 'common.success': return 'सफल';
			case 'common.warning': return 'चेतावनी';
			case 'common.info': return 'जानकारी';
			case 'common.close': return 'बंद करा';
			case 'common.back': return 'पाछे';
			case 'common.next': return 'आगे';
			case 'common.previous': return 'पहिले';
			case 'common.submit': return 'जमा करा';
			case 'common.retry': return 'फिर कोसिस करा';
			case 'common.skip': return 'छोड़ा';
			case 'common.continue_action': return 'जारी राखा';
			case 'common.finish': return 'खतम करा';
			case 'common.home': return 'ओड़ाक';
			case 'common.settings': return 'सेटिंग';
			case 'common.profile': return 'प्रोफाइल';
			case 'common.help': return 'गोड़ो';
			case 'common.about': return 'बारे रे';
			case 'common.feedback': return 'फीडबैक';
			case 'common.rate_us': return 'रेट करा';
			case 'common.share': return 'हाटिंग करा';
			case 'common.logout': return 'लॉगआउट';
			case 'common.login': return 'लॉगिन';
			case 'common.register': return 'रजिस्टर करा';
			case 'common.welcome': return 'सुस्वागतम';
			case 'common.goodbye': return 'जोहार';
			case 'common.thank_you': return 'सरहाव';
			case 'common.please_wait': return 'दाया करे रुका...';
			case 'common.no_internet': return 'इंटरनेट बानुक आ';
			case 'common.server_error': return 'सर्वर रे भुल। फिर कोसिस करा।';
			case 'common.something_went_wrong': return 'किछु भुल होय गेया';
			case 'common.try_again': return 'फिर कोसिस करा';
			case 'common.bottom_nav.home': return 'ओड़ाक';
			case 'common.bottom_nav.map': return 'नक्शा';
			case 'common.bottom_nav.explore': return 'घुमाक';
			case 'common.bottom_nav.dashboard': return 'डैशबोर्ड';
			case 'common.bottom_nav.emergency': return 'आपातकालीन';
			case 'common.bottom_nav.profile': return 'प्रोफाइल';
			case 'common.bottom_nav.listing': return 'लिस्टिंग';
			case 'common.bottom_nav.orders': return 'ऑर्डर';
			case 'common.bottom_nav.marketplace': return 'हाट';
			case 'common.bottom_nav.chat': return 'गालमाराव';
			case 'destination.about': return 'बारे रे';
			case 'destination.opening_hours': return 'खुलाक समय';
			case 'destination.open_24_7': return '24/7 खुला आ';
			case 'destination.entry_fee': return 'प्रवेश शुल्क';
			case 'destination.free_entry': return 'मुफ्त प्रवेश';
			case 'destination.adult': return 'बड़का';
			case 'destination.child': return 'गिदरा';
			case 'destination.foreigner': return 'विदेशी';
			case 'destination.id_required': return 'पहचान पत्र लागाक';
			case 'destination.id_proof_required': return 'पहचान प्रमाण लागाक';
			case 'destination.id_proof_note': return 'प्रवेश लागिद सरकारी पहचान पत्र आना';
			case 'destination.location_details': return 'ठाइं बारे रे';
			case 'destination.address': return 'ठिकाना';
			case 'destination.coordinates': return 'निर्देशांक';
			case 'destination.map': return 'नक्शा';
			case 'destination.get_directions': return 'रास्ता नेल';
			case 'destination.add_to_trip': return 'घुमाक रे मेसा';
			case 'destination.reviews': return 'समीक्षा';
			case 'destination.write_review': return 'समीक्षा लिखा';
			case 'destination.your_rating': return 'आम रेटिंग';
			case 'destination.review_placeholder': return 'आम अनुभव उदुक...';
			case 'destination.submit_review': return 'समीक्षा जमा करा';
			case 'destination.update_review': return 'समीक्षा अपडेट करा';
			case 'destination.no_reviews': return 'नितोक कोय समीक्षा बानुक आ';
			case 'destination.be_first_review': return 'पहिला समीक्षा लिखा!';
			case 'destination.helpful': return 'गोड़ोवाला';
			case 'destination.report': return 'रिपोर्ट करा';
			case 'destination.edit_review': return 'चेत रे आम समीक्षा बदला';
			case 'destination.select_rating': return 'रेटिंग बाछाव';
			case 'destination.review_submitted': return 'समीक्षा जमा होय गेया!';
			case 'destination.review_updated': return 'समीक्षा अपडेट होय गेया!';
			case 'itinerary.title': return 'आम घुमाक योजना';
			case 'itinerary.add_activity': return 'काम मेसा';
			case 'itinerary.edit_activity': return 'काम बदला';
			case 'itinerary.delete_activity': return 'काम मेटाव';
			case 'itinerary.day': return 'दिन';
			case 'itinerary.morning': return 'सेता';
			case 'itinerary.afternoon': return 'तिकिन';
			case 'itinerary.evening': return 'आयुब';
			case 'itinerary.night': return 'नीदा';
			case 'itinerary.duration': return 'समय';
			case 'itinerary.notes': return 'नोट';
			case 'itinerary.save_itinerary': return 'योजना बाचाव';
			case 'itinerary.share_itinerary': return 'योजना हाटिंग करा';
			case 'itinerary.download_pdf': return 'PDF डाउनलोड करा';
			case 'itinerary.add_to_calendar': return 'कैलेंडर रे मेसा';
			case 'itinerary.opening_calendar': return 'Google कैलेंडर खुलाक आकाना...';
			case 'itinerary.feature_coming_soon': return 'सुविधा जालदी हिजुक आकाना';
			case 'stay_food.title': return 'थिराक आर जोम';
			case 'stay_food.hotels': return 'होटल';
			case 'stay_food.restaurants': return 'रेस्तरां';
			case 'stay_food.homestays': return 'होमस्टे';
			case 'stay_food.resorts': return 'रिसॉर्ट';
			case 'stay_food.no_items': return 'किछु बाड़ बाय';
			case 'stay_food.book_now': return 'नित बुक करा';
			case 'stay_food.view_details': return 'विवरण नेल';
			case 'stay_food.price_per_night': return 'नीदा रे';
			case 'stay_food.opening_booking': return 'बुकिंग पेज खुलाक आकाना...';
			case 'marketplace.title': return 'झारखंड घुमाक हाट';
			case 'marketplace.handicrafts': return 'हस्तशिल्प';
			case 'marketplace.souvenirs': return 'यादगार';
			case 'marketplace.local_products': return 'आपनार सामान';
			case 'marketplace.add_to_cart': return 'कार्ट रे मेसा';
			case 'marketplace.cart_coming_soon': return 'कार्ट जालदी हिजुक आकाना!';
			case 'marketplace.buy_now': return 'नित किना';
			case 'marketplace.price': return 'दाम';
			case 'chat.title': return 'AI गोड़ोवाला';
			case 'chat.type_message': return 'संदेश लिखा...';
			case 'chat.send': return 'पाठाव';
			case 'chat.view_fullscreen': return 'पूरा स्क्रीन नेल आर बाचाव';
			case 'chat.clear_chat': return 'चैट साफ करा';
			case 'chat.ai_thinking': return 'AI सोचाक आकाना...';
			case 'bookmarks.title': return 'बुकमार्क आकाना घुमाक';
			case 'bookmarks.remove_bookmark': return 'बुकमार्क मेटाव?';
			case 'bookmarks.remove_confirm': return 'नोवा घुमाक बुकमार्क रेन मेटाव होय जाय।';
			case 'bookmarks.remove': return 'मेटाव';
			case 'bookmarks.bookmark_removed': return 'बुकमार्क मेटाव होय गेया';
			case 'dialogs.exit_app': return 'ऐप रेन बाहिर सेन?';
			case 'dialogs.exit_confirm': return 'आम ऐप रेन बाहिर सेन मन आ?';
			case 'dialogs.select_language': return 'रोड़ बाछाव';
			case 'dialogs.confirm': return 'पक्का करा';
			case 'dialogs.are_you_sure': return 'आम पक्का आ?';
			case 'weather.current_temp': return 'नितोक तापमान';
			case 'weather.feels_like': return 'लागाक आकाना';
			case 'weather.humidity': return 'नमी';
			case 'weather.wind_speed': return 'हावा गति';
			case 'weather.weather_unavailable': return 'मौसम डेटा बानुक आ';
			case 'errors.load_failed': return 'लोड बाय होय पारल';
			case 'errors.network_error': return 'नेटवर्क भुल';
			case 'errors.try_again': return 'फिर कोसिस करा';
			case 'errors.could_not_launch': return 'खोला बाय होय पारल';
			case 'errors.error_launching': return 'लिंक खोला रे भुल';
			case 'actions.view': return 'नेल';
			case 'actions.view_all': return 'जोतो नेल';
			case 'actions.see_all': return 'जोतो नेल';
			case 'actions.retry': return 'फिर कोसिस करा';
			case 'actions.refresh': return 'रिफ्रेश करा';
			case 'actions.share': return 'हाटिंग करा';
			case 'actions.save': return 'बाचाव';
			case 'actions.cancel': return 'बंद करा';
			case 'actions.confirm': return 'पक्का करा';
			case 'actions.done': return 'होय गेया';
			case 'actions.apply': return 'लागाव';
			case 'actions.clear': return 'साफ करा';
			case 'actions.register': return 'रजिस्टर करा';
			case 'actions.continue_btn': return 'जारी राखा';
			case 'actions.next': return 'आगे';
			case 'actions.previous': return 'पहिले';
			case 'actions.get_started': return 'सुरु करा';
			case 'actions.close': return 'बंद करा';
			case 'actions.copy_details': return 'विवरण कॉपी करा';
			case 'ai_planner.title': return 'AI घुमाक योजनाकार';
			case 'ai_planner.describe_trip': return 'आम मनपसंद घुमाक उदुक';
			case 'ai_planner.trip_placeholder': return 'जेलेका, आइंज 3 दिन रे दाक झरना आर थान घुमाक मन...';
			case 'ai_planner.generate': return 'घुमाक योजना बानाव';
			case 'ai_planner.generating': return 'आम ठीक घुमाक योजना बानाक आकाना...';
			case 'ai_planner.regenerate': return 'फिर बानाव';
			case 'ai_planner.save_plan': return 'योजना बाचाव';
			case 'ai_planner.step_of': return 'चरण {current} रे {total}';
			case 'ai_planner.select_dates': return 'आम घुमाक तारीख बाछाव';
			case 'ai_planner.choose_interests': return 'आम पसंद बाछाव';
			case 'ai_planner.set_budget': return 'आम बजट सेट करा आर नेल';
			case 'ai_planner.select_travel_dates': return 'आम घुमाक तारीख बाछाव';
			case 'ai_planner.choose_when': return 'बाछाव ओकते घुमाक मन';
			case 'ai_planner.start_date': return 'सुरु तारीख';
			case 'ai_planner.end_date': return 'खतम तारीख';
			case 'ai_planner.select_start_date': return 'सुरु तारीख बाछाव';
			case 'ai_planner.select_end_date': return 'खतम तारीख बाछाव';
			case 'ai_planner.select_interests': return 'आम पसंद बाछाव';
			case 'ai_planner.select_multiple': return 'बाछाव चिका करा मन (बाड़ती बाछाव)';
			case 'ai_planner.set_your_budget': return 'आम बजट सेट करा';
			case 'ai_planner.enter_budget': return 'घुमाक लागिद आम अंदाजा बजट टिकाक';
			case 'ai_planner.budget_inr': return 'बजट (INR)';
			case 'ai_planner.enter_your_budget': return 'आम बजट टिकाक';
			case 'ai_planner.trip_summary': return 'घुमाक सारांश';
			case 'ai_planner.dates': return 'तारीख';
			case 'ai_planner.interests': return 'पसंद';
			case 'ai_planner.budget': return 'बजट';
			case 'ai_planner.add_to_calendar': return 'कैलेंडर रे मेसा';
			case 'ai_planner.calendar_success': return 'घुमाक Google कैलेंडर रे मेसा होय गेया!';
			case 'ai_planner.calendar_opened': return 'Google कैलेंडर खुला होय गेया!';
			case 'ai_planner.select_both_dates': return 'बार तारीख बाछाव।';
			case 'ai_planner.select_one_interest': return 'कम रे कम मित पसंद बाछाव।';
			case 'ai_planner.add_manually': return 'Google कैलेंडर रे आपे मेसा';
			case 'ai_planner.add_manually_desc': return 'इवेंट आपे मेसा';
			case 'ai_planner.open_calendar': return 'Google कैलेंडर ऐप खोला नाहाक calendar.google.com रे सेन';
			case 'ai_planner.click_create': return 'नावा इवेंट बानाव लागिद "+" रे क्लिक करा';
			case 'ai_planner.use_details': return 'नोवा विवरण इस्तेमाल करा';
			case 'ai_planner.event_copied': return 'इवेंट विवरण कॉपी होय गेया!';
			case 'vendor.enter_name': return 'आम पूरा नुतुम टिकाक';
			case 'vendor.enter_phone': return 'आम फोन नंबर टिकाक';
			case 'vendor.enter_email': return 'आम ईमेल ठिकाना टिकाक';
			case 'vendor.category_artisan': return 'कारीगर';
			case 'vendor.category_homestay': return 'होमस्टे';
			case 'vendor.category_food': return 'जोम वाला';
			case 'vendor.category_guide': return 'संस्कृति गाइड';
			case 'onboarding.your_interests': return 'आम पसंद';
			case 'onboarding.what_do_you_love': return 'आम चिका मन?';
			case 'onboarding.select_few_interests': return 'आम अनुभव बढ़िया बानाव लागिद किछु पसंद बाछाव।';
			case 'onboarding.interest_nature': return 'जंगल';
			case 'onboarding.interest_culture': return 'संस्कृति';
			case 'onboarding.interest_adventure': return 'रोमांच';
			case 'onboarding.interest_spiritual': return 'आध्यात्मिक';
			case 'onboarding.interest_wildlife': return 'बिर जानवार';
			case 'onboarding.interest_food': return 'जोम';
			case 'onboarding.interest_history': return 'इतिहास';
			case 'onboarding.interest_trekking': return 'ट्रेकिंग';
			case 'onboarding.find_guides': return 'माहिर गाइड सेंदरा';
			case 'onboarding.connect_guides': return 'आम अनुभव लागिद सत्यापित आपनार गाइड संगे मेल।';
			case 'onboarding.stay_safe': return 'सुरक्षित थिरा';
			case 'onboarding.safety_features': return 'बिना चिंता घुमाक लागिद SOS आर सुरक्षा सुविधा।';
			case 'onboarding.discover_culture': return 'संस्कृति सेंदरा';
			case 'onboarding.immerse_heritage': return 'आदिवासी विरासत आर परब रे डूबा।';
			case 'guides.find_guide': return 'गाइड सेंदरा';
			case 'guides.no_guides_match': return 'आम फ़िल्टर रेन कोय गाइड बाड़ बाय';
			case 'guides.per_hour': return '/घंटा';
			case 'guides.years_exp': return 'सेरमा अनुभव';
			case 'guides.contact_guide': return 'गाइड संगे संपर्क करा';
			case 'guides.filter_guides': return 'गाइड फ़िल्टर करा';
			case 'guides.min_rating': return 'कम रे कम रेटिंग';
			case 'guides.max_price': return 'घंटा रे बाड़ती दाम';
			case 'guides.apply_filters': return 'फ़िल्टर लागाव';
			case 'guides.about': return 'बारे रे';
			case 'guides.certifications': return 'प्रमाणपत्र';
			case 'guides.book_a_guide': return 'गाइड बुक करा';
			case 'guides.select_date': return 'तारीख बाछाव';
			case 'guides.select_time': return 'समय बाछाव';
			case 'guides.no_date_selected': return 'कोय तारीख बाछाव बाय';
			case 'guides.no_time_selected': return 'कोय समय बाछाव बाय';
			case 'guides.duration_hours': return 'समय (घंटा)';
			case 'guides.total_price': return 'जोतो दाम';
			case 'guides.confirm_booking': return 'बुकिंग पक्का करा';
			case 'guides.booking_confirmed': return 'बुकिंग पक्का होय गेया!';
			case 'guides.booking_success': return '{name} संगे आम बुकिंग पक्का होय गेया!';
			case 'guides.confirmation_sent': return 'आम ईमेल आर फोन रे पुष्टि हिजुक।';
			case 'category_grid.all_destinations': return 'जोतो ठाइं';
			case 'category_grid.food_cuisine': return 'जोम आर व्यंजन';
			case 'category_grid.stays_hotels': return 'थिराक आर होटल';
			case 'category_grid.no_destinations': return 'कोय ठाइं बाड़ बाय';
			case 'category_grid.search_destinations': return 'ठाइं सेंदरा...';
			case 'category_grid.destinations_found': return '{count} ठाइं बाड़ आकाना';
			case 'category_grid.no_results_for': return '"{query}" लागिद किछु बाड़ बाय';
			case 'category_grid.try_different': return 'आर सेंदरा करा';
			case 'category_grid.error_prefix': return 'भुल:';
			case 'interests_list.adventure': return 'रोमांच';
			case 'interests_list.cultural': return 'सांस्कृतिक';
			case 'interests_list.nature_wildlife': return 'जंगल आर बिर जानवार';
			case 'interests_list.historical': return 'ऐतिहासिक';
			case 'interests_list.food_cuisine': return 'जोम आर व्यंजन';
			case 'interests_list.beach_relaxation': return 'समुद्र तीर आर आराम';
			case 'interests_list.mountain_trekking': return 'बुरु ट्रेकिंग';
			case 'interests_list.spiritual': return 'आध्यात्मिक';
			case 'interests_list.shopping': return 'किना';
			case 'interests_list.nightlife': return 'नाइटलाइफ';
			case 'interests_list.photography': return 'फोटोग्राफी';
			case 'interests_list.architecture': return 'वास्तुकला';
			default: return null;
		}
	}
}
