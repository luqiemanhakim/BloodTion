// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class OpeningHoursStruct extends FFFirebaseStruct {
  OpeningHoursStruct({
    bool? openNow,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _openNow = openNow,
        super(firestoreUtilData);

  // "open_now" field.
  bool? _openNow;
  bool get openNow => _openNow ?? false;
  set openNow(bool? val) => _openNow = val;

  bool hasOpenNow() => _openNow != null;

  static OpeningHoursStruct fromMap(Map<String, dynamic> data) =>
      OpeningHoursStruct(
        openNow: data['open_now'] as bool?,
      );

  static OpeningHoursStruct? maybeFromMap(dynamic data) => data is Map
      ? OpeningHoursStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'open_now': _openNow,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'open_now': serializeParam(
          _openNow,
          ParamType.bool,
        ),
      }.withoutNulls;

  static OpeningHoursStruct fromSerializableMap(Map<String, dynamic> data) =>
      OpeningHoursStruct(
        openNow: deserializeParam(
          data['open_now'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'OpeningHoursStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is OpeningHoursStruct && openNow == other.openNow;
  }

  @override
  int get hashCode => const ListEquality().hash([openNow]);
}

OpeningHoursStruct createOpeningHoursStruct({
  bool? openNow,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    OpeningHoursStruct(
      openNow: openNow,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

OpeningHoursStruct? updateOpeningHoursStruct(
  OpeningHoursStruct? openingHours, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    openingHours
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addOpeningHoursStructData(
  Map<String, dynamic> firestoreData,
  OpeningHoursStruct? openingHours,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (openingHours == null) {
    return;
  }
  if (openingHours.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && openingHours.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final openingHoursData =
      getOpeningHoursFirestoreData(openingHours, forFieldValue);
  final nestedData =
      openingHoursData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = openingHours.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getOpeningHoursFirestoreData(
  OpeningHoursStruct? openingHours, [
  bool forFieldValue = false,
]) {
  if (openingHours == null) {
    return {};
  }
  final firestoreData = mapToFirestore(openingHours.toMap());

  // Add any Firestore field values
  openingHours.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getOpeningHoursListFirestoreData(
  List<OpeningHoursStruct>? openingHourss,
) =>
    openingHourss?.map((e) => getOpeningHoursFirestoreData(e, true)).toList() ??
    [];
