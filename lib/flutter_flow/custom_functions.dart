import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

DateTime? getNextEligibleDonationDate(DateTime? lastDonationDate) {
  if (lastDonationDate == null) return null;
  return lastDonationDate.add(Duration(days: 56));
}

String? getDaysUntilEligible(DateTime? lastDonationDate) {
  if (lastDonationDate == null) return 'No previous donation';

  final nextEligibleDate = lastDonationDate.add(Duration(days: 56));
  final today = DateTime.now();
  final daysLeft = nextEligibleDate.difference(today).inDays;

  if (daysLeft <= 0) {
    return 'Eligible Now';
  } else {
    return '$daysLeft Days';
  }
}

String? getRewardLevel(int? donationCount) {
  final count = donationCount ?? 0;

  if (count > 100) return "Level 11";
  if (count >= 76) return "Level 10";
  if (count >= 51) return "Level 9";
  if (count >= 41) return "Level 8";
  if (count >= 31) return "Level 7";
  if (count >= 21) return "Level 6";
  if (count >= 16) return "Level 5";
  if (count >= 11) return "Level 4";
  if (count >= 6) return "Level 3";
  if (count >= 2) return "Level 2";
  if (count >= 1) return "Level 1";
  return "Level 0";
}

double? getNextLevelTarget(int? donationCount) {
  final count = donationCount ?? 0;

  if (count < 2) return 2;
  if (count < 6) return 6;
  if (count < 11) return 11;
  if (count < 16) return 16;
  if (count < 21) return 21;
  if (count < 31) return 31;
  if (count < 41) return 41;
  if (count < 51) return 51;
  if (count < 76) return 76;
  if (count < 101) return 101;
  return 0; // Already max level
}

double? getLatitude(LatLng? location) {
  double getLatitude(LatLng location) {
    return location.latitude;
  }
}

double? getLongitude(LatLng? location) {
  double getLongitude(LatLng location) {
    return location.longitude;
  }
}

String? latLngToString(LatLng? inputLocation) {
  // return inputLocation as string
  if (inputLocation == null) {
    return null;
  }
  return '${inputLocation.latitude},${inputLocation.longitude}';
}

List<LatLng>? listDoubletoLatLng(
  List<double>? latitude,
  List<double>? longitude,
) {
  // return latitude and longitude combined
  if (latitude == null ||
      longitude == null ||
      latitude.length != longitude.length) {
    return null;
  }

  List<LatLng> latLngList = [];
  for (int i = 0; i < latitude.length; i++) {
    latLngList.add(LatLng(latitude[i], longitude[i]));
  }

  return latLngList;
}

int? sumDonationAmounts(List<DonationLogRecord>? totalAmount) {
  int sumDonationAmounts(List<dynamic>? totalAmount) {
    if (totalAmount == null) return 0;
    int total = 0;
    for (var doc in totalAmount) {
      total += int.tryParse(doc['amount'].toString()) ?? 0;
    }
    return total;
  }
}

int? indexMarkerIdentifier(
  LatLng? centreMarkerCoordinate,
  LatLng? listofLocation,
) {
  // return index of argument 1 in argument 2
  if (centreMarkerCoordinate == null || listofLocation == null) {
    return null;
  }

  // Assuming listofLocation is a list of LatLng
  List<LatLng> locations = [
    listofLocation
  ]; // Replace with actual list if needed

  for (int i = 0; i < locations.length; i++) {
    if (locations[i] == centreMarkerCoordinate) {
      return i;
    }
  }

  return null; // Return null if not found
}
