import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'update_user_profile_page_widget.dart' show UpdateUserProfilePageWidget;
import 'package:flutter/material.dart';

class UpdateUserProfilePageModel
    extends FlutterFlowModel<UpdateUserProfilePageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // State field(s) for editFullName widget.
  FocusNode? editFullNameFocusNode;
  TextEditingController? editFullNameTextController;
  String? Function(BuildContext, String?)? editFullNameTextControllerValidator;
  // State field(s) for editEmail widget.
  FocusNode? editEmailFocusNode;
  TextEditingController? editEmailTextController;
  String? Function(BuildContext, String?)? editEmailTextControllerValidator;
  // State field(s) for editPhoneNum widget.
  FocusNode? editPhoneNumFocusNode;
  TextEditingController? editPhoneNumTextController;
  String? Function(BuildContext, String?)? editPhoneNumTextControllerValidator;
  // State field(s) for editNickName widget.
  FocusNode? editNickNameFocusNode;
  TextEditingController? editNickNameTextController;
  String? Function(BuildContext, String?)? editNickNameTextControllerValidator;
  // State field(s) for editGender widget.
  String? editGenderValue;
  FormFieldController<String>? editGenderValueController;
  // State field(s) for editBloodGp widget.
  String? editBloodGpValue;
  FormFieldController<String>? editBloodGpValueController;
  // State field(s) for editAddress widget.
  FocusNode? editAddressFocusNode;
  TextEditingController? editAddressTextController;
  String? Function(BuildContext, String?)? editAddressTextControllerValidator;
  // State field(s) for editPostcode widget.
  FocusNode? editPostcodeFocusNode;
  TextEditingController? editPostcodeTextController;
  String? Function(BuildContext, String?)? editPostcodeTextControllerValidator;
  // State field(s) for editCity widget.
  FocusNode? editCityFocusNode;
  TextEditingController? editCityTextController;
  String? Function(BuildContext, String?)? editCityTextControllerValidator;
  // State field(s) for editState widget.
  String? editStateValue;
  FormFieldController<String>? editStateValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    editFullNameFocusNode?.dispose();
    editFullNameTextController?.dispose();

    editEmailFocusNode?.dispose();
    editEmailTextController?.dispose();

    editPhoneNumFocusNode?.dispose();
    editPhoneNumTextController?.dispose();

    editNickNameFocusNode?.dispose();
    editNickNameTextController?.dispose();

    editAddressFocusNode?.dispose();
    editAddressTextController?.dispose();

    editPostcodeFocusNode?.dispose();
    editPostcodeTextController?.dispose();

    editCityFocusNode?.dispose();
    editCityTextController?.dispose();
  }
}
