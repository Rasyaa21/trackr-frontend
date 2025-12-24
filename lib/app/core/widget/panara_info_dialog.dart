import 'package:flutter/material.dart';
import 'package:panara_dialogs/panara_dialogs.dart';

void showInfoDialog(
  BuildContext context, {
  required String title,
  required String message,
  required VoidCallback onOk,
  PanaraDialogType type = PanaraDialogType.success,
}) {
  PanaraInfoDialog.show(
    context,
    title: title,
    message: message,
    buttonText: "OK",
    panaraDialogType: type,
    barrierDismissible: false,
    onTapDismiss: () {
      Navigator.pop(context);
      onOk();
    },
  );
}

void showErrorDialog(
  BuildContext context, {
  required String title,
  required String message,
  required VoidCallback onOk,
}) {
  PanaraInfoDialog.show(
    context,
    title: title,
    message: message,
    buttonText: "Coba Lagi",
    panaraDialogType: PanaraDialogType.error,
    barrierDismissible: false,
    onTapDismiss: () {
      Navigator.pop(context);
      onOk();
    },
  );
}
