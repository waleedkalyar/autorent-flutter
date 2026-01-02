import 'dart:io';

import 'package:domain/lib.dart';

abstract class ProfileRepo {
  Future<NetworkResult<Map<String, dynamic>>> updateProfileDetails(
      ProfileDetailRequest request, Map<String, File> files);

  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>> submitContactForm(
      ContactRequest request);

  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>> submitFeedbackForm(
      FeedbackRequest request);

  Future<NetworkResult<UserModel>> fetchUserDetail(int userId);

  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>> submitCarLeaseForm(
      CarLeaseRequest request);

  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>>
      submitCorporateLeaseForm(CorporateLeaseRequest request);

  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>>
      submitRoadsideLeaseForm(RoadsideLeaseRequest request);

  Future<NetworkResult<BaseResponse<String?>>> updateProfileInfo(
      String firstName, String lastName, String phone);

  Future<NetworkResult<String?>> logout();

  Future<NetworkResult<BaseResponse<dynamic>>> deleteAccount(String reason);
}
