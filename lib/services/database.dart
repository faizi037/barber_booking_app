import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseMethods {
  //  Save user info in "users" collection
  Future addUserInfo(Map<String, dynamic> userInfoMap, String id) async {
    await FirebaseFirestore.instance.collection("users").doc(id).set(userInfoMap);
  }

  //  Save booking info in "Bookings" collection
  Future addUserBooking(Map<String, dynamic> addBooking) async {
    await FirebaseFirestore.instance.collection("Bookings").add(addBooking);
  }
}
