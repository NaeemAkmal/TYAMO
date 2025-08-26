import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tyamo/Model/my_user.dart';

class UserDatabase {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<bool> createUserInDb(MyUser user) async {
    try {
      await firestore.collection("users").doc(user.uid).set({
        "uid": user.uid,
        "email": user.email,
        "password": user.password,
        "phone": user.phone,
        "avatarUrl": user.avatarUrl,
        "username": user.username,
        "displayname": user.displayname,
        "frienduid": user.frienduid,
        "chatroomid": user.chatroomid,
        "gender": user.gender,
        "accountCreated": Timestamp.now(),
      });
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<MyUser> getUserInfoById(String uid) async {
    MyUser myUser = MyUser();
    DocumentSnapshot<Map<String, dynamic>> documentSnapshot = await firestore
        .collection("users")
        .doc(uid)
        .get();
    var data = documentSnapshot.data();
    if (data != null) {
      myUser.uid = data['uid'];
      myUser.email = data['email'];
      myUser.phone = data['phone'];
      myUser.avatarUrl = data['avatarUrl'];
      myUser.username = data['username'];
      myUser.displayname = data['displayname'];
      myUser.frienduid = data['frienduid'];
      myUser.chatroomid = data['chatroomid'];
      myUser.gender = data['gender'];
    }
    return myUser;
  }
}
