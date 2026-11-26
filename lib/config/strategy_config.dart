enum TradingStrategy { smc, ict, priceAction, wyckoff, elliot, supplyDemand, scalping, custom }

class ChecklistItem {
  final String id; final String label; final int points; final String description;
  ChecklistItem({required this.id, required this.label, required this.points, required this.description});
}

class StrategyConfig {
  final TradingStrategy strategy; final String name; final String icon; final String colorHex; final List<ChecklistItem> checklist;
  StrategyConfig({required this.strategy, required this.name, required this.icon, required this.colorHex, required this.checklist});
}

class StrategyManager {
  static Map<TradingStrategy, StrategyConfig> allStrategies = {
    TradingStrategy.smc: StrategyConfig(strategy: TradingStrategy.smc, name: "SMC", icon: "🏦", colorHex: "#2563EB", checklist: [
      ChecklistItem(id: "bos", label: "BOS / CHOCH Validé", points: 3, description: "Cassure structure M15/H1"),
      ChecklistItem(id: "fvg", label: "FVG / OB Touchée", points: 3, description: "Prix dans déséquilibre"),
      ChecklistItem(id: "liq", label: "Liquidité Prise", points: 2, description: "Sweep high/low"),
      ChecklistItem(id: "htf", label: "Confluence HTF", points: 2, description: "Aligné Daily/H4"),
    ]),
    TradingStrategy.ict: StrategyConfig(strategy: TradingStrategy.ict, name: "ICT", icon: "🎯", colorHex: "#7C3AED", checklist: [
      ChecklistItem(id: "mss", label: "Market Structure Shift", points: 3, description: "MSS confirmé"),
      ChecklistItem(id: "fvg_ict", label: "FVG / OB ICT", points: 3, description: "Dans PD Array"),
      ChecklistItem(id: "ote", label: "OTE 62-79%", points: 2, description: "Entrée OTE"),
      ChecklistItem(id: "killzone", label: "Killzone", points: 2, description: "London / NY"),
    ]),
    TradingStrategy.priceAction: StrategyConfig(strategy: TradingStrategy.priceAction, name: "Price Action", icon: "📈", colorHex: "#059669", checklist: [
      ChecklistItem(id: "trend", label: "Tendance H1/H4 Claire", points: 3, description: "Tendance nette"),
      ChecklistItem(id: "signal", label: "Signal PinBar/Engulfing", points: 3, description: "Bougie signal"),
      ChecklistItem(id: "sr", label: "Niveau S/R Majeur", points: 2, description: "Support/Résistance"),
      ChecklistItem(id: "news", label: "Hors News Rouge", points: 2, description: "Pas de news impact"),
    ]),
    TradingStrategy.wyckoff: StrategyConfig(strategy: TradingStrategy.wyckoff, name: "Wyckoff", icon: "🔄", colorHex: "#DC2626", checklist: [
      ChecklistItem(id: "phase", label: "Phase Identifiée", points: 3, description: "Accum/Distrib"),
      ChecklistItem(id: "spring", label: "Spring / UTAD", points: 3, description: "Piège final"),
      ChecklistItem(id: "volume", label: "Confirmation Volume", points: 2, description: "Volume valide"),
      ChecklistItem(id: "cause", label: "Cause & Effect", points: 2, description: "Cause suffisante"),
    ]),
    TradingStrategy.elliot: StrategyConfig(strategy: TradingStrategy.elliot, name: "Elliot", icon: "🌊", colorHex: "#EA580C", checklist: [
      ChecklistItem(id: "count", label: "Comptage 1-5", points: 3, description: "5 vagues claires"),
      ChecklistItem(id: "abc", label: "Correction ABC", points: 3, description: "Correction terminée"),
      ChecklistItem(id: "fib", label: "Fibonacci 61.8%", points: 2, description: "Ratio fib"),
      ChecklistItem(id: "div", label: "Divergence RSI", points: 2, description: "Div sur vague 5"),
    ]),
    TradingStrategy.supplyDemand: StrategyConfig(strategy: TradingStrategy.supplyDemand, name: "Supply & Demand", icon: "⚖️", colorHex: "#0891B2", checklist: [
      ChecklistItem(id: "fresh", label: "Zone Fraîche", points: 3, description: "Jamais retestée"),
      ChecklistItem(id: "base", label: "Base Solide", points: 3, description: "Base 3+ bougies"),
      ChecklistItem(id: "departure", label: "Départ Explosif", points: 2, description: "Départ fort"),
      ChecklistItem(id: "flip", label: "Flip S/R", points: 2, description: "Ancien S/R"),
    ]),
    TradingStrategy.scalping: StrategyConfig(strategy: TradingStrategy.scalping, name: "Scalping", icon: "⚡", colorHex: "#DB2777", checklist: [
      ChecklistItem(id: "rr", label: "RR > 1.5", points: 3, description: "RR minimum"),
      ChecklistItem(id: "vol", label: "Volatilité OK", points: 3, description: "Spread bas"),
      ChecklistItem(id: "trend_m5", label: "Tendance M5", points: 2, description: "Sens M5/M15"),
      ChecklistItem(id: "level", label: "Niveau Intraday", points: 2, description: "High/Low jour"),
    ]),
    TradingStrategy.custom: StrategyConfig(strategy: TradingStrategy.custom, name: "Personnalisée", icon: "🛠️", colorHex: "#4B5563", checklist: [
      ChecklistItem(id: "c1", label: "Règle Perso 1", points: 3, description: "Ta règle"),
      ChecklistItem(id: "c2", label: "Règle Perso 2", points: 3, description: "Ta règle"),
      ChecklistItem(id: "c3", label: "Règle Perso 3", points: 2, description: "Ta règle"),
      ChecklistItem(id: "c4", label: "Règle Perso 4", points: 2, description: "Ta règle"),
    ]),
  };
  static StrategyConfig getConfig(TradingStrategy s) => allStrategies[s]!;
  static int calculateScore(TradingStrategy s, Map<String,bool> checked) {
    int total = 0;
    for (var item in getConfig(s).checklist) { if (checked[item.id]==true) total+=item.points; }
    return total;
  }
  static String getScoreLabel(int score) {
    if (score>=9) return "SETUP A+ 🔥";
    if (score>=7) return "SETUP A ✅";
    if (score>=5) return "SETUP B ⚠️";
    return "SETUP C ❌ NE PAS PRENDRE";
  }
}
