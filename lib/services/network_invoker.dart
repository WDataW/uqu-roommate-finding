
// runs a service call that returns null on success or an error message
import 'package:roommateapp/services/alert_service.dart';

Future<bool> invoke(
  Future<String?> Function() request, {
  String? successMessage,
}) async {
  final error = await request();
  if (error != null) {
    showErrorAlert(error);
    return false;
  }
  if (successMessage != null) showSuccessAlert(successMessage);
  return true;
}
