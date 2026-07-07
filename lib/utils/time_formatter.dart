import 'package:cloud_firestore/cloud_firestore.dart';


class TimeFormatter {


  static String format(
      Timestamp timestamp,
      ) {


    final date =
    timestamp.toDate();


    final now =
    DateTime.now();


    final difference =
    now.difference(date);



    if (difference.inSeconds < 60) {

      return "только что";

    }



    if (difference.inMinutes < 60) {

      return "${difference.inMinutes} мин назад";

    }



    if (difference.inHours < 24) {

      return "${difference.inHours} ч назад";

    }



    if (difference.inDays < 7) {

      return "${difference.inDays} дн назад";

    }



    return
      "${date.day}.${date.month}.${date.year}";


  }

}