import 'package:firebase_auth/firebase_auth.dart';
import 'package:roommateapp/models/app_user.dart';
import 'package:roommateapp/services/user_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<String?> register({
  required String emailAddress,
  required String password,
  required String name,
  required String phone,
}) async {
  try {
    // register a new user account
    final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: emailAddress,
      password: password,
    );
    final user = cred.user;
    // create a user record
    if (user != null) {
      AppUser newUser = AppUser(id: user.uid, phone: phone, name: name);
      await createUser(newUser);
    }
    return null;
  } on FirebaseAuthException catch (e) {
    return switch (e.code) {
      'email-already-in-use' => 'هذا البريد الإلكتروني مسجل مسبقًا',
      'invalid-email' => 'البريد الإلكتروني غير صحيح',
      'weak-password' => 'كلمة المرور ضعيفة',
      'network-request-failed' => 'تحقق من اتصالك بالإنترنت',
      _ => 'تعذر إنشاء الحساب',
    };
  } catch (_) {
    return 'حدث خطأ، حاول مرة أخرى';
  }
}

Future<String?> logIn(String emailAddress, String password) async {
  try {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: emailAddress,
      password: password,
    );
    return null;
  } on FirebaseAuthException catch (e) {
    return switch (e.code) {
      'invalid-credential' ||
      'user-not-found' ||
      'wrong-password' => 'البريد الإلكتروني أو كلمة المرور غير صحيحة',
      'invalid-email' => 'البريد الإلكتروني غير صحيح',
      'too-many-requests' => 'محاولات كثيرة، حاول لاحقًا',
      'network-request-failed' => 'تحقق من اتصالك بالإنترنت',
      _ => 'تعذر تسجيل الدخول',
    };
  } catch (_) {
    return 'حدث خطأ، حاول مرة أخرى';
  }
}

Future<String?> logOut() async {
  try {
    final prefs = SharedPreferencesAsync();
    await prefs.remove('lastSearch');
    await FirebaseAuth.instance.signOut();
    return null;
  } catch (_) {
    return 'تعذر تسجيل الخروج';
  }
}
