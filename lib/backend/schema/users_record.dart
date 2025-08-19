import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "gender" field.
  String? _gender;
  String get gender => _gender ?? '';
  bool hasGender() => _gender != null;

  // "bloodGroup" field.
  String? _bloodGroup;
  String get bloodGroup => _bloodGroup ?? '';
  bool hasBloodGroup() => _bloodGroup != null;

  // "fullAddress" field.
  String? _fullAddress;
  String get fullAddress => _fullAddress ?? '';
  bool hasFullAddress() => _fullAddress != null;

  // "nickName" field.
  String? _nickName;
  String get nickName => _nickName ?? '';
  bool hasNickName() => _nickName != null;

  // "fcmToken" field.
  String? _fcmToken;
  String get fcmToken => _fcmToken ?? '';
  bool hasFcmToken() => _fcmToken != null;

  // "idNum" field.
  String? _idNum;
  String get idNum => _idNum ?? '';
  bool hasIdNum() => _idNum != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "userState" field.
  String? _userState;
  String get userState => _userState ?? '';
  bool hasUserState() => _userState != null;

  // "userPostcode" field.
  String? _userPostcode;
  String get userPostcode => _userPostcode ?? '';
  bool hasUserPostcode() => _userPostcode != null;

  // "userCity" field.
  String? _userCity;
  String get userCity => _userCity ?? '';
  bool hasUserCity() => _userCity != null;

  // "location" field.
  LatLng? _location;
  LatLng? get location => _location;
  bool hasLocation() => _location != null;

  // "address" field.
  String? _address;
  String get address => _address ?? '';
  bool hasAddress() => _address != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _gender = snapshotData['gender'] as String?;
    _bloodGroup = snapshotData['bloodGroup'] as String?;
    _fullAddress = snapshotData['fullAddress'] as String?;
    _nickName = snapshotData['nickName'] as String?;
    _fcmToken = snapshotData['fcmToken'] as String?;
    _idNum = snapshotData['idNum'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _userState = snapshotData['userState'] as String?;
    _userPostcode = snapshotData['userPostcode'] as String?;
    _userCity = snapshotData['userCity'] as String?;
    _location = snapshotData['location'] as LatLng?;
    _address = snapshotData['address'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? gender,
  String? bloodGroup,
  String? fullAddress,
  String? nickName,
  String? fcmToken,
  String? idNum,
  String? photoUrl,
  String? userState,
  String? userPostcode,
  String? userCity,
  LatLng? location,
  String? address,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'gender': gender,
      'bloodGroup': bloodGroup,
      'fullAddress': fullAddress,
      'nickName': nickName,
      'fcmToken': fcmToken,
      'idNum': idNum,
      'photo_url': photoUrl,
      'userState': userState,
      'userPostcode': userPostcode,
      'userCity': userCity,
      'location': location,
      'address': address,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.gender == e2?.gender &&
        e1?.bloodGroup == e2?.bloodGroup &&
        e1?.fullAddress == e2?.fullAddress &&
        e1?.nickName == e2?.nickName &&
        e1?.fcmToken == e2?.fcmToken &&
        e1?.idNum == e2?.idNum &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.userState == e2?.userState &&
        e1?.userPostcode == e2?.userPostcode &&
        e1?.userCity == e2?.userCity &&
        e1?.location == e2?.location &&
        e1?.address == e2?.address;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.gender,
        e?.bloodGroup,
        e?.fullAddress,
        e?.nickName,
        e?.fcmToken,
        e?.idNum,
        e?.photoUrl,
        e?.userState,
        e?.userPostcode,
        e?.userCity,
        e?.location,
        e?.address
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
