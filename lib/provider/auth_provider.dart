// import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
// import 'package:nb_utils/nb_utils.dart';
// import 'package:tenger/api/request.dart';
// import 'package:tenger/model/user_model.dart';

class AuthProvider extends ChangeNotifier {
  bool loading = false;
  bool loggedIn = false;
  // UserModel userData = UserModel(
  //   id: "",
  //   pk: 0,
  //   phone: '',
  //   nickname: "",
  //   photo: "",
  //   isEmployee: false,
  //   isStudent: false,
  //   isTeacher: false,
  // );

  // updateUserData() async {
  //   loading = true;
  //   notifyListeners();
  //   try {
  //     var response = await SendRequests.queryME();
  //     userData = UserModel.fromMap(response);
  //     return true;
  //   } catch (e) {
  //     print("error --> ${e.toString()}");
  //   }
  //   loading = false;
  //   notifyListeners();
  //   return false;
  // }

  // signout() async {
  //   removeKey("token");
  // }

  // Future<void> getUserData() async {
  //   try {
  //     var response = await ApiHelper().get("customer/profile", params: {});
  //     userData = UserModel.fromMap(response);
  //     notifyListeners();
  //   } catch (e) {
  //     print(e.toString());
  //   }
  // }

  // updateUserData(body) async {
  //   try {
  //     var response = await ApiHelper().post("customer/profile", params: body);
  //     print(response);
  //     if (response['success'] == true) {
  //       getUserData();
  //       return true;
  //     }
  //   } catch (e) {
  //     print(e.toString());
  //     return false;
  //   }
  // }
}
