import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'nickname_page9_widget.dart' show NicknamePage9Widget;
import 'package:flutter/material.dart';

class NicknamePage9Model extends FlutterFlowModel<NicknamePage9Widget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for nickName widget.
  FocusNode? nickNameFocusNode;
  TextEditingController? nickNameTextController;
  String? Function(BuildContext, String?)? nickNameTextControllerValidator;
  String? _nickNameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Nickname is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    nickNameTextControllerValidator = _nickNameTextControllerValidator;
  }

  @override
  void dispose() {
    nickNameFocusNode?.dispose();
    nickNameTextController?.dispose();
  }
}
