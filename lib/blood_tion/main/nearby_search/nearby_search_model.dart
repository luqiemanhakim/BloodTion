import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'nearby_search_widget.dart' show NearbySearchWidget;
import 'package:flutter/material.dart';

class NearbySearchModel extends FlutterFlowModel<NearbySearchWidget> {
  ///  Local state fields for this page.

  double? userLat = 0.0;

  double? userLng = 0.0;

  String? location;

  ///  State fields for stateful widgets in this page.

  // State field(s) for PlacePicker widget.
  FFPlace placePickerValue = FFPlace();
  // Stores action output result for [Backend Call - API (NearbyBloodCenters)] action in IconButton widget.
  ApiCallResponse? nearbyPlacesResults;
  // State field(s) for GoogleMap widget.
  LatLng? googleMapsCenter;
  final googleMapsController = Completer<GoogleMapController>();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
