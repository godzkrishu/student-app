import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  Future<void> signUpUser({
    required String name,
    required String email,
    required String password,
    required String role,
    String? studentClass,
    String? studentSection,
  }) async
  {
    try {
      // Create account in Firebase Authentication
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      String uid = userCredential.user!.uid;

      // Create document in Firestore under "users"
      await _firestore.collection("users").doc(uid).set({
        "name": name,
        "email": email,
        "role": role, // "student" | "teacher" | "admin"
        "class": studentClass ?? "",
        "section": studentSection ?? "",
        "createdAt": DateTime.now(),
      });

      print("✅ User created with role: $role");
    } catch (e,st) {
      print("❌ Error creating user: $e and $st");
      print("❌ Error creating user: $e");
      throw e;
    }
  }

  // ------------------ Sign In ------------------
  Future<Map<String, dynamic>?> signInUser({
    required String email,
    required String password,
  }) 
  async {
    try {
      // Authenticate user
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Fetch user data from Firestore
      DocumentSnapshot userDoc = await _firestore
          .collection("users")
          .doc(userCredential.user!.uid)
          .get();

      if (userDoc.exists) {
        return userDoc.data() as Map<String, dynamic>;
      } else {
        throw Exception("User data not found in Firestore");
      }
    } on FirebaseAuthException catch (e) {
      print(e.code);
      throw e.code;
    }
    catch (e) {
      print("❌ Error signing in: $e");
      throw Exception("Sign-in failed: $e");
    }
  }
  Future<void> signInWithGoogle() async {
    try{
      final GoogleSignInAccount? googleUser = await _googleSignIn.;



    }catch(e){
      print(e.toString());
    }
  }
  Future<void> signOutUser() async {
    await _auth.signOut();
  }

  User? getCurrentUser() {
    return _auth.currentUser;
  }

}

// String? role = await getUserRole(FirebaseAuth.instance.currentUser!.uid);
//
// if (role == "student") {
// // go to student dashboard
// } else if (role == "teacher") {
// // go to teacher dashboard
// } else if (role == "admin") {
// // go to admin dashboard
// }
