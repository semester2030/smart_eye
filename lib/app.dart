import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_eye/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:smart_eye/features/auth/presentation/pages/login_page.dart';
import 'package:smart_eye/features/dashboard/presentation/pages/main_dashboard_page.dart';
import 'package:smart_eye/core/routes/app_router.dart';
import 'package:smart_eye/features/monitoring/presentation/bloc/monitoring_bloc.dart';
import 'package:smart_eye/features/monitoring/presentation/bloc/violation_bloc.dart';
import 'package:smart_eye/features/staff/presentation/bloc/staff_bloc.dart';
import 'package:smart_eye/features/services/presentation/bloc/services_bloc.dart';
import 'package:smart_eye/features/subscriptions/presentation/bloc/subscription_bloc.dart';
import 'package:smart_eye/injection_container.dart' as di;

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (context) => di.sl<AuthBloc>()..add(CheckAuthStatusEvent()),
        ),
        BlocProvider<MonitoringBloc>(
          create: (context) => di.sl<MonitoringBloc>(),
        ),
        BlocProvider<ViolationBloc>(
          create: (context) => di.sl<ViolationBloc>(),
        ),
        BlocProvider<StaffBloc>(
          create: (context) => di.sl<StaffBloc>(),
        ),
        BlocProvider<ServicesBloc>(
          create: (context) => di.sl<ServicesBloc>(),
        ),
        BlocProvider<SubscriptionBloc>(
          create: (context) => di.sl<SubscriptionBloc>(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Smart Eye',
        
        // Localization configuration
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('ar', ''), // Arabic
          Locale('en', ''), // English
        ],
        locale: const Locale('ar'), // Default language
        
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
          fontFamily: 'Cairo',
        ),
        onGenerateRoute: AppRouter.generateRoute,
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is AuthAuthenticated) {
              return const MainDashboardPage();
            }
            return const LoginPage();
          },
        ),
      ),
    );
  }
} 
