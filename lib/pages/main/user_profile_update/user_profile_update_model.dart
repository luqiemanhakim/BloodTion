import '/flutter_flow/flutter_flow_util.dart';
import 'user_profile_update_widget.dart' show UserProfileUpdateWidget;
import 'package:flutter/material.dart';

class UserProfileUpdateModel extends FlutterFlowModel<UserProfileUpdateWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for email widget.
  FocusNode? emailFocusNode1;
  TextEditingController? emailTextController1;
  String? Function(BuildContext, String?)? emailTextController1Validator;
  // State field(s) for email widget.
  FocusNode? emailFocusNode2;
  TextEditingController? emailTextController2;
  String? Function(BuildContext, String?)? emailTextController2Validator;
  // State field(s) for email widget.
  FocusNode? emailFocusNode3;
  TextEditingController? emailTextController3;
  String? Function(BuildContext, String?)? emailTextController3Validator;
  // State field(s) for email widget.
  FocusNode? emailFocusNode4;
  TextEditingController? emailTextController4;
  String? Function(BuildContext, String?)? emailTextController4Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    emailFocusNode1?.dispose();
    emailTextController1?.dispose();

    emailFocusNode2?.dispose();
    emailTextController2?.dispose();

    emailFocusNode3?.dispose();
    emailTextController3?.dispose();

    emailFocusNode4?.dispose();
    emailTextController4?.dispose();
  }
}
