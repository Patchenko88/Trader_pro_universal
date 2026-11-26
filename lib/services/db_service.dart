import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class Trade {
  final String id; final DateTime date; final String pair; final double risk; final String strategy; final int score; final double pnl; final String notes;
  Trade({required this.id, required this.date, required this.pair, required this.risk, required this.strategy, required this.score, required this.pnl, required this.notes});
}

class DbService extends ChangeNotifier {
  List<Trade> _trades = [
    Trade(id: '1', date: DateTime.now().subtract(Duration(days: 1)), pair: 'XAUUSD', risk: 1.0, strategy: 'SMC', score: 9, pnl: 2.5, notes: 'Test'),
    Trade(id: '2', date: DateTime.now().subtract(Duration(days: 2)), pair: 'EURUSD', risk: 1.0, strategy: 'ICT', score: 4, pnl: -1.0, notes: 'Setup C'),
    Trade(id: '3', date: DateTime.now().subtract(Duration(days: 3)), pair: 'BTCUSD', risk: 2.0, strategy: 'Price Action', score: 8, pnl: 3.2, notes: 'PinBar'),
  ];
  List<Trade> get trades => _trades;
  double get winRate { if (_trades.isEmpty) return 0; int wins = _trades.where((t)=>t.pnl>0).length; return wins/_trades.length*100; }
  double get totalPnl => _trades.fold(0, (sum,t)=>sum+t.pnl);
  double get avgScore { if (_trades.isEmpty) return 0; return _trades.fold(0, (sum,t)=>sum+t.score)/_trades.length; }
  void addTrade(Trade t) { _trades.insert(0,t); notifyListeners(); }
}
