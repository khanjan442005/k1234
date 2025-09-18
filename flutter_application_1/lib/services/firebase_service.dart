import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
// import '../firebase_options.dart'; // Uncomment when you have Firebase config

class FirebaseService {
  // Initialize Firebase
  static Future<void> initialize() async {
    // For web, you would use:
    // await Firebase.initializeApp(options: firebaseOptions);
    // For mobile, Firebase config is usually in google-services.json or GoogleService-Info.plist
    // For now, we'll initialize without options for web
    await Firebase.initializeApp();
  }

  // Google Sign In
  static Future<UserCredential> signInWithGoogle() async {
    // Trigger the authentication flow
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

    // Obtain the auth details from the request
    final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;

    // Create a new credential
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth?.accessToken,
      idToken: googleAuth?.idToken,
    );

    // Once signed in, return the UserCredential
    return await FirebaseAuth.instance.signInWithCredential(credential);
  }

  // Sign out
  static Future<void> signOut() async {
    await GoogleSignIn().signOut();
    await FirebaseAuth.instance.signOut();
  }

  // Get current user
  static User? getCurrentUser() {
    return FirebaseAuth.instance.currentUser;
  }
}