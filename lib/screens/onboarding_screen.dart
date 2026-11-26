import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/strategy_config.dart';
import 'dashboard_screen.dart';

class OnboardingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Choisis ta Stratégie")),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12),
        itemCount: StrategyManager.allStrategies.length,
        itemBuilder: (context, index) {
          var entry = StrategyManager.allStrategies.entries.toList()[index];
          var cfg = entry.value;
          return InkWell(
            onTap: () async {
              var prefs = await SharedPreferences.getInstance();
              await prefs.setString('mainStrategy', entry.key.name);
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => DashboardScreen()));
            },
            child: Card(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text(cfg.icon, style: TextStyle(fontSize: 32)),
                SizedBox(height: 8),
                Text(cfg.name, style: TextStyle(fontWeight: FontWeight.bold)),
              ]),
            ),
          );
        },
      ),
    );
  }
}
