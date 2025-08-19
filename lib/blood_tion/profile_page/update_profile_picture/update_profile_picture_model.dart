import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'update_profile_picture_widget.dart' show UpdateProfilePictureWidget;
import 'package:flutter/material.dart';

class UpdateProfilePictureModel
    extends FlutterFlowModel<UpdateProfilePictureWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_updatePhotoUrl = false;
  FFUploadedFile uploadedLocalFile_updatePhotoUrl =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_updatePhotoUrl = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
