// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class PlusCodeStruct extends FFFirebaseStruct {
  PlusCodeStruct({
    String? compoundCode,
    String? globalCode,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _compoundCode = compoundCode,
        _globalCode = globalCode,
        super(firestoreUtilData);

  // "compound_code" field.
  String? _compoundCode;
  String get compoundCode => _compoundCode ?? '';
  set compoundCode(String? val) => _compoundCode = val;

  bool hasCompoundCode() => _compoundCode != null;

  // "global_code" field.
  String? _globalCode;
  String get globalCode => _globalCode ?? '';
  set globalCode(String? val) => _globalCode = val;

  bool hasGlobalCode() => _globalCode != null;

  static PlusCodeStruct fromMap(Map<String, dynamic> data) => PlusCodeStruct(
        compoundCode: data['compound_code'] as String?,
        globalCode: data['global_code'] as String?,
      );

  static PlusCodeStruct? maybeFromMap(dynamic data) =>
      data is Map ? PlusCodeStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'compound_code': _compoundCode,
        'global_code': _globalCode,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'compound_code': serializeParam(
          _compoundCode,
          ParamType.String,
        ),
        'global_code': serializeParam(
          _globalCode,
          ParamType.String,
        ),
      }.withoutNulls;

  static PlusCodeStruct fromSerializableMap(Map<String, dynamic> data) =>
      PlusCodeStruct(
        compoundCode: deserializeParam(
          data['compound_code'],
          ParamType.String,
          false,
        ),
        globalCode: deserializeParam(
          data['global_code'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PlusCodeStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PlusCodeStruct &&
        compoundCode == other.compoundCode &&
        globalCode == other.globalCode;
  }

  @override
  int get hashCode => const ListEquality().hash([compoundCode, globalCode]);
}

PlusCodeStruct createPlusCodeStruct({
  String? compoundCode,
  String? globalCode,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PlusCodeStruct(
      compoundCode: compoundCode,
      globalCode: globalCode,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PlusCodeStruct? updatePlusCodeStruct(
  PlusCodeStruct? plusCode, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    plusCode
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPlusCodeStructData(
  Map<String, dynamic> firestoreData,
  PlusCodeStruct? plusCode,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (plusCode == null) {
    return;
  }
  if (plusCode.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && plusCode.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final plusCodeData = getPlusCodeFirestoreData(plusCode, forFieldValue);
  final nestedData = plusCodeData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = plusCode.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPlusCodeFirestoreData(
  PlusCodeStruct? plusCode, [
  bool forFieldValue = false,
]) {
  if (plusCode == null) {
    return {};
  }
  final firestoreData = mapToFirestore(plusCode.toMap());

  // Add any Firestore field values
  plusCode.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPlusCodeListFirestoreData(
  List<PlusCodeStruct>? plusCodes,
) =>
    plusCodes?.map((e) => getPlusCodeFirestoreData(e, true)).toList() ?? [];
