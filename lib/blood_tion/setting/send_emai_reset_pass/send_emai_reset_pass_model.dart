import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'send_emai_reset_pass_widget.dart' show SendEmaiResetPassWidget;
import 'package:flutter/material.dart';

class SendEmaiResetPassModel extends FlutterFlowModel<SendEmaiResetPassWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for emailReset widget.
  FocusNode? emailResetFocusNode;
  TextEditingController? emailResetTextController;
  String? Function(BuildContext, String?)? emailResetTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    emailResetFocusNode?.dispose();
    emailResetTextController?.dispose();
  }
}
