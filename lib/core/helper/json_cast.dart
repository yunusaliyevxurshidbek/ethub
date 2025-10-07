int asInt(dynamic v, {int def = 0}) {
  if (v == null) return def;
  if (v is int) return v;
  if (v is double) return v.toInt();
  if (v is num) return v.toInt();
  if (v is String) return int.tryParse(v) ?? def;
  return def;
}

double asDouble(dynamic v, {double def = 0.0}) {
  if (v == null) return def;
  if (v is double) return v;
  if (v is int) return v.toDouble();
  if (v is num) return v.toDouble();
  if (v is String) return double.tryParse(v) ?? def;
  return def;
}

String asString(dynamic v, {String def = ''}) {
  if (v == null) return def;
  return v.toString();
}

List<T> asList<T>(dynamic v, T Function(dynamic) convert) {
  if (v is List) return v.map(convert).toList();
  return <T>[];
}
