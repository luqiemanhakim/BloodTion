import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DonationLogRecord extends FirestoreRecord {
  DonationLogRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "state" field.
  String? _state;
  String get state => _state ?? '';
  bool hasState() => _state != null;

  // "donationCenter" field.
  String? _donationCenter;
  String get donationCenter => _donationCenter ?? '';
  bool hasDonationCenter() => _donationCenter != null;

  // "bloodGroup" field.
  String? _bloodGroup;
  String get bloodGroup => _bloodGroup ?? '';
  bool hasBloodGroup() => _bloodGroup != null;

  // "donorId" field.
  String? _donorId;
  String get donorId => _donorId ?? '';
  bool hasDonorId() => _donorId != null;

  // "amount" field.
  String? _amount;
  String get amount => _amount ?? '';
  bool hasAmount() => _amount != null;

  // "donationDate" field.
  DateTime? _donationDate;
  DateTime? get donationDate => _donationDate;
  bool hasDonationDate() => _donationDate != null;

  void _initializeFields() {
    _state = snapshotData['state'] as String?;
    _donationCenter = snapshotData['donationCenter'] as String?;
    _bloodGroup = snapshotData['bloodGroup'] as String?;
    _donorId = snapshotData['donorId'] as String?;
    _amount = snapshotData['amount'] as String?;
    _donationDate = snapshotData['donationDate'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('donationLog');

  static Stream<DonationLogRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DonationLogRecord.fromSnapshot(s));

  static Future<DonationLogRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DonationLogRecord.fromSnapshot(s));

  static DonationLogRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DonationLogRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DonationLogRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DonationLogRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DonationLogRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DonationLogRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDonationLogRecordData({
  String? state,
  String? donationCenter,
  String? bloodGroup,
  String? donorId,
  String? amount,
  DateTime? donationDate,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'state': state,
      'donationCenter': donationCenter,
      'bloodGroup': bloodGroup,
      'donorId': donorId,
      'amount': amount,
      'donationDate': donationDate,
    }.withoutNulls,
  );

  return firestoreData;
}

class DonationLogRecordDocumentEquality implements Equality<DonationLogRecord> {
  const DonationLogRecordDocumentEquality();

  @override
  bool equals(DonationLogRecord? e1, DonationLogRecord? e2) {
    return e1?.state == e2?.state &&
        e1?.donationCenter == e2?.donationCenter &&
        e1?.bloodGroup == e2?.bloodGroup &&
        e1?.donorId == e2?.donorId &&
        e1?.amount == e2?.amount &&
        e1?.donationDate == e2?.donationDate;
  }

  @override
  int hash(DonationLogRecord? e) => const ListEquality().hash([
        e?.state,
        e?.donationCenter,
        e?.bloodGroup,
        e?.donorId,
        e?.amount,
        e?.donationDate
      ]);

  @override
  bool isValidKey(Object? o) => o is DonationLogRecord;
}
