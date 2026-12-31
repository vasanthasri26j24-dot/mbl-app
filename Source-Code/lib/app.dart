import 'package:material_ui/material_ui.dart';

import 'screens/dashboard_screen.dart';
import 'screens/first_aid_screen.dart';
import 'screens/hospital_info_screen.dart';
import 'screens/login_screen.dart';
import 'screens/medical_info_screen.dart';
import 'screens/medication_list_screen.dart';
import 'screens/register_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({super.key});

  @override
  State<RainWaterApp> createState() => _RainWaterAppState();
}

class _RainWaterAppState extends State<RainWaterApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  bool _showWelcome = true;
  bool _isAuthenticated = false;
  bool _showRegister = false;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(
        onCalculate: () => setState(() => _selectedIndex = 2),
        onSignOut: () => setState(() => _isAuthenticated = false),
      ),
      const MedicationListScreen(),
      const FirstAidScreen(),
      const MedicalInfoScreen(),
      const HospitalInfoScreen(),
    ];

    return MaterialApp(
      title: 'MedReady',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: _showWelcome
          ? WelcomeScreen(
              onGetStarted: () => setState(() => _showWelcome = false),
            )
          : !_isAuthenticated
              ? (_showRegister
                  ? RegisterScreen(
                      onRegistered: () => setState(() => _isAuthenticated = true),
                      onSkip: () => setState(() => _isAuthenticated = true),
                    )
                  : LoginScreen(
                      onLoginSuccess: () => setState(() => _isAuthenticated = true),
                      onCreateAccount: () => setState(() => _showRegister = true),
                      onSkip: () => setState(() => _isAuthenticated = true),
                    ))
              : Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.medication_outlined), selectedIcon: Icon(Icons.medication), label: 'Meds'),
            NavigationDestination(icon: Icon(Icons.medical_services_outlined), selectedIcon: Icon(Icons.medical_services), label: 'First Aid'),
            NavigationDestination(icon: Icon(Icons.medical_information_outlined), selectedIcon: Icon(Icons.medical_information), label: 'Medical'),
            NavigationDestination(icon: Icon(Icons.local_hospital_outlined), selectedIcon: Icon(Icons.local_hospital), label: 'Hospitals'),
          ],
        ),
      ),
    );
  }
}
