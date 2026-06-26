import 'package:dharmik_task_ftfl/models/user_model.dart';
import 'package:dharmik_task_ftfl/networks/network_api_services.dart';
import 'package:dharmik_task_ftfl/values/urls.dart';
import 'package:dio/dio.dart';

class UserRepo {
  final NetworkApiServices _networkApiServices = NetworkApiServices();

  Future<UserModel> getUsers({required Map<String, dynamic> qp}) async {
    final Response response = await _networkApiServices.getApi(url: '', qp: qp);
    return UserModel.fromJson(response.data);
  }
}
