// Variance reasons enum and validators

enum VarianceReason {
  materialNotAvailable('Material Not Available'),
  machineBreakdown('Machine Breakdown'),
  qualityIssue('Quality Issue'),
  labourIssue('Labour Issue'),
  other('Other');

  const VarianceReason(this.label);
  final String label;

  static VarianceReason fromString(String value) {
    return VarianceReason.values.firstWhere(
      (e) => e.name == value,
      orElse: () => VarianceReason.other,
    );
  }
}

class Validators {
  Validators._();

  static String? required(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? positiveNumber(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    final num = double.tryParse(value.trim());
    if (num == null) return '$fieldName must be a valid number';
    if (num <= 0) return '$fieldName must be greater than 0';
    return null;
  }

  static String? nonNegativeNumber(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    final num = double.tryParse(value.trim());
    if (num == null) return '$fieldName must be a valid number';
    if (num < 0) return '$fieldName cannot be negative';
    return null;
  }

  static String? actualQty(String? value, double expectedQty) {
    final base = positiveNumber(value, 'Actual quantity');
    if (base != null) return base;
    final actual = double.parse(value!.trim());
    if (actual > expectedQty) {
      return 'Actual quantity cannot exceed expected ($expectedQty)';
    }
    return null;
  }
}

class FormatUtils {
  FormatUtils._();

  static String formatQty(double qty) {
    if (qty == qty.truncateToDouble()) {
      return qty.toInt().toString();
    }
    return qty.toStringAsFixed(2);
  }
}

