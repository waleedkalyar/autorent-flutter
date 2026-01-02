import 'dart:io';

import 'package:data/lib.dart';
import 'package:data/src/network/base/base_request_handler.dart';
import 'package:domain/src/models/user/user_model.dart';
import 'package:domain/src/requests/contact/contact_request.dart';
import 'package:domain/src/requests/lease/car_lease_request.dart';
import 'package:domain/src/requests/lease/corporate_lease_request.dart';
import 'package:domain/src/requests/lease/roadside_lease_request.dart';
import 'package:domain/src/requests/feedback/feedback_request.dart';
import 'package:domain/src/requests/profile/profile_detail_request.dart';
import 'package:domain/src/responses/base/base_response.dart';
import 'package:domain/src/sealed/network_result.dart';
import 'package:http/http.dart' as http;

class ProfileRepoImpl with BaseRequestHandler implements ProfileRepo {
  @override
  Future<NetworkResult<Map<String, dynamic>>> updateProfileDetails(
      ProfileDetailRequest request, Map<String, File> files) {
    return handleApiFutureMultipart(
      endPoint: PROFILE_DETAIL_ENDPOINT,
      files: files,
      formData: request.toJson(),
      authorizationToken:
          "Bearer ${PreferenceManager.getInstance().getSession().plainTextToken}",

      //   PreferenceManager.getInstance().getSession().plainTextToken
    );
  }

  @override
  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>> submitContactForm(
      ContactRequest request) async {
    return handleApiFutureWithBase(
        endPoint: CONTACT_US_ENDPOINT,
        methodFunction: http.post,
        formData: request.toJson());
  }

  @override
  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>> submitFeedbackForm(
      FeedbackRequest request) async {
    return handleApiFutureWithBase(
        endPoint: FEEDBACK_ENDPOINT,
        methodFunction: http.post,
        formData: request.toJson());
  }

  @override
  Future<NetworkResult<UserModel>> fetchUserDetail(int userId) async {
    //print("End Point -> ${GET_PROFILE_DETAIL_ENDPOINT}/$userId");
    return handleApiFuture(
        endPoint: GET_PROFILE_DETAIL_ENDPOINT,
        methodFunction: http.get,
        authorizationToken:
            PreferenceManager.getInstance().getSession().plainTextToken);
  }

  @override
  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>> submitCarLeaseForm(
      CarLeaseRequest request) async {
    return handleApiFutureWithBase(
        endPoint: CAR_LEASE_ENDPOINT,
        methodFunction: http.post,
        formData: request.toJson());
  }

  @override
  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>>
      submitCorporateLeaseForm(CorporateLeaseRequest request) async {
    return handleApiFutureWithBase(
        endPoint: CORPORATE_LEASE_ENDPOINT,
        methodFunction: http.post,
        formData: request.toJson());
  }

  @override
  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>>
      submitRoadsideLeaseForm(RoadsideLeaseRequest request) async {
    return handleApiFutureWithBase(
        endPoint: ROADSIDE_LEASE_ENDPOINT,
        methodFunction: http.post,
        formData: request.toJson());
  }

  @override
  Future<NetworkResult<BaseResponse<String?>>> updateProfileInfo(
      String firstName, String lastName, String phone) async {
    return handleApiFutureWithBase(
        endPoint: UPDATE_PROFILE_INFO_ENDPOINT,
        methodFunction: http.post,
        formData: {
          "first_name": firstName,
          "last_name": lastName,
          "email": PreferenceManager.getInstance().getSession().email,
          "phone": phone,
          "_method": "put"
        },
        authorizationToken:
            PreferenceManager.getInstance().getSession().plainTextToken);
  }

  @override
  Future<NetworkResult<String?>> logout() async {
    return handleApiFutureWithBase(
        endPoint: USER_LOGOUT_ENDPOINT,
        methodFunction: http.post,
        authorizationToken:
            PreferenceManager.getInstance().getSession().plainTextToken);
  }

  @override
  Future<NetworkResult<BaseResponse>> deleteAccount(String reason) {
    return handleApiFutureWithBase(
        endPoint: USER_DELETE_ACCOUNT_ENDPOINT,
        methodFunction: http.post,
        formData: {"reason": reason},
        authorizationToken:
        PreferenceManager.getInstance().getSession().plainTextToken);
  }



}
