// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DonationCentersStruct extends FFFirebaseStruct {
  DonationCentersStruct({
    List<String>? htmlAttributions,
    List<ResultsStruct>? results,
    String? status,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _htmlAttributions = htmlAttributions,
        _results = results,
        _status = status,
        super(firestoreUtilData);

  // "html_attributions" field.
  List<String>? _htmlAttributions;
  List<String> get htmlAttributions => _htmlAttributions ?? const [];
  set htmlAttributions(List<String>? val) => _htmlAttributions = val;

  void updateHtmlAttributions(Function(List<String>) updateFn) {
    updateFn(_htmlAttributions ??= []);
  }

  bool hasHtmlAttributions() => _htmlAttributions != null;

  // "results" field.
  List<ResultsStruct>? _results;
  List<ResultsStruct> get results => _results ?? const [];
  set results(List<ResultsStruct>? val) => _results = val;

  void updateResults(Function(List<ResultsStruct>) updateFn) {
    updateFn(_results ??= []);
  }

  bool hasResults() => _results != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  set status(String? val) => _status = val;

  bool hasStatus() => _status != null;

  static DonationCentersStruct fromMap(Map<String, dynamic> data) =>
      DonationCentersStruct(
        htmlAttributions: getDataList(data['html_attributions']),
        results: getStructList(
          data['results'],
          ResultsStruct.fromMap,
        ),
        status: data['status'] as String?,
      );

  static DonationCentersStruct? maybeFromMap(dynamic data) => data is Map
      ? DonationCentersStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'html_attributions': _htmlAttributions,
        'results': _results?.map((e) => e.toMap()).toList(),
        'status': _status,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'html_attributions': serializeParam(
          _htmlAttributions,
          ParamType.String,
          isList: true,
        ),
        'results': serializeParam(
          _results,
          ParamType.DataStruct,
          isList: true,
        ),
        'status': serializeParam(
          _status,
          ParamType.String,
        ),
      }.withoutNulls;

  static DonationCentersStruct fromSerializableMap(Map<String, dynamic> data) =>
      DonationCentersStruct(
        htmlAttributions: deserializeParam<String>(
          data['html_attributions'],
          ParamType.String,
          true,
        ),
        results: deserializeStructParam<ResultsStruct>(
          data['results'],
          ParamType.DataStruct,
          true,
          structBuilder: ResultsStruct.fromSerializableMap,
        ),
        status: deserializeParam(
          data['status'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DonationCentersStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is DonationCentersStruct &&
        listEquality.equals(htmlAttributions, other.htmlAttributions) &&
        listEquality.equals(results, other.results) &&
        status == other.status;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([htmlAttributions, results, status]);
}

DonationCentersStruct createDonationCentersStruct({
  String? status,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DonationCentersStruct(
      status: status,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DonationCentersStruct? updateDonationCentersStruct(
  DonationCentersStruct? donationCenters, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    donationCenters
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDonationCentersStructData(
  Map<String, dynamic> firestoreData,
  DonationCentersStruct? donationCenters,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (donationCenters == null) {
    return;
  }
  if (donationCenters.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && donationCenters.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final donationCentersData =
      getDonationCentersFirestoreData(donationCenters, forFieldValue);
  final nestedData =
      donationCentersData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = donationCenters.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDonationCentersFirestoreData(
  DonationCentersStruct? donationCenters, [
  bool forFieldValue = false,
]) {
  if (donationCenters == null) {
    return {};
  }
  final firestoreData = mapToFirestore(donationCenters.toMap());

  // Add any Firestore field values
  donationCenters.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDonationCentersListFirestoreData(
  List<DonationCentersStruct>? donationCenterss,
) =>
    donationCenterss
        ?.map((e) => getDonationCentersFirestoreData(e, true))
        .toList() ??
    [];
