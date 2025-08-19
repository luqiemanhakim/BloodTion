import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DonationCentersRecord extends FirestoreRecord {
  DonationCentersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "location" field.
  LatLng? _location;
  LatLng? get location => _location;
  bool hasLocation() => _location != null;

  // "address" field.
  String? _address;
  String get address => _address ?? '';
  bool hasAddress() => _address != null;

  // "latitude" field.
  double? _latitude;
  double get latitude => _latitude ?? 0.0;
  bool hasLatitude() => _latitude != null;

  // "longitude" field.
  double? _longitude;
  double get longitude => _longitude ?? 0.0;
  bool hasLongitude() => _longitude != null;

  // "contact" field.
  String? _contact;
  String get contact => _contact ?? '';
  bool hasContact() => _contact != null;

  // "state" field.
  String? _state;
  String get state => _state ?? '';
  bool hasState() => _state != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _location = snapshotData['location'] as LatLng?;
    _address = snapshotData['address'] as String?;
    _latitude = castToType<double>(snapshotData['latitude']);
    _longitude = castToType<double>(snapshotData['longitude']);
    _contact = snapshotData['contact'] as String?;
    _state = snapshotData['state'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('donationCenters');

  static Stream<DonationCentersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DonationCentersRecord.fromSnapshot(s));

  static Future<DonationCentersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DonationCentersRecord.fromSnapshot(s));

  static DonationCentersRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DonationCentersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DonationCentersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DonationCentersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DonationCentersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DonationCentersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDonationCentersRecordData({
  String? name,
  LatLng? location,
  String? address,
  double? latitude,
  double? longitude,
  String? contact,
  String? state,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'location': location,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'contact': contact,
      'state': state,
    }.withoutNulls,
  );

  return firestoreData;
}

class DonationCentersRecordDocumentEquality
    implements Equality<DonationCentersRecord> {
  const DonationCentersRecordDocumentEquality();

  @override
  bool equals(DonationCentersRecord? e1, DonationCentersRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.location == e2?.location &&
        e1?.address == e2?.address &&
        e1?.latitude == e2?.latitude &&
        e1?.longitude == e2?.longitude &&
        e1?.contact == e2?.contact &&
        e1?.state == e2?.state;
  }

  @override
  int hash(DonationCentersRecord? e) => const ListEquality().hash([
        e?.name,
        e?.location,
        e?.address,
        e?.latitude,
        e?.longitude,
        e?.contact,
        e?.state
      ]);

  @override
  bool isValidKey(Object? o) => o is DonationCentersRecord;
}
