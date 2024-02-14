import 'dart:developer';

import 'package:intl/intl.dart';

class DateHelper {
  static final DateFormat _defaultDisplayDateFormat =
      DateFormat('yyyy/MM/dd', 'en');

  static final DateFormat _defaultDisplayTimeFormat =
      DateFormat('hh:mm aa', 'en');
  static final DateFormat _defaultServerDateFormat =
      DateFormat('yyyy-MM-dd', 'en');

  /// Takes dateTime and returns date string in yyyy-MM-dd format
  static String getFormattedServerDate(DateTime dateTime) {
    return _defaultServerDateFormat.format(dateTime);
  }

  /// Takes dateTime and returns date string in yyyy/MM/dd format
  static String getFormattedDisplayDate(DateTime? dateTime) {
    return _defaultDisplayDateFormat.format(dateTime ?? DateTime.now());
  }

  static String getFormattedDisplayTime(DateTime? dateTime) {
    return _defaultDisplayTimeFormat.format(dateTime ?? DateTime.now());
  }

  /// Returns dataTime from server date string
  ///
  /// 1999-01-01 -> DateTime(1999,01,01)
  static DateTime? getDateTimeFromServerDate(String dateTime) {
    try {
      return _defaultServerDateFormat.parse(dateTime);
    } catch (ex) {
      log(ex.toString());
      return null;
    }
  }

  /// Returns  DateTime format from dispay date string
  ///
  /// 1999/01/01 -> DateTime(1999,01,01)
  static DateTime? getDateTimeFromDisplayDate(String dateTime) {
    try {
      return _defaultDisplayDateFormat.parse(dateTime);
    } catch (ex) {
      log(ex.toString());
      return null;
    }
  }

  /// Returns display date string from server date string
  ///
  /// 1999-01-01 -> 1999/01/01
  static String? getDisplayDateStringFromServerString(String value) {
    if (value.isEmpty) return "";
    final datetime = getDateTimeFromServerDate(value);
    if (datetime == null) return null;
    return _defaultDisplayDateFormat.format(datetime);
  }

  /// Returns display date string from server date string
  ///
  /// 1999/01/01 -> 1999-01-01
  static String? getServerDateStringFromDisplayString(String value) {
    if (value.isEmpty) return "";
    final datetime = getDateTimeFromDisplayDate(value);
    if (datetime == null) return null;
    return _defaultServerDateFormat.format(datetime);
  }

  /// Returns dateTime from String date of [05/12/2022 17:53:57] format
  static DateTime? getDateFromServerDate(String dateTime) {
    try {
      return DateTime.parse(dateTime);
    } catch (ex) {
      log(ex.toString());
      return null;
    }
  }

  static DateTime getPrevMonthDate(DateTime dateTime) {
    List<int> daysInMonthList = [
      0,
      31,
      28,
      31,
      30,
      31,
      30,
      31,
      31,
      30,
      31,
      30,
      31
    ];
    //February has 29 days incase of leap year
    if (dateTime.year % 4 == 0) {
      daysInMonthList = [0, 31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
    }
    var prevMonth =
        dateTime.subtract(Duration(days: daysInMonthList[dateTime.month]));

    return prevMonth;
  }

  static List<DateTime> getLastSixMonthDate(
      {shouldIncludeCurrentMonth = false}) {
    List<DateTime> dateList = [];
    var currDate = DateTime(DateTime.now().year, DateTime.now().month, 15);
    if (shouldIncludeCurrentMonth) {
      dateList.add(currDate);
      for (var i = 0; i < 5; i++) {
        dateList.add(getPrevMonthDate(currDate));
        currDate = getPrevMonthDate(currDate);
      }
    } else {
      for (var i = 0; i < 6; i++) {
        dateList.add(getPrevMonthDate(currDate));
        currDate = getPrevMonthDate(currDate);
      }
    }
    return dateList;
  }
}
