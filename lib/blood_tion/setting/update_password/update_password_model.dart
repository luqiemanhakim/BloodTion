import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'update_password_widget.dart' show UpdatePasswordWidget;
import 'package:flutter/material.dart';

class UpdatePasswordModel extends FlutterFlowModel<UpdatePasswordWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for newPass widget.
  FocusNode? newPassFocusNode;
  TextEditingController? newPassTextController;
  late bool newPassVisibility;
  String? Function(BuildContext, String?)? newPassTextControllerValidator;
  String? _newPassTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Password is required';
    }

    if (val.length < 8) {
      return 'Requires at least 8 characters.';
    }

    return null;
  }

  // State field(s) for newConfirmPass widget.
  FocusNode? newConfirmPassFocusNode;
  TextEditingController? newConfirmPassTextController;
  late bool newConfirmPassVisibility;
  String? Function(BuildContext, String?)?
      newConfirmPassTextControllerValidator;
  String? _newConfirmPassTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Confirm Password is required';
    }

    if (val.length < 8) {
      return 'Requires at least 8 characters.';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    newPassVisibility = false;
    newPassTextControllerValidator = _newPassTextControllerValidator;
    newConfirmPassVisibility = false;
    newConfirmPassTextControllerValidator =
        _newConfirmPassTextControllerValidator;
  }

  @override
  void dispose() {
    newPassFocusNode?.dispose();
    newPassTextController?.dispose();

    newConfirmPassFocusNode?.dispose();
    newConfirmPassTextController?.dispose();
  }
}
