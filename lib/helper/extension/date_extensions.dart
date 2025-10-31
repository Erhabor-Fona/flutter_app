extension DateFormating on DateTime {
  String get formatMonth {
    return month.toString().padLeft(2, '0');
  }

  String get formatYear {
    return year.toString().substring(2);
  }
}
