import 'package:material_ui/material_ui.dart';
import 'package:park_smart/screens/auth/create_account_screen.dart';
import 'package:park_smart/screens/auth/reset_password_screen.dart';
import 'package:park_smart/screens/auth/park_smart_onboarding_flow.dart';
import 'package:park_smart/screens/auth/park_smart_login_screen.dart';
import 'package:park_smart/screens/auth/parksmart_splash_screen.dart';
import 'package:park_smart/screens/auth/verify_identity_screen.dart';
import 'package:park_smart/screens/pages/parksmart_availability_forecast_screen.dart';
import 'package:park_smart/screens/pages/parksmart_explore_screen.dart';
import 'package:park_smart/screens/pages/facility_details_screen.dart';
import 'package:park_smart/screens/pages/parksmart_home_screen.dart';
import 'package:park_smart/screens/pages/parksmart_map_screen.dart';
import 'package:park_smart/screens/pages/parksmart_smart_filters_screen.dart';
import 'package:park_smart/screens/pages/parking_booking_flow.dart';
import 'package:park_smart/screens/pages/petrol_and_services_screen.dart';
import 'package:park_smart/screens/pages/notifications_screen.dart';
import 'package:park_smart/screens/pages/profile_screen.dart';
import 'package:park_smart/screens/pages/help_support_screen.dart';
import 'package:park_smart/screens/pages/park_ai_copilot_screen.dart';
import 'package:park_smart/screens/pages/nearby_restaurants_screen.dart';
import 'package:park_smart/screens/pages/marketplace_screen.dart';
import 'package:park_smart/screens/pages/car_accessories_screen.dart';
import 'package:park_smart/screens/pages/nearby_services_screen.dart';
import 'package:park_smart/screens/pages/shops_dining_screen.dart';
import 'package:park_smart/screens/pages/road_assistance_screen.dart';

void main() {
  runApp(const ParkSmartApp());
}

class ParkSmartApp extends StatelessWidget {
  const ParkSmartApp({super.key});

  static const String _signInRoute = '/sign-in';
  static const String _createAccountRoute = '/create-account';
  static const String _forgotPasswordRoute = '/forgot-password';
  static const String _verifyIdentityRoute = '/verify-identity';
  static const String _tourRoute = '/tour';
  static const String _homeRoute = '/home';
  static const String _parkingBookingRoute = '/parking-booking';
  static const String _mapRoute = '/map';
  static const String _exploreRoute = '/explore';
  static const String _availabilityForecastRoute = '/availability-forecast';
  static const String _facilityDetailsRoute = '/facility-details';
  static const String _filtersRoute = '/filters';
  static const String _notificationsRoute = '/notifications';
  static const String _profileRoute = '/profile';
  static const String _petrolEvStationsRoute = '/petrol-ev-stations';
  static const String _helpSupportRoute = '/help-support';
  static const String _parkAiRoute = '/park-ai';
  static const String _restaurantsRoute = '/restaurants';
  static const String _carShopRoute = '/car-shop';
  static const String _carAccessoriesRoute = '/car-accessories';
  static const String _nearbyServicesRoute = '/nearby-services';
  static const String _shopsDiningRoute = '/shops-dining';
  static const String _roadAssistanceRoute = '/road-assistance';

  void _handleBottomTab(BuildContext context, int index) {
    if (index == 0) {
      Navigator.of(
        context,
      ).popUntil((route) => route.settings.name == _homeRoute || route.isFirst);
    } else if (index == 1) {
      Navigator.of(context).pushNamed(_exploreRoute);
    } else if (index == 2) {
      Navigator.of(context).pushNamed(_parkingBookingRoute);
    } else if (index == 3) {
      if (ModalRoute.of(context)?.settings.name != _profileRoute) {
        Navigator.of(context).pushNamed(_profileRoute);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ParkSmart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, fontFamily: 'Inter'),
      home: Builder(
        builder: (context) => ParkSmartSplashScreen(
          onContinue: () => Navigator.of(context).pushNamed(_signInRoute),
        ),
      ),
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case _signInRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => ParkSmartLoginScreen(
                onOperatorLogin: () =>
                    Navigator.of(context).pushNamed(_tourRoute),
                onForgotPassword: () =>
                    Navigator.of(context).pushNamed(_forgotPasswordRoute),
                onSwitchToSignUp: () =>
                    Navigator.of(context).pushNamed(_createAccountRoute),
                onSignedIn: () {
                  Navigator.of(context)
                      .pushNamedAndRemoveUntil(_homeRoute, (route) => false);
                },
              ),
            );
          case _createAccountRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => CreateAccountScreen(
                onAccountCreated: () =>
                    Navigator.of(context).pushNamed(_verifyIdentityRoute),
                onLoginTap: () => Navigator.of(context).pop(),
              ),
            );
          case _forgotPasswordRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => ResetPasswordScreen(
                onVerifyCode: (code) {
                  Navigator.of(context)
                      .pushNamed(_verifyIdentityRoute, arguments: code);
                },
                onBackToLogin: () => Navigator.of(context).pop(),
              ),
            );
          case _verifyIdentityRoute:
            final destination = settings.arguments;
            if (destination is! String || destination.trim().isEmpty) {
              throw ArgumentError.value(
                destination,
                'settings.arguments',
                'A non-empty verification destination is required.',
              );
            }
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) =>
                  ParkSmartVerifyIdentityScreen(destination: destination),
            );
          case _tourRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => ParkSmartOnboardingFlow(
                onFinished: () => Navigator.of(context).pop(),
              ),
            );
          case _homeRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => ParkSmartHomeScreen(
                onFindParking: () => Navigator.of(context).pushNamed(_mapRoute),
                onExplore: () => Navigator.of(context).pushNamed(_exploreRoute),
                onBookings: () =>
                    Navigator.of(context).pushNamed(_parkingBookingRoute),
                onNotifications: () =>
                    Navigator.of(context).pushNamed(_notificationsRoute),
                onProfile: () => Navigator.of(context).pushNamed(_profileRoute),
                onRestaurants: () =>
                    Navigator.of(context).pushNamed(_restaurantsRoute),
                onCarAccessories: () =>
                    Navigator.of(context).pushNamed(_carShopRoute),
                onNearbyServices: () =>
                    Navigator.of(context).pushNamed(_nearbyServicesRoute),
                onShopsDining: () =>
                    Navigator.of(context).pushNamed(_shopsDiningRoute),
                onRoadAssistance: () =>
                    Navigator.of(context).pushNamed(_roadAssistanceRoute),
                onPetrolStations: () =>
                    Navigator.of(context).pushNamed(_petrolEvStationsRoute),
                onFilters: () => Navigator.of(context).pushNamed(_filtersRoute),
                onForecast: () =>
                    Navigator.of(context).pushNamed(_availabilityForecastRoute),
                onFacilityDetails: () =>
                    Navigator.of(context).pushNamed(_facilityDetailsRoute),
              ),
            );
          case _profileRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => ProfileScreen(
                onNotificationsTap: () =>
                    Navigator.of(context).pushNamed(_notificationsRoute),
                onSupportTap: () =>
                    Navigator.of(context).pushNamed(_helpSupportRoute),
                onNavTap: (index) => _handleBottomTab(context, index),
              ),
            );
          case _petrolEvStationsRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => PetrolAndServicesScreen(
                onTabChanged: (index) => _handleBottomTab(context, index),
                onDirections: (_) => Navigator.of(context).pushNamed(_mapRoute),
                onReserve: (facility) =>
                    Navigator.of(context)
                        .pushNamed(_parkingBookingRoute, arguments: facility),
                onParkAi: () => Navigator.of(context).pushNamed(_parkAiRoute),
                onDispatch: () =>
                    Navigator.of(context).pushNamed(_roadAssistanceRoute),
              ),
            );
          case _restaurantsRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => NearbyRestaurantsScreen(
                onTabChanged: (index) => _handleBottomTab(context, index),
                onDirections: () => Navigator.of(context).pushNamed(_mapRoute),
              ),
            );
          case _carShopRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => MarketplaceScreen(
                onTabChanged: (index) => _handleBottomTab(context, index),
                onCarAccessories: () =>
                    Navigator.of(context).pushNamed(_carAccessoriesRoute),
              ),
            );
          case _carAccessoriesRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => CarAccessoriesScreen(
                onTabChanged: (index) => _handleBottomTab(context, index),
              ),
            );
          case _nearbyServicesRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => const NearbyServicesScreen(),
            );
          case _shopsDiningRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => const ShopsDiningScreen(),
            );
          case _roadAssistanceRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => const RoadAssistanceScreen(),
            );
          case _helpSupportRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => HelpSupportScreen(
                onTabChanged: (index) => _handleBottomTab(context, index),
              ),
            );
          case _parkAiRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => ParkAiCopilotScreen(
                onBack: () => Navigator.of(context).maybePop(),
              ),
            );
          case _notificationsRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => NotificationsScreen(
                onTabChanged: (index) => _handleBottomTab(context, index),
              ),
            );
          case _parkingBookingRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) {
                final initialFacilityName = settings.arguments is String
                    ? settings.arguments as String
                    : null;
                return ParkingBookingFlow(
                  initialFacilityName: initialFacilityName,
                  onBookingComplete: () =>
                      Navigator.of(context).popUntil((route) => route.isFirst),
                );
              },
            );
          case _mapRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => ParkSmartMapScreen(
                onListView: () =>
                    Navigator.of(context).pushNamed(_exploreRoute),
                onFilterTap: () =>
                    Navigator.of(context).pushNamed(_filtersRoute),
                onBookNow: () =>
                    Navigator.of(context).pushNamed(_parkingBookingRoute),
                onDetails: () =>
                    Navigator.of(context).pushNamed(_facilityDetailsRoute),
              ),
            );
          case _exploreRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => ParkSmartExploreScreen(
                onTabChanged: (index) => _handleBottomTab(context, index),
                onBookNow: () =>
                    Navigator.of(context).pushNamed(_parkingBookingRoute),
                onParkAi: () => Navigator.of(context).pushNamed(_parkAiRoute),
              ),
            );
          case _availabilityForecastRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => ParkSmartAvailabilityForecastScreen(
                onReserve: (_, _) =>
                    Navigator.of(context).pushNamed(_parkingBookingRoute),
              ),
            );
          case _facilityDetailsRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => FacilityDetailsScreen(
                onBookNow: () =>
                    Navigator.of(context).pushNamed(_parkingBookingRoute),
                onTabChanged: (index) => _handleBottomTab(context, index),
              ),
            );
          case _filtersRoute:
            return MaterialPageRoute<SmartFilterState>(
              settings: settings,
              builder: (context) => ParkSmartSmartFiltersScreen(
                onClose: () => Navigator.of(context).pop(),
              ),
            );
          default:
            return null;
        }
      },
    );
  }
}
