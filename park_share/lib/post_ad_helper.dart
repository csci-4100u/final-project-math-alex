import 'post_ad_main.dart';
//import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:ui';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class FireBaseHelper {
  FireBaseHelper._privateConstructor();
  String QRCodeLink = "";

  static FireBaseHelper fbHelper = FireBaseHelper._privateConstructor();

  //Firebase.initializeApp();
  CollectionReference collectionReference =
      FirebaseFirestore.instance.collection("Ads");
  Future<void> uploadImage(File imageFile, String ImageName) async {
    String url;
    FirebaseStorage _storage = FirebaseStorage.instance;
    Reference ref = _storage.ref().child("${ImageName}");
    UploadTask uploadTask = ref.putFile(imageFile);
    var dowurl =
        await (await uploadTask.whenComplete(() => null)).ref.getDownloadURL();
    QRCodeLink = dowurl.toString();
  }

  Future<void> postAd(
    String lot,
    String title,
    String note,
    String userID,
    String availableFrom,
    String availableTill,
    String QRImageLink,
    double rate,
  ) {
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
          'QRCodeUrl': QRImageLink
        })
        .then((value) => print("Ad posted"))
        .catchError((error) => print("Failed to post ad: $error"));
  }
}

class RentalRateFormatter {
  RentalRateFormatter._privateConstructor();
  static RentalRateFormatter rateFormatter =
      RentalRateFormatter._privateConstructor();

  static String formatRate(String input) {
    String formattedString = input.trim();
    int decimalIndex = input.indexOf('.');
    int inputLength = input.length;

    if (decimalIndex == -1) {
      return input;
    } else if (inputLength == decimalIndex + 1) {
      formattedString = input.substring(0, decimalIndex + 1) + "00";
    } else if (inputLength == decimalIndex + 2) {
      formattedString = input.substring(0, decimalIndex + 2) + "0";
    } else if (inputLength >= decimalIndex + 3) {
      formattedString = input.substring(0, decimalIndex + 3);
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
