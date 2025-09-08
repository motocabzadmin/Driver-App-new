

int? parseInt(dynamic value) {
  if (value is String) {
    return int.tryParse(value);
  } else if (value is int) {
    return value;
  }
  return null;
}

double? parseDouble(dynamic value) {
  if (value is String) {
    return double.tryParse(value);
  } else if (value is double) {
    return value;
  }
  return null;
}
