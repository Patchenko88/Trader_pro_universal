import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../config/strategy_config.dart';
import '../services/db_service.dart';

class AddTradeSheet extends StatefulWidget { @override _AddTradeSheetState createState() => _AddTradeSheetState(); }
class _AddTradeSheetState extends State<AddTradeSheet> {
  String pair = 'XAUUSD'; double risk = 1.0; double pnl = 0; String notes = '';
  Map<String,bool> checked = {}; TradingStrategy current = TradingStrategy.smc;
  @override void initState() { super.initState(); _load(); }
  void _load() async { var p = await SharedPreferences.getInstance(); String? s = p.getString('mainStrategy'); setState((){ current = TradingStrategy.values.firstWhere((e)=>e.name==s, orElse: ()=>TradingStrategy.smc); }); }
  @override Widget build(BuildContext context) {
    var cfg = StrategyManager.getConfig(current);
    int score = StrategyManager.calculateScore(current, checked);
    return Padding(padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 16, right: 16, top: 16), child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text("Nouveau Trade - ${cfg.name} ${cfg.icon}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      SizedBox(height: 12),
      DropdownButton<String>(value: pair, isExpanded: true, items: ['EURUSD','GBPUSD','XAUUSD','BTCUSD','ETHUSD'].map((e)=>DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v)=>setState(()=>pair=v!)),
      Text("Risque: ${risk.toStringAsFixed(1)}%"), Slider(value: risk, min: 0.5, max: 5, divisions: 9, onChanged: (v)=>setState(()=>risk=v)),
      Text("Checklist ${cfg.name}", style: TextStyle(fontWeight: FontWeight.bold)),
      ...cfg.checklist.map((item)=> CheckboxListTile(title: Text(item.label), subtitle: Text(item.description), value: checked[item.id]??false, onChanged: (v)=>setState(()=>checked[item.id]=v!))),
      Container(padding: EdgeInsets.all(12), color: score>=7?Colors.green[100]:Colors.red[100], child: Row(children: [Text("Score: $score/10 - ", style: TextStyle(fontWeight: FontWeight.bold)), Expanded(child: Text(StrategyManager.getScoreLabel(score)))])),
      TextField(decoration: InputDecoration(labelText: "P&L % (ex: 2.5 ou -1)"), keyboardType: TextInputType.number, onChanged: (v)=> pnl = double.tryParse(v)??0),
      TextField(decoration: InputDecoration(labelText: "Notes"), onChanged: (v)=> notes=v),
      SizedBox(height: 12),
      SizedBox(width: double.infinity, child: ElevatedButton(onPressed: (){
        Provider.of<DbService>(context, listen: false).addTrade(Trade(id: Uuid().v4(), date: DateTime.now(), pair: pair, risk: risk, strategy: cfg.name, score: score, pnl: pnl, notes: notes));
        Navigator.pop(context);
      }, child: Text("Enregistrer"))),
      SizedBox(height: 20),
    ])));
  }
}
