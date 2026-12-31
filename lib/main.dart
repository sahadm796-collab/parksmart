import 'package:material_ui/material_ui.dart';
import 'package:park_smart/screens/auth/create_account_screen.dart';
import 'package:park_smart/screens/auth/reset_password_screen.dart';
import 'package:park_smart/screens/auth/park_smart_onboarding_flow.dart';
import 'package:park_smart/screens/auth/park_smart_login_screen.dart';
import 'package:park_smart/screens/auth/parksmart_splash_screen.dart';
import 'package:park_smart/screens/auth/verify_identity_screen.dart';
import 'package:park_smart/screens/pages/facility_details_screen.dart';
import 'package:park_smart/screens/pages/smart_parking_home_screen.dart';
import 'package:park_smart/screens/pages/petrol_and_services_screen.dart';
import 'package:park_smart/screens/pages/profile_screen.dart';
import 'package:park_smart/screens/pages/marketplace_screen.dart';
import 'package:park_smart/screens/pages/nearby_services_screen.dart';
import 'package:park_smart/screens/pages/road_assistance_screen.dart';
import 'package:park_smart/screens/pages/explore_parking_screen.dart';
import 'package:park_smart/screens/pages/park_smart_ai_screen.dart';
import 'package:park_smart/screens/pages/parking_receipt_screen.dart';
import 'package:park_smart/screens/pages/activity_screen.dart';
import 'package:park_smart/screens/pages/wallet_payments_screen.dart';
import 'package:park_smart/screens/pages/upi_saved_cards_screen.dart';
import 'package:park_smart/screens/pages/commuter_ev_passes_screen.dart';
import 'package:park_smart/screens/pages/ev_charging_sessions_screen.dart';
import 'package:park_smart/screens/pages/my_vehicles_screen.dart';
import 'package:park_smart/screens/pages/car_care_orders_screen.dart';
import 'package:park_smart/screens/pages/extend_time_screen.dart';
import 'package:park_smart/screens/pages/smart_parking_pass_updated_screen.dart';
import 'package:park_smart/screens/pages/notifications_screen.dart';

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
  static const String _facilityDetailsRoute = '/facility-details';
  static const String _notificationsRoute = '/notifications';
  static const String _profileRoute = '/profile';
  static const String _petrolEvStationsRoute = '/petrol-ev-stations';
  static const String _parkAiRoute = '/park-ai';
  static const String _carShopRoute = '/car-shop';
  static const String _nearbyServicesRoute = '/nearby-services';
  static const String _roadAssistanceRoute = '/road-assistance';
  static const String _activityRoute = '/activity';
  static const String _walletRoute = '/wallet';
  static const String _savedCardsRoute = '/saved-cards';
  static const String _passesRoute = '/passes';
  static const String _evSessionsRoute = '/ev-sessions';
  static const String _vehiclesRoute = '/vehicles';
  static const String _carCareRoute = '/car-care';
  static const String _extendTimeRoute = '/extend-time';
  static const String _parkingPassRoute = '/parking-pass';

  void _handleBottomTab(BuildContext context, int index) {
    final navigator = Navigator.of(context, rootNavigator: true);
    final currentRoute = ModalRoute.of(context)?.settings.name;
    final destination = switch (index) {
      0 => _homeRoute,
      1 => _exploreRoute,
      2 => _activityRoute,
      3 => _profileRoute,
      _ => null,
    };

    if (destination == null || destination == currentRoute) {
      return;
    }

    if (index == 0) {
      if (currentRoute == _homeRoute) {
        return;
      }
      navigator.popUntil(
        (route) => route.settings.name == _homeRoute || route.isFirst,
      );
      return;
    }

    final navigatorState = navigator;
    navigatorState.pushNamedAndRemoveUntil(
      destination,
      (route) => route.settings.name == _homeRoute || route.isFirst,
    );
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
              builder: (context) => SmartParkingHomeScreen(
                onTabChanged: (index) => _handleBottomTab(context, index),
                onExplore: () => Navigator.of(context).pushNamed(_exploreRoute),
                onFindParking: () => Navigator.of(context).pushNamed(_mapRoute),
                onBookings: () =>
                    Navigator.of(context).pushNamed(_parkingBookingRoute),
                onNotifications: () =>
                    Navigator.of(context).pushNamed(_notificationsRoute),
                onProfile: () => Navigator.of(context).pushNamed(_profileRoute),
                onFacilityDetails: () =>
                    Navigator.of(context).pushNamed(_facilityDetailsRoute),
                onParkAi: () => Navigator.of(context).pushNamed(_parkAiRoute),
                onPetrolStations: () =>
                    Navigator.of(context).pushNamed(_petrolEvStationsRoute),
                onRoadAssistance: () =>
                    Navigator.of(context).pushNamed(_roadAssistanceRoute),
                onRestaurants: () =>
                    Navigator.of(context).pushNamed(_nearbyServicesRoute),
                onShopsDining: () =>
                    Navigator.of(context).pushNamed(_nearbyServicesRoute),
                onNearbyServices: () =>
                    Navigator.of(context).pushNamed(_nearbyServicesRoute),
                onCarAccessories: () =>
                    Navigator.of(context).pushNamed(_carShopRoute),
              ),
            );
          case _profileRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) {
                return ProfileScreen(
                  onTabChanged: (index) => _handleBottomTab(context, index),
                  onNotifications: () =>
                      Navigator.of(context).pushNamed(_notificationsRoute),
                  onSupport: () =>
                      Navigator.of(context).pushNamed(_roadAssistanceRoute),
                  onWallet: () => Navigator.of(context).pushNamed(_walletRoute),
                  onSavedCards: () =>
                      Navigator.of(context).pushNamed(_savedCardsRoute),
                  onPasses: () => Navigator.of(context).pushNamed(_passesRoute),
                  onVehicles: () =>
                      Navigator.of(context).pushNamed(_vehiclesRoute),
                  onCarCare: () =>
                      Navigator.of(context).pushNamed(_carCareRoute),
                  onSignOut: () =>
                      Navigator.of(context)
                          .pushNamedAndRemoveUntil(_signInRoute, (_) => false),
                );
              },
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
          case _carShopRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => const MarketplaceScreen(),
            );
          case _nearbyServicesRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => const NearbyServicesScreen(),
            );
          case _roadAssistanceRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => const RoadAssistanceScreen(),
            );
          case _parkAiRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => const ParkSmartAiScreen(),
            );
          case _notificationsRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => NotificationsScreen(
                onOpenQrPass: () =>
                    Navigator.of(context).pushNamed(_parkingPassRoute),
                onExtendTime: () =>
                    Navigator.of(context).pushNamed(_extendTimeRoute),
                onOpenEv: () =>
                    Navigator.of(context).pushNamed(_evSessionsRoute),
                onOpenReceipt: () =>
                    Navigator.of(context).pushNamed(_parkingBookingRoute),
                onAiTap: () => Navigator.of(context).pushNamed(_parkAiRoute),
              ),
            );
          case _parkingBookingRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => const ParkingReceiptScreen(),
            );
          case _activityRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => ActivityScreen(
                onTabChanged: (index) => _handleBottomTab(context, index),
              ),
            );
          case _walletRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => const WalletPaymentsScreen(),
            );
          case _savedCardsRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => const UpiSavedCardsScreen(),
            );
          case _passesRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => const CommuterEvPassesScreen(),
            );
          case _evSessionsRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => const EvChargingSessionsScreen(),
            );
          case _vehiclesRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => const MyVehiclesScreen(),
            );
          case _carCareRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => const CarCareOrdersScreen(),
            );
          case _extendTimeRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => const ExtendTimeScreen(),
            );
          case _parkingPassRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => SmartParkingPassUpdatedScreen(
                onTabChanged: (index) => _handleBottomTab(context, index),
              ),
            );
          case _mapRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => ExploreParkingScreen(
                onTabChanged: (index) => _handleBottomTab(context, index),
                onFacilityDetails: () =>
                    Navigator.of(context).pushNamed(_facilityDetailsRoute),
                onBookNow: () =>
                    Navigator.of(context).pushNamed(_parkingBookingRoute),
              ),
            );
          case _exploreRoute:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => ExploreParkingScreen(
                onTabChanged: (index) => _handleBottomTab(context, index),
                onBookNow: () =>
                    Navigator.of(context).pushNamed(_parkingBookingRoute),
                onFacilityDetails: () =>
                    Navigator.of(context).pushNamed(_facilityDetailsRoute),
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
          default:
            return null;
        }
      },
    );
  }
}
