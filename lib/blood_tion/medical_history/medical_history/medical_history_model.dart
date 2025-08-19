import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'medical_history_widget.dart' show MedicalHistoryWidget;
import 'package:flutter/material.dart';

class MedicalHistoryModel extends FlutterFlowModel<MedicalHistoryWidget> {
  ///  Local state fields for this page.

  List<DocumentReference> medHistory = [];
  void addToMedHistory(DocumentReference item) => medHistory.add(item);
  void removeFromMedHistory(DocumentReference item) => medHistory.remove(item);
  void removeAtIndexFromMedHistory(int index) => medHistory.removeAt(index);
  void insertAtIndexInMedHistory(int index, DocumentReference item) =>
      medHistory.insert(index, item);
  void updateMedHistoryAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      medHistory[index] = updateFn(medHistory[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for CheckboxGroup widget.
  FormFieldController<List<String>>? checkboxGroupValueController;
  List<String>? get checkboxGroupValues => checkboxGroupValueController?.value;
  set checkboxGroupValues(List<String>? v) =>
      checkboxGroupValueController?.value = v;

  // State field(s) for RadioButton widget.
  FormFieldController<String>? radioButtonValueController1;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for RadioButton widget.
  FormFieldController<String>? radioButtonValueController2;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for RadioButtonQ4 widget.
  FormFieldController<String>? radioButtonQ4ValueController;
  // State field(s) for RadioButtonQ5 widget.
  FormFieldController<String>? radioButtonQ5ValueController;
  // State field(s) for RadioButtonQ6 widget.
  FormFieldController<String>? radioButtonQ6ValueController;
  // State field(s) for RadioButtonQ7 widget.
  FormFieldController<String>? radioButtonQ7ValueController;
  // State field(s) for RadioButtonQ8 widget.
  FormFieldController<String>? radioButtonQ8ValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();
  }

  /// Additional helper methods.
  String? get radioButtonValue1 => radioButtonValueController1?.value;
  String? get radioButtonValue2 => radioButtonValueController2?.value;
  String? get radioButtonQ4Value => radioButtonQ4ValueController?.value;
  String? get radioButtonQ5Value => radioButtonQ5ValueController?.value;
  String? get radioButtonQ6Value => radioButtonQ6ValueController?.value;
  String? get radioButtonQ7Value => radioButtonQ7ValueController?.value;
  String? get radioButtonQ8Value => radioButtonQ8ValueController?.value;
}
