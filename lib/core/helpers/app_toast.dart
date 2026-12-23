import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/cupertino.dart';

void showSnackBar({
  required String msg,
  required AnimatedSnackBarType type,
  required BuildContext context,
}) {
  AnimatedSnackBar.material(
      msg,
      type: type,
      mobileSnackBarPosition: MobileSnackBarPosition.top
  ).show(context);
}