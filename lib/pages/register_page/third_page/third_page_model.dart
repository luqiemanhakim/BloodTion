import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'third_page_widget.dart' show ThirdPageWidget;
import 'package:flutter/material.dart';

class ThirdPageModel extends FlutterFlowModel<ThirdPageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for address widget.
  FocusNode? addressFocusNode;
  TextEditingController? addressTextController;
  String? Function(BuildContext, String?)? addressTextControllerValidator;
  String? _addressTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Address is required';
    }

    return null;
  }

  // State field(s) for cityAddress widget.
  FocusNode? cityAddressFocusNode;
  TextEditingController? cityAddressTextController;
  String? Function(BuildContext, String?)? cityAddressTextControllerValidator;
  String? _cityAddressTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'City is required';
    }

    return null;
  }

  // State field(s) for stateAddress widget.
  String? stateAddressValue;
  FormFieldController<String>? stateAddressValueController;

  @override
  void initState(BuildContext context) {
    addressTextControllerValidator = _addressTextControllerValidator;
    cityAddressTextControllerValidator = _cityAddressTextControllerValidator;
  }

  @override
  void dispose() {
    addressFocusNode?.dispose();
    addressTextController?.dispose();

    cityAddressFocusNode?.dispose();
    cityAddressTextController?.dispose();
  }
}
