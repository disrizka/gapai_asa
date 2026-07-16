// To parse this JSON data, do
//
//     final checkinResponse = checkinResponseFromJson(jsonString);

import 'dart:convert';

CheckinResponse checkinResponseFromJson(String str) =>
    CheckinResponse.fromJson(json.decode(str));

String checkinResponseToJson(CheckinResponse data) =>
    json.encode(data.toJson());

class CheckinResponse {
  final String? message;
  final Data? data;

  CheckinResponse({this.message, this.data});

  factory CheckinResponse.fromJson(Map<String, dynamic> json) =>
      CheckinResponse(
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {"message": message, "data": data?.toJson()};
}

class Data {
  final int? userId;
  final String? checkIn;
  final String? checkInLocation;
  final double? checkInLat;
  final double? checkInLng;
  final String? checkInAddress;
  final String? status;
  final dynamic alasanIzin;
  final String? updatedAt;
  final String? createdAt;
  final int? id;

  Data({
    this.userId,
    this.checkIn,
    this.checkInLocation,
    this.checkInLat,
    this.checkInLng,
    this.checkInAddress,
    this.status,
    this.alasanIzin,
    this.updatedAt,
    this.createdAt,
    this.id,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    userId: json["user_id"],
    checkIn: json["check_in"],
    checkInLocation: json["check_in_location"],
    checkInLat: json["check_in_lat"]?.toDouble(),
    checkInLng: json["check_in_lng"]?.toDouble(),
    checkInAddress: json["check_in_address"],
    status: json["status"],
    alasanIzin: json["alasan_izin"],
    updatedAt: json["updated_at"],
    createdAt: json["created_at"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "check_in": checkIn,
    "check_in_location": checkInLocation,
    "check_in_lat": checkInLat,
    "check_in_lng": checkInLng,
    "check_in_address": checkInAddress,
    "status": status,
    "alasan_izin": alasanIzin,
    "updated_at": updatedAt,
    "created_at": createdAt,
    "id": id,
  };
}
