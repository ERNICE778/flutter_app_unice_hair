class FormatsUtil {
  static String formaterPrix(double montant) {
    return '${montant.toStringAsFixed(2)} \$';
  }

  static String formaterDuree(int minutes) {
    final heures = minutes ~/ 60;
    final reste = minutes % 60;
    if (heures == 0) return '$reste min';
    if (reste == 0) return '${heures}h';
    return '${heures}h${reste.toString().padLeft(2, '0')}';
  }

  static String formaterDate(DateTime date) {
    final jour = date.day.toString().padLeft(2, '0');
    final mois = date.month.toString().padLeft(2, '0');
    return '$jour/$mois/${date.year}';
  }
}
