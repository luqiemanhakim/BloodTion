import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BloodRequestRecord extends FirestoreRecord {
  BloodRequestRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "bloodType" field.
  String? _bloodType;
  String get bloodType => _bloodType ?? '';
  bool hasBloodType() => _bloodType != null;

  // "reqStatus" field.
  String? _reqStatus;
  String get reqStatus => _reqStatus ?? '';
  bool hasReqStatus() => _reqStatus != null;

  // "reqDateTime" field.
  DateTime? _reqDateTime;
  DateTime? get reqDateTime => _reqDateTime;
  bool hasReqDateTime() => _reqDateTime != null;

  // "amount" field.
  int? _amount;
  int get amount => _amount ?? 0;
  bool hasAmount() => _amount != null;

  // "state" field.
  String? _state;
  String get state => _state ?? '';
  bool hasState() => _state != null;

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  bool hasLocation() => _location != null;

  // "urgencyLevel" field.
  String? _urgencyLevel;
  String get urgencyLevel => _urgencyLevel ?? '';
  bool hasUrgencyLevel() => _urgencyLevel != null;

  void _initializeFields() {
    _bloodType = snapshotData['bloodType'] as String?;
    _reqStatus = snapshotData['reqStatus'] as String?;
    _reqDateTime = snapshotData['reqDateTime'] as DateTime?;
    _amount = castToType<int>(snapshotData['amount']);
    _state = snapshotData['state'] as String?;
    _location = snapshotData['location'] as String?;
    _urgencyLevel = snapshotData['urgencyLevel'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('bloodRequest');

  static Stream<BloodRequestRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BloodRequestRecord.fromSnapshot(s));

  static Future<BloodRequestRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => BloodRequestRecord.fromSnapshot(s));

  static BloodRequestRecord fromSnapshot(DocumentSnapshot snapshot) =>
      BloodRequestRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BloodRequestRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BloodRequestRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BloodRequestRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BloodRequestRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createBloodRequestRecordData({
  String? bloodType,
  String? reqStatus,
  DateTime? reqDateTime,
  int? amount,
  String? state,
  String? location,
  String? urgencyLevel,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'bloodType': bloodType,
      'reqStatus': reqStatus,
      'reqDateTime': reqDateTime,
      'amount': amount,
      'state': state,
      'location': location,
      'urgencyLevel': urgencyLevel,
    }.withoutNulls,
  );

  return firestoreData;
}

class BloodRequestRecordDocumentEquality
    implements Equality<BloodRequestRecord> {
  const BloodRequestRecordDocumentEquality();

  @override
  bool equals(BloodRequestRecord? e1, BloodRequestRecord? e2) {
    return e1?.bloodType == e2?.bloodType &&
        e1?.reqStatus == e2?.reqStatus &&
        e1?.reqDateTime == e2?.reqDateTime &&
        e1?.amount == e2?.amount &&
        e1?.state == e2?.state &&
        e1?.location == e2?.location &&
        e1?.urgencyLevel == e2?.urgencyLevel;
  }

  @override
  int hash(BloodRequestRecord? e) => const ListEquality().hash([
        e?.bloodType,
        e?.reqStatus,
        e?.reqDateTime,
        e?.amount,
        e?.state,
        e?.location,
        e?.urgencyLevel
      ]);

  @override
  bool isValidKey(Object? o) => o is BloodRequestRecord;
}
