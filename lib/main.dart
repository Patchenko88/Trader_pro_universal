import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'services/db_service.dart';
import 'screens/onboarding_screen.dart';
import 'screens/dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DbService(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Trader Pro Universal',
        theme: ThemeData(
          useMaterial3: true,
          primaryColor: Color(0xFF2563EB),
          scaffoldBackgroundColor: Color(0xFFF8FAFC),
        ),
        home: FutureBuilder<SharedPreferences>(
          future: SharedPreferences.getInstance(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return Scaffold(body: Center(child: CircularProgressIndicator()));
            String? strat = snapshot.data!.getString('mainStrategy');
            if (strat == null) return OnboardingScreen();
            return DashboardScreen();
          },
        ),
      ),
    );
  }
}
