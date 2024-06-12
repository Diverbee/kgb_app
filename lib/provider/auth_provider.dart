import 'package:flutter/material.dart';
import 'package:kgb/api/request.dart';
import 'package:kgb/model/user_model.dart';
import 'package:nb_utils/nb_utils.dart';

class AuthProvider extends ChangeNotifier {
  bool loading = false;
  bool loggedIn = false;
  UserModel userData = UserModel(
    id: "",
    avatar: "",
    email: "",
    firstName: "",
    lastName: "",
    phone: "",
  );

  updateUserData() async {
    loading = true;
    notifyListeners();
    try {
      var response = await SendRequests.queryME();
      if (response != null) {
        userData = UserModel.fromMap(response);
      }
      loggedIn = true;
      notifyListeners();
      return true;
    } catch (e) {
      print("error --> ${e.toString()}");
    }
    loading = false;
    notifyListeners();
    return false;
  }

  signout() async {
    removeKey("token");
    loggedIn = false;
    userData = UserModel(
      id: "",
      avatar: "",
      email: "",
      firstName: "",
      lastName: "",
      phone: "",
    );
    notifyListeners();
  }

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
