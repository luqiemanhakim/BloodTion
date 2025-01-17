import '/flutter_flow/flutter_flow_util.dart';
import 'nickname_widget.dart' show NicknameWidget;
import 'package:flutter/material.dart';

class NicknameModel extends FlutterFlowModel<NicknameWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for nickName widget.
  FocusNode? nickNameFocusNode;
  TextEditingController? nickNameTextController;
  String? Function(BuildContext, String?)? nickNameTextControllerValidator;
  String? _nickNameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Full Name is required';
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
