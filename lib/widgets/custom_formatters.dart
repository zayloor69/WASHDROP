import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class IndonesianPhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text;

    // 1. Auto-convert starting '0' to '+62'
    if (text == '0') {
      return const TextEditingValue(
        text: '+62 ',
        selection: TextSelection.collapsed(offset: 4),
      );
    }

    // Ensure it always starts with +62
    if (!text.startsWith('+62')) {
      // If they delete everything, or try to type something else, force +62
      if (text.isEmpty) return newValue;
      text = '+62 $text';
    }

    // 2. Formatting: +62 XXX-XXXX-XXXX
    // Strip everything except numbers after +62
    String digits = text.substring(3).replaceAll(RegExp(r'\D'), '');
    
    String formatted = '+62 ';
    for (int i = 0; i < digits.length; i++) {
      if (i == 3 || i == 7 || i == 11) {
        formatted += '-';
      }
      formatted += digits[i];
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class IndonesianCurrencyFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue.copyWith(text: '');
    }

    // Remove all non-digits
    String digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return const TextEditingValue(text: '');

    final double value = double.parse(digits);
    final formatter = NumberFormat('#,###', 'id_ID');
    String newText = formatter.format(value);

    return newValue.copyWith(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}
