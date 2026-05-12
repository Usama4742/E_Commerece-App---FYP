import 'dart:ffi';
import 'package:get/get.dart';
import 'package:intl/intl.dart';





class TFormatter {


  static String formatDate( DateTime? date) {
    date??= DateTime.now();
    return DateFormat('dd-mm-yyyy').format(date);//Customize date format
  }

static String formatCurrency(Double amount) {
    return NumberFormat.currency(locale:'en-US', symbol: '\$').format(amount);//Customize the currency locale  and symbol as need
}

static String formatPhoneNumber (String phoneNumber) {
    if(phoneNumber.length == 10){
      return '(${phoneNumber.substring(0, 3)}) ${phoneNumber.substring(3, 6)} ${phoneNumber.substring(6)}';
    }else if(phoneNumber.length == 11){
      return '(${phoneNumber.substring(0, 4)}) ${phoneNumber.substring(4, 7)} ${phoneNumber.substring(7)}';

    }
    //add more custom phone numbers format as needed
    return phoneNumber;
  }


  //non fully tested
  static String internationalFormatPhoneNumber(String phoneNumber) {
    // Remove any non-digit character from phone number
    var digitsOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');

    // Extract the country code from the digit only
    String countryCode = '+${digitsOnly.substring(0, 2)}';
    digitsOnly = digitsOnly.substring(2);

    // Initialize StringBuffer for formatted number
    final formattedNumber = StringBuffer();
    formattedNumber.write('($countryCode) ');

    // Define group length based on country code
    int groupLength = (countryCode == '+1') ? 3 : 2;

    int i = 0;
    while (i < digitsOnly.length) {
      int end = i + groupLength;
      formattedNumber.write(digitsOnly.substring(i, end));
      if (end < digitsOnly.length) {
        formattedNumber.write(' ');
      }
      i = end;
    }

    // Return the formatted phone number
    return formattedNumber.toString();
  }

}