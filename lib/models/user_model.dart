import 'dart:convert';

class UserData {
  int? success;
  String? message;
  Data? data;

  UserData({this.success, this.message, this.data});

  UserData.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }

  factory UserData.fromString(String jsonString) {
    final json = jsonDecode(jsonString);
    return UserData.fromJson(json);
  }

  String toJsonString() {
    return jsonEncode(toJson());
  }
}

class Data {
  User? user;
  String? token;

  Data({this.user, this.token});

  Data.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['token'] = token;
    return data;
  }
}

class User {
  int? id;
  String? name;
  String? email;
  dynamic emailVerifiedAt;
  dynamic passwordResetToken;
  dynamic passwordResetExpiresAt;
  String? role;
  dynamic otp;
  dynamic otpExpiresAt;
  int? profileCompleted;
  int? isVerified;
  int? isActive;
  int? isNotification;
  String? status;
  String? firstName;
  String? lastName;
  String? phone;
  String? bio;
  dynamic avatar;
  String? address;
  dynamic currentLat;
  dynamic currentLng;
  dynamic lastLocationUpdate;
  dynamic businessName;
  dynamic location;
  dynamic openTime;
  dynamic closeTime;
  dynamic profilePicture;
  dynamic vehicleCategory;
  dynamic driverLicense;
  dynamic taxiOperatorLicense;
  dynamic vehicleRegistration;
  dynamic insuranceCard;
  String? createdAt;
  String? updatedAt;

  User(
      {this.id,
        this.name,
        this.email,
        this.emailVerifiedAt,
        this.passwordResetToken,
        this.passwordResetExpiresAt,
        this.role,
        this.otp,
        this.otpExpiresAt,
        this.profileCompleted,
        this.isVerified,
        this.isActive,
        this.isNotification,
        this.status,
        this.firstName,
        this.lastName,
        this.phone,
        this.bio,
        this.avatar,
        this.address,
        this.currentLat,
        this.currentLng,
        this.lastLocationUpdate,
        this.businessName,
        this.location,
        this.openTime,
        this.closeTime,
        this.profilePicture,
        this.vehicleCategory,
        this.driverLicense,
        this.taxiOperatorLicense,
        this.vehicleRegistration,
        this.insuranceCard,
        this.createdAt,
        this.updatedAt});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    emailVerifiedAt = json['email_verified_at'];
    passwordResetToken = json['password_reset_token'];
    passwordResetExpiresAt = json['password_reset_expires_at'];
    role = json['role'];
    otp = json['otp'];
    otpExpiresAt = json['otp_expires_at'];
    profileCompleted = json['profile_completed'];
    isVerified = json['is_verified'];
    isActive = json['is_active'];
    isNotification = json['is_notification'];
    status = json['status'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    phone = json['phone'];
    bio = json['bio'];
    avatar = json['avatar'];
    address = json['address'];
    currentLat = json['current_lat'];
    currentLng = json['current_lng'];
    lastLocationUpdate = json['last_location_update'];
    businessName = json['business_name'];
    location = json['location'];
    openTime = json['open_time'];
    closeTime = json['close_time'];
    profilePicture = json['profile_picture'];
    vehicleCategory = json['vehicle_category'];
    driverLicense = json['driver_license'];
    taxiOperatorLicense = json['taxi_operator_license'];
    vehicleRegistration = json['vehicle_registration'];
    insuranceCard = json['insurance_card'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['email_verified_at'] = emailVerifiedAt;
    data['password_reset_token'] = passwordResetToken;
    data['password_reset_expires_at'] = passwordResetExpiresAt;
    data['role'] = role;
    data['otp'] = otp;
    data['otp_expires_at'] = otpExpiresAt;
    data['profile_completed'] = profileCompleted;
    data['is_verified'] = isVerified;
    data['is_active'] = isActive;
    data['is_notification'] = isNotification;
    data['status'] = status;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['phone'] = phone;
    data['bio'] = bio;
    data['avatar'] = avatar;
    data['address'] = address;
    data['current_lat'] = currentLat;
    data['current_lng'] = currentLng;
    data['last_location_update'] = lastLocationUpdate;
    data['business_name'] = businessName;
    data['location'] = location;
    data['open_time'] = openTime;
    data['close_time'] = closeTime;
    data['profile_picture'] = profilePicture;
    data['vehicle_category'] = vehicleCategory;
    data['driver_license'] = driverLicense;
    data['taxi_operator_license'] = taxiOperatorLicense;
    data['vehicle_registration'] = vehicleRegistration;
    data['insurance_card'] = insuranceCard;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
