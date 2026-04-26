import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutterproject/shoes.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';


class AuthController extends GetxController {
  FirebaseAuth auth = FirebaseAuth.instance;
  FirebaseFirestore firestore = FirebaseFirestore.instance;

void signUp(String email, String password,String name) async {
  try {
    // Create the user with email & password
   UserCredential userCredential = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
     // Save username to Firestore
      await firestore.collection('users').doc(userCredential.user!.uid).set({
        'username': name,
        'email': email,
        'createdAt': DateTime.now(),
      });



    Get.snackbar(
      "Firebase",
      "Sign Up successfully",
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  } catch (e) {
    Get.snackbar(
      "Error",
      e.toString(),
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }
}

void signIn(String email, String password ) async {
  try {
     UserCredential userCredential = await auth.signInWithEmailAndPassword(
      email: email,
      password: password,

    );
     // Fetch username from Firestore
    DocumentSnapshot userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(userCredential.user!.uid)
        .get();

    String username = userDoc['username'];

    Get.snackbar(
      "Login Successful",
      "Welcome back, $username 👋",
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color.fromARGB(255, 25, 162, 48),
      colorText: Colors.white,
    );


    Get.offAll(() => Shoes(username: username,));

  } catch (e) {
    Get.snackbar(
      "Login Failed ❌",
      e.toString(),
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }


}
// GoogleSignIn googleSignIn = GoogleSignIn();
// void signInWithGoogle()async{
//   GoogleSignInAccount? userAccount = await googleSignIn.signIn();
//   if(userAccount==null){
//     Get.snackbar("Firebase", "Please choose account again");
//   }
//   GoogleSignInAuthentication googleAuth = await userAccount!.authentication;
//   final credential = GoogleAuthProvider.credential(
//     idToken: googleAuth.idToken,
//     accessToken: googleAuth.accessToken,
//   );
//   await auth.signInWithCredential(credential);
//   Get.snackbar("Firebase", "Success");
//    Get.offAll(() => Shoes(username: ,));

// }
GoogleSignIn googleSignIn = GoogleSignIn();

void signInWithGoogle() async {
  try {
    GoogleSignInAccount? userAccount = await googleSignIn.signIn();

    if (userAccount == null) {
      Get.snackbar("Firebase", "Please choose an account again");
      return;
    }

    GoogleSignInAuthentication googleAuth = await userAccount.authentication;

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
      accessToken: googleAuth.accessToken,
    );

    // Sign in with Firebase
    UserCredential userCredential = await auth.signInWithCredential(credential);

    // Get user info
    final user = userCredential.user!;
    final username = user.displayName ?? "User";

    // Save to Firestore (only first time)
    final userDoc =
        FirebaseFirestore.instance.collection('users').doc(user.uid);

    final docSnapshot = await userDoc.get();
    if (!docSnapshot.exists) {
      await userDoc.set({
        'username': username,
        'email': user.email,
        'photoURL': user.photoURL,
        'createdAt': DateTime.now(),
        'signInMethod': 'google',
      });
    }

    Get.snackbar("Firebase", "Welcome, $username 👋");

    // Go to Shoes page
    Get.offAll(() => Shoes(username: username));

  } catch (e) {
    Get.snackbar(
      "Google Sign-In Error ❌",
      e.toString(),
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }
}



}