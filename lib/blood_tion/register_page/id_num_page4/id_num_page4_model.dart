import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'id_num_page4_widget.dart' show IdNumPage4Widget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class IdNumPage4Model extends FlutterFlowModel<IdNumPage4Widget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for id_number widget.
  FocusNode? idNumberFocusNode;
  TextEditingController? idNumberTextController;
  late MaskTextInputFormatter idNumberMask;
  String? Function(BuildContext, String?)? idNumberTextControllerValidator;
  String? _idNumberTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'NRIC Number is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    idNumberTextControllerValidator = _idNumberTextControllerValidator;
  }

  @override
  void dispose() {
    idNumberFocusNode?.dispose();
    idNumberTextController?.dispose();
  }
}
