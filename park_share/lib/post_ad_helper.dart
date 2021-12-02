import 'post_ad_main.dart';
//import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FireBaseHelper {

  FireBaseHelper._privateConstructor();

  static FireBaseHelper fbHelper = FireBaseHelper._privateConstructor();

  //Firebase.initializeApp();
  CollectionReference collectionReference = FirebaseFirestore.instance.collection("Ads");

  Future<void> postAd(String lot, String title, String note, String userID, String availableFrom, String availableTill, double rate,) {
    return collectionReference
      .add({
          'ParkingLot': lot,
          'Title': title,
          'UserComments': note,
          'UserPosted': userID,
          'Cost': rate,
          'AvailableFrom': availableFrom,
          'AvailableTill': availableTill,
          'Available': true,
        })
      .then((value) => print("Ad posted"))
      .catchError((error) => print("Failed to post ad: $error"));
  }

}

class RentalRateFormatter {

  RentalRateFormatter._privateConstructor();
  static RentalRateFormatter rateFormatter = RentalRateFormatter._privateConstructor();
  

  static String formatRate(String input){
    String formattedString = input.trim();
    int decimalIndex = input.indexOf('.');
    int inputLength = input.length;

    if(decimalIndex == -1){
      return input;
    }else if(inputLength == decimalIndex + 1){
      formattedString = input.substring(0,decimalIndex+1) + "00";
    }else if(inputLength == decimalIndex + 2){
      formattedString = input.substring(0,decimalIndex+2) + "0";
    }else if(inputLength >= decimalIndex + 3){
      formattedString = input.substring(0,decimalIndex+3);
    }

    return formattedString;
  }
}


class DateTimerHelper {
  
  //String _setTime, _setDate;

  //String _hour, _minute, _time;

  //String dateTime;

  DateTime selectedDate = DateTime.now();

  TimeOfDay selectedTime = TimeOfDay(hour: 00, minute: 00);
}