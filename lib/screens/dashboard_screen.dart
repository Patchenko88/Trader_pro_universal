import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/db_service.dart';
import '../widgets/add_trade_sheet.dart';
import 'onboarding_screen.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var db = Provider.of<DbService>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Trader Pro Universal"),
        actions: [IconButton(icon: Icon(Icons.settings), onPressed: () async {
          var p = await SharedPreferences.getInstance(); await p.remove('mainStrategy');
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => OnboardingScreen()));
        })],
      ),
      body: Column(children: [
        Padding(padding: EdgeInsets.all(16), child: Row(children: [
          Expanded(child: _kpi("WinRate", "${db.winRate.toStringAsFixed(0)}%")),
          SizedBox(width: 8),
          Expanded(child: _kpi("P&L Total", "${db.totalPnl.toStringAsFixed(1)}%")),
          SizedBox(width: 8),
          Expanded(child: _kpi("Score Moy.", "${db.avgScore.toStringAsFixed(1)}/10")),
        ])),
        Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Align(alignment: Alignment.centerLeft, child: Text("Derniers Trades", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)))),
        Expanded(child: ListView.builder(itemCount: db.trades.length, itemBuilder: (context,i){
          var t = db.trades[i];
          return Card(margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4), child: ListTile(
            title: Text("${t.pair} - ${t.score}/10 - ${t.strategy}"),
            subtitle: Text(t.date.toString().substring(0,10)),
            trailing: Text("${t.pnl}%", style: TextStyle(color: t.pnl>=0?Colors.green:Colors.red, fontWeight: FontWeight.bold)),
          ));
        })),
      ]),
      floatingActionButton: FloatingActionButton(child: Icon(Icons.add), onPressed: ()=> showModalBottomSheet(context: context, isScrollControlled: true, builder: (_) => AddTradeSheet())),
    );
  }
  Widget _kpi(String label, String value) => Card(child: Padding(padding: EdgeInsets.all(12), child: Column(children: [Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text(label)])));
}
