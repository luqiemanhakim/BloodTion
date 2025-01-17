import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MedHistoryRecord extends FirestoreRecord {
  MedHistoryRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "Question1" field.
  List<String>? _question1;
  List<String> get question1 => _question1 ?? const [];
  bool hasQuestion1() => _question1 != null;

  // "Question2" field.
  String? _question2;
  String get question2 => _question2 ?? '';
  bool hasQuestion2() => _question2 != null;

  // "Question3" field.
  String? _question3;
  String get question3 => _question3 ?? '';
  bool hasQuestion3() => _question3 != null;

  // "Question4" field.
  bool? _question4;
  bool get question4 => _question4 ?? false;
  bool hasQuestion4() => _question4 != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _uid = snapshotData['uid'] as String?;
    _question1 = getDataList(snapshotData['Question1']);
    _question2 = snapshotData['Question2'] as String?;
    _question3 = snapshotData['Question3'] as String?;
    _question4 = snapshotData['Question4'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('medHistory');

  static Stream<MedHistoryRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MedHistoryRecord.fromSnapshot(s));

  static Future<MedHistoryRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MedHistoryRecord.fromSnapshot(s));

  static MedHistoryRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MedHistoryRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MedHistoryRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MedHistoryRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MedHistoryRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MedHistoryRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMedHistoryRecordData({
  String? email,
  String? uid,
  String? question2,
  String? question3,
  bool? question4,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'uid': uid,
      'Question2': question2,
      'Question3': question3,
      'Question4': question4,
    }.withoutNulls,
  );

  return firestoreData;
}

class MedHistoryRecordDocumentEquality implements Equality<MedHistoryRecord> {
  const MedHistoryRecordDocumentEquality();

  @override
  bool equals(MedHistoryRecord? e1, MedHistoryRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.uid == e2?.uid &&
        listEquality.equals(e1?.question1, e2?.question1) &&
        e1?.question2 == e2?.question2 &&
        e1?.question3 == e2?.question3 &&
        e1?.question4 == e2?.question4;
  }

  @override
  int hash(MedHistoryRecord? e) => const ListEquality().hash([
        e?.email,
        e?.uid,
        e?.question1,
        e?.question2,
        e?.question3,
        e?.question4
      ]);

  @override
  bool isValidKey(Object? o) => o is MedHistoryRecord;
}
