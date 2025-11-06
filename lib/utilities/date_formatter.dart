import 'package:intl/intl.dart';

String time(int? timeStamp, int? timeZoneOffset) {
  DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(
    (timeStamp! + timeZoneOffset!) * 1000,
    isUtc: true,
  );

  String formattedTime = DateFormat('hh:mm a').format(dateTime);

  return formattedTime;
}
