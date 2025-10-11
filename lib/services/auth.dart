import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart'; // ✅ Import dotenv

class AuthMethods {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  //  Get current user
  getCurrentUser() async {
    return await auth.currentUser;
  }

  //  Sign out user
  Future SignOut() async {
    await auth.signOut();
    await _googleSignIn.signOut();
  }

  //  Delete current user
  Future deleteuser() async {
    User? user = await auth.currentUser;
    user?.delete();
  }

  //  Sign in with Google and link email/password (secure password from .env)
  Future<User?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await auth.signInWithCredential(credential);

      print("Signed in as: ${FirebaseAuth.instance.currentUser?.email}");

      //  Get hidden password from .env file
      final hiddenPassword = dotenv.env['PASSWORD'] ?? '';

      //  Only link if not already linked
      if (!(userCredential.user?.providerData
              .any((p) => p.providerId == 'password') ??
          false)) {
        await linkEmailPassword(hiddenPassword);
      }

      print(" Google Sign-In complete & linked to Email/Password.");
      return userCredential.user;
    } catch (e) {
      print("Google Sign-In error: $e");
      return null;
    }
  }

  //  Function to link Email/Password to current Google account
  Future<void> linkEmailPassword(String password) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;

      if (user != null && user.email != null) {
        final credential = EmailAuthProvider.credential(
          email: user.email!,
          password: password,
        );

        await user.linkWithCredential(credential);
        print(" Account linked successfully! Now login works with both methods.");
      } else {
        print(" No user currently logged in.");
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'provider-already-linked') {
        print(" Provider already linked.");
      } else if (e.code == 'credential-already-in-use') {
        print(" Another account already uses this email.");
      } else {
        print(" Firebase Error: ${e.code}");
      }
    } catch (e) {
      print("Error linking account: $e");
    }
  }
}
