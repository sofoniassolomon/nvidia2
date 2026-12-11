import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../presentation/auth/screens/login_screen.dart';
import '../../presentation/auth/screens/register_screen.dart';
import '../../presentation/auth/screens/onboarding_screen.dart';
import '../../presentation/patient/screens/patient_home_screen.dart';
import '../../presentation/patient/screens/doctor_search_screen.dart';
import '../../presentation/patient/screens/appointment_booking_screen.dart';
import '../../presentation/patient/screens/consultation_screen.dart';
import '../../presentation/patient/screens/prescriptions_screen.dart';
import '../../presentation/patient/screens/health_record_screen.dart';
import '../../presentation/patient/screens/lab_orders_screen.dart';
import '../../presentation/patient/screens/imaging_orders_screen.dart';
import '../../presentation/patient/screens/homecare_screen.dart';
import '../../presentation/patient/screens/emergency_screen.dart';
import '../../presentation/patient/screens/notifications_screen.dart';
import '../../presentation/patient/screens/settings_screen.dart';
import '../../presentation/doctor/screens/doctor_home_screen.dart';
import '../../presentation/doctor/screens/doctor_patients_screen.dart';
import '../../presentation/doctor/screens/doctor_consultation_screen.dart';
import '../../presentation/doctor/screens/doctor_prescriptions_screen.dart';
import '../../presentation/doctor/screens/doctor_schedule_screen.dart';
import '../../presentation/doctor/screens/doctor_profile_screen.dart';
import '../../presentation/shared/screens/splash_screen.dart';
import '../../core/providers/app_providers.dart';
import '../../core/providers/auth_provider.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);
  return GoRouter(
    initialLocation: '/splash',
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isAuthenticated = authState.isAuthenticated;
      final isOnboardingComplete = authState.isOnboardingComplete;
      final isAuthRoute = state.matchedLocation.startsWith('/auth');
      final isOnboardingRoute = state.matchedLocation == '/onboarding';
      final isSplashRoute = state.matchedLocation == '/splash';

      if (!isAuthenticated && !isAuthRoute && !isOnboardingRoute && !isSplashRoute) {
        return '/auth/login';
      }

      if (isAuthenticated && !isOnboardingComplete && !isOnboardingRoute && !isSplashRoute) {
        return '/onboarding';
      }

      if (isAuthenticated && (isAuthRoute || isOnboardingRoute) && !isSplashRoute) {
        return authState.user?.role == 'doctor' ? '/doctor/home' : '/patient/home';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/auth/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/auth/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      // Patient Routes
      ShellRoute(
        builder: (context, state, child) => PatientHomeScreen(child: child),
        routes: [
          GoRoute(
            path: '/patient/home',
            builder: (context, state) => const PatientDashboardScreen(),
          ),
          GoRoute(
            path: '/patient/doctors',
            builder: (context, state) => const DoctorSearchScreen(),
          ),
          GoRoute(
            path: '/patient/appointments',
            builder: (context, state) => const AppointmentsScreen(),
          ),
          GoRoute(
            path: '/patient/appointments/book/:doctorId',
            builder: (context, state) {
              final doctorId = state.pathParameters['doctorId']!;
              return AppointmentBookingScreen(doctorId: doctorId);
            },
          ),
          GoRoute(
            path: '/patient/consultation/:appointmentId',
            builder: (context, state) {
              final appointmentId = state.pathParameters['appointmentId']!;
              return ConsultationScreen(appointmentId: appointmentId);
            },
          ),
          GoRoute(
            path: '/patient/prescriptions',
            builder: (context, state) => const PrescriptionsScreen(),
          ),
          GoRoute(
            path: '/patient/health-record',
            builder: (context, state) => const HealthRecordScreen(),
          ),
          GoRoute(
            path: '/patient/lab-orders',
            builder: (context, state) => const LabOrdersScreen(),
          ),
          GoRoute(
            path: '/patient/imaging-orders',
            builder: (context, state) => const ImagingOrdersScreen(),
          ),
          GoRoute(
            path: '/patient/homecare',
            builder: (context, state) => const HomecareScreen(),
          ),
          GoRoute(
            path: '/patient/emergency',
            builder: (context, state) => const EmergencyScreen(),
          ),
          GoRoute(
            path: '/patient/notifications',
            builder: (context, state) => const NotificationsScreen(),
          ),
          GoRoute(
            path: '/patient/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
      // Doctor Routes
      ShellRoute(
        builder: (context, state, child) => DoctorHomeScreen(child: child),
        routes: [
          GoRoute(
            path: '/doctor/home',
            builder: (context, state) => const DoctorDashboardScreen(),
          ),
          GoRoute(
            path: '/doctor/patients',
            builder: (context, state) => const DoctorPatientsScreen(),
          ),
          GoRoute(
            path: '/doctor/consultation/:appointmentId',
            builder: (context, state) {
              final appointmentId = state.pathParameters['appointmentId']!;
              return DoctorConsultationScreen(appointmentId: appointmentId);
            },
          ),
          GoRoute(
            path: '/doctor/prescriptions',
            builder: (context, state) => const DoctorPrescriptionsScreen(),
          ),
          GoRoute(
            path: '/doctor/schedule',
            builder: (context, state) => const DoctorScheduleScreen(),
          ),
          GoRoute(
            path: '/doctor/profile',
            builder: (context, state) => const DoctorProfileScreen(),
          ),
        ],
      ),
    ],
  );
});