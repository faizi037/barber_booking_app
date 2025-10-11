import 'package:shared_preferences/shared_preferences.dart';


class SharedpreferenceHelper{
  static String userIdKey = "USERKEY";
  static String userNameKey = "USERNAMEKEY";
  static String userEmailKey = "USEREMAILKEY";


  Future<bool> saveUserID(String getUerId) async{
SharedPreferences prefs = await SharedPreferences.getInstance();
return prefs.setString(userIdKey, getUerId);
  }

Future<bool> saveUserName(String getUserName) async{
SharedPreferences prefs = await SharedPreferences.getInstance();
return prefs.setString(userNameKey, getUserName);

  }

  Future<bool> saveUserEmail(String getUerEmail) async{
SharedPreferences prefs = await SharedPreferences.getInstance();
return prefs.setString(userEmailKey, getUerEmail);
  }

  Future <String?> getUserId() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString(userIdKey);
  }


Future <String?> getUserName() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString(userNameKey);
  }

  Future <String?> getUserEmail() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString(userEmailKey);
  }

}