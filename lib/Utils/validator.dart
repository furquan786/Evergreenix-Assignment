import 'package:intl/intl.dart';

class Validator {
  static bool validateEmail(String value) {
    Pattern pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    RegExp regex = RegExp(pattern.toString());
    return (!regex.hasMatch(value)) ? false : true;
  }

  static bool isPasswordCompliant(String password, [int minLength = 6]) {
    if (password.isEmpty) {
      return false;
    }

    bool hasUppercase = password.contains(RegExp(r'[A-Z]'));
    bool hasDigits = password.contains(RegExp(r'[0-9]'));
    bool hasLowercase = password.contains(RegExp(r'[a-z]'));
    bool hasSpecialCharacters = password.contains(
      RegExp(r'[!@#$%^&*(),.?":{}|<>]'),
    );
    bool hasMinLength = password.length >= minLength;

    return hasDigits &
        hasUppercase &
        hasLowercase &
        hasSpecialCharacters &
        hasMinLength;
  }

  static bool isValidWebsite(String website) {
    var pattern = RegExp(
      '^(https?:\\/\\/)?' + // protocol
          '((([a-z\\d]([a-z\\d-]*[a-z\\d])*)\\.)+[a-z]{2,}|' + // domain name
          '((\\d{1,3}\\.){3}\\d{1,3}))' + // OR ip (v4) address
          '(\\:\\d+)?(\\/[-a-z\\d%_.~+]*)*' + // port and path
          '(\\?[;&a-z\\d%_.~+=-]*)?', //+ // query string
      //'(\\#[-a-z\\d_]*)?i'
    ); // fragment locator

    return website.contains(pattern);
  }

  static String formateDateMM_dd_yyy(date) {
    print("Date :  " + date);
    return (date == null || date.toString().trim().isEmpty || date == "null")
        ? ""
        : DateFormat("MM-dd-yyyy").format(DateTime.parse(date).toLocal());
  }

  static String formateDatedd_MM_yyy(date) {
    return (date == null || date.toString().trim().isEmpty)
        ? ""
        : DateFormat("dd-MM-yyyy").format(DateTime.parse(date).toLocal());
  }

  static String formateDateTime_AmPm(date) {
    return (date == null || date.toString().trim().isEmpty)
        ? ""
        : DateFormat("MM-dd-yyyy hh:mm a").format(DateTime.parse(date));
  }

  static String formateTime_hh_mm_ss_a(date) {
    return (date == null || date.toString().trim().isEmpty)
        ? ""
        : DateFormat("hh:mm:ss a").format(DateTime.parse(date));
  }

  static String getTimeDuration(dynamic duration) {
    double a = double.parse(duration.toString());

    return (a / 60).truncate().toString() +
        "h " +
        a.remainder(60).ceil().toString() +
        "m";
  }

  static String calculateTime(DateTime time) {
    Duration compare(DateTime x, DateTime y) {
      return Duration(
        microseconds: (x.microsecondsSinceEpoch - y.microsecondsSinceEpoch)
            .abs(),
      );
    }

    DateTime x = DateTime.now();
    DateTime y = time;

    Duration diff = compare(x, y);
    int days = diff.inDays;
    int hours = diff.inHours;
    int minutes = diff.inMinutes;
    final yesterday = DateTime(x.year, x.month, x.day - 1);
    final toDate = DateTime(y.year, y.month, y.day);
    String? hoursMins = "";
    String result = '';
    if (toDate == yesterday) {
      result = "1d";
      return result;
    } else {
      hoursMins = DateFormat.jm().format(time).toString();

      if (days > 365) {
        result = '${(days / 365).floor().toString()}Y';
      } else if (days > 30) {
        result = '${(days / 30).floor().toString()}mon';
      } else if (days > 7) {
        result = '${(days / 7).floor().toString()}w';
      } else if (days >= 1) {
        result = '${days}d';
      } else if (hours > 1) {
        result = hoursMins;
      } else if (minutes > 1) {
        result = hoursMins;
      } else {
        result = hoursMins;
      }

      return result;
    }
  }
}
