import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'testtt_widget.dart' show TestttWidget;
import 'package:flutter/material.dart';

class TestttModel extends FlutterFlowModel<TestttWidget> {
  ///  Local state fields for this page.

  double? userLat;

  double? userLng;

  LatLng? nearbyCentersList;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (searching)] action in TextField widget.
  ApiCallResponse? apiResultlnf;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
