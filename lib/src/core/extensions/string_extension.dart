import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

extension FormatString on String {
  String get hideNumbersWithoutLastFourDigits {
    if (length <= 4) return '****';

    final firstThree = substring(0, 3);
    final lastFour = substring(length - 4);
    final hiddenPart = '*' * (length - 7);

    return '$firstThree$hiddenPart$lastFour';
  }

  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1)}";
  }

  int get toInt {
    final clean = replaceAll(',', '');
    return int.tryParse(clean) ?? 0;
  }

  double get toDouble {
    final clean = replaceAll(',', '');
    return double.tryParse(clean) ?? 0;
  }

  String get formatWithComma {
    final clean = replaceAll(',', '');
    final number = int.tryParse(clean);
    if (number == null) return this;
    return NumberFormat('#,###').format(number);
  }

  String toCurrency() {
    final formatter = NumberFormat("#,###");
    return formatter.format(double.parse(this));
  }

  void copyToClipboard() {
    Clipboard.setData(ClipboardData(text: this));
  }

  String get locale {
    return Intl.message(this);
  }

  bool isNumeric() {
    return double.tryParse(this) != null;
  }

  String toCamelCase() {
    return this[0].toUpperCase() +
        substring(1).replaceAllMapped(
          RegExp('[_-](.)'),
          (Match match) => match.group(1)!.toLowerCase(),
        );
  }

  String to24H() {
    final parts = split(' ');
    final time = parts[0];
    final period = parts[1];

    final timeParts = time.split(':');
    int hours = int.parse(timeParts[0]);
    final minutes = timeParts[1];

    if (period == 'PM' && hours != 12) {
      hours += 12;
    } else if (period == 'AM' && hours == 12) {
      hours = 0;
    }

    final hoursString = hours.toString().padLeft(2, '0');
    return '$hoursString:$minutes';
  }
}

extension FormatDouble on double {
  String toCurrency() {
    final formatter = NumberFormat("#,###");
    return formatter.format(this);
  }
}

extension ArabicDateParsing on String {
  String toEnglishNumbers() {
    const map = {
      '٠': '0',
      '١': '1',
      '٢': '2',
      '٣': '3',
      '٤': '4',
      '٥': '5',
      '٦': '6',
      '٧': '7',
      '٨': '8',
      '٩': '9',
      '۰': '0',
      '۱': '1',
      '۲': '2',
      '۳': '3',
      '۴': '4',
      '۵': '5',
      '۶': '6',
      '۷': '7',
      '۸': '8',
      '۹': '9',
    };

    return split('').map((e) => map[e] ?? e).join();
  }

  List<String> extractNumbers() {
    final regex = RegExp(r'[\d٠-٩۰-۹]+(?:[.,][\d٠-٩۰-۹]+)*');
    final matches = regex.allMatches(this);

    return matches.map((m) {
      return m.group(0)!.split('').map((ch) {
        final code = ch.codeUnitAt(0);
        // أرقام عربية ٠-٩
        if (code >= 0x0660 && code <= 0x0669) {
          return String.fromCharCode(code - 0x0660 + 48);
        }
        // أرقام فارسية ۰-۹
        if (code >= 0x06F0 && code <= 0x06F9) {
          return String.fromCharCode(code - 0x06F0 + 48);
        }
        return ch;
      }).join();
    }).toList();
  }
}
