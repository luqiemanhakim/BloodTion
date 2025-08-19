import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'address_page6_widget.dart' show AddressPage6Widget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class AddressPage6Model extends FlutterFlowModel<AddressPage6Widget> {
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

  // State field(s) for postcodeAddress widget.
  FocusNode? postcodeAddressFocusNode;
  TextEditingController? postcodeAddressTextController;
  late MaskTextInputFormatter postcodeAddressMask;
  String? Function(BuildContext, String?)?
      postcodeAddressTextControllerValidator;
  String? _postcodeAddressTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Postcode is required';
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
    postcodeAddressTextControllerValidator =
        _postcodeAddressTextControllerValidator;
    cityAddressTextControllerValidator = _cityAddressTextControllerValidator;
  }

  @override
  void dispose() {
    addressFocusNode?.dispose();
    addressTextController?.dispose();

    postcodeAddressFocusNode?.dispose();
    postcodeAddressTextController?.dispose();

    cityAddressFocusNode?.dispose();
    cityAddressTextController?.dispose();
  }
}
