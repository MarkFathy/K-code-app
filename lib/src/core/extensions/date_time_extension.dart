import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:k_code/src/config/language/languages.dart';

extension StringToDateTimeExtension on String {
  DateTime get toDateTime => DateFormat("yyyy-MM-dd").parse(this);
  String get remove00Time => split(' ')[0];
}

extension DateTimeExtension on DateTime {
  String get toFormatDate => DateFormat('yyyy-MM-dd').format(this);
  String get toFormatDateWithDay => DateFormat(
    "d MMMM, yyyy",
    Languages.currentLocale.languageCode,
  ).format(this);
  String get toFormatDateTime => DateFormat('yyyy-MM-dd HH:mm').format(this);
  String get toDayAndMonth => DateFormat(
    "d MMMM",
    Languages.currentLocale.languageCode,
  ).format(this);
  String get toFormatTimeTo12H => DateFormat(
    "h:mma",
    Languages.currentLocale.languageCode,
  ).format(this);
}

extension TimeOfDayExtension on TimeOfDay {
  String get toFormatTimeTo24H => '$hour:$minute';

  String get toFormatTimeTo12H =>
      DateFormat('h:mma').format(DateTime(2025, 1, 1, hour, minute));

  DateTime get toFormatDateTime => DateTime(2025, 1, 1, hour, minute);

  Duration getDifference({required TimeOfDay fromTime}) {
    return DateTime(
      2025,
      1,
      1,
      fromTime.hour,
      fromTime.minute,
    ).difference(DateTime(2025, 1, 1, hour, minute));
  }
}

extension TimeFormat on Duration {
  String get formatSecondsOnly {
    final seconds = inSeconds.remainder(60);
    return seconds.toString().padLeft(2, '0');
  }
}

extension DateTimeFormat on DateTime {
  String get toMonth => DateFormat.LLL(
    Languages.currentLocale.languageCode,
  ).format(this);
  String get toYear => DateFormat('yyyy').format(this);
}
