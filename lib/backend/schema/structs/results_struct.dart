// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ResultsStruct extends FFFirebaseStruct {
  ResultsStruct({
    String? businessStatus,
    String? formattedAddress,
    GeometryStruct? geometry,
    String? icon,
    String? iconBackgroundColor,
    String? iconMaskBaseUri,
    String? name,
    OpeningHoursStruct? openingHours,
    List<PhotosStruct>? photos,
    String? placeId,
    PlusCodeStruct? plusCode,
    double? rating,
    List<String>? types,
    int? userRatingsTotal,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _businessStatus = businessStatus,
        _formattedAddress = formattedAddress,
        _geometry = geometry,
        _icon = icon,
        _iconBackgroundColor = iconBackgroundColor,
        _iconMaskBaseUri = iconMaskBaseUri,
        _name = name,
        _openingHours = openingHours,
        _photos = photos,
        _placeId = placeId,
        _plusCode = plusCode,
        _rating = rating,
        _types = types,
        _userRatingsTotal = userRatingsTotal,
        super(firestoreUtilData);

  // "business_status" field.
  String? _businessStatus;
  String get businessStatus => _businessStatus ?? '';
  set businessStatus(String? val) => _businessStatus = val;

  bool hasBusinessStatus() => _businessStatus != null;

  // "formatted_address" field.
  String? _formattedAddress;
  String get formattedAddress => _formattedAddress ?? '';
  set formattedAddress(String? val) => _formattedAddress = val;

  bool hasFormattedAddress() => _formattedAddress != null;

  // "geometry" field.
  GeometryStruct? _geometry;
  GeometryStruct get geometry => _geometry ?? GeometryStruct();
  set geometry(GeometryStruct? val) => _geometry = val;

  void updateGeometry(Function(GeometryStruct) updateFn) {
    updateFn(_geometry ??= GeometryStruct());
  }

  bool hasGeometry() => _geometry != null;

  // "icon" field.
  String? _icon;
  String get icon => _icon ?? '';
  set icon(String? val) => _icon = val;

  bool hasIcon() => _icon != null;

  // "icon_background_color" field.
  String? _iconBackgroundColor;
  String get iconBackgroundColor => _iconBackgroundColor ?? '';
  set iconBackgroundColor(String? val) => _iconBackgroundColor = val;

  bool hasIconBackgroundColor() => _iconBackgroundColor != null;

  // "icon_mask_base_uri" field.
  String? _iconMaskBaseUri;
  String get iconMaskBaseUri => _iconMaskBaseUri ?? '';
  set iconMaskBaseUri(String? val) => _iconMaskBaseUri = val;

  bool hasIconMaskBaseUri() => _iconMaskBaseUri != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "opening_hours" field.
  OpeningHoursStruct? _openingHours;
  OpeningHoursStruct get openingHours => _openingHours ?? OpeningHoursStruct();
  set openingHours(OpeningHoursStruct? val) => _openingHours = val;

  void updateOpeningHours(Function(OpeningHoursStruct) updateFn) {
    updateFn(_openingHours ??= OpeningHoursStruct());
  }

  bool hasOpeningHours() => _openingHours != null;

  // "photos" field.
  List<PhotosStruct>? _photos;
  List<PhotosStruct> get photos => _photos ?? const [];
  set photos(List<PhotosStruct>? val) => _photos = val;

  void updatePhotos(Function(List<PhotosStruct>) updateFn) {
    updateFn(_photos ??= []);
  }

  bool hasPhotos() => _photos != null;

  // "place_id" field.
  String? _placeId;
  String get placeId => _placeId ?? '';
  set placeId(String? val) => _placeId = val;

  bool hasPlaceId() => _placeId != null;

  // "plus_code" field.
  PlusCodeStruct? _plusCode;
  PlusCodeStruct get plusCode => _plusCode ?? PlusCodeStruct();
  set plusCode(PlusCodeStruct? val) => _plusCode = val;

  void updatePlusCode(Function(PlusCodeStruct) updateFn) {
    updateFn(_plusCode ??= PlusCodeStruct());
  }

  bool hasPlusCode() => _plusCode != null;

  // "rating" field.
  double? _rating;
  double get rating => _rating ?? 0.0;
  set rating(double? val) => _rating = val;

  void incrementRating(double amount) => rating = rating + amount;

  bool hasRating() => _rating != null;

  // "types" field.
  List<String>? _types;
  List<String> get types => _types ?? const [];
  set types(List<String>? val) => _types = val;

  void updateTypes(Function(List<String>) updateFn) {
    updateFn(_types ??= []);
  }

  bool hasTypes() => _types != null;

  // "user_ratings_total" field.
  int? _userRatingsTotal;
  int get userRatingsTotal => _userRatingsTotal ?? 0;
  set userRatingsTotal(int? val) => _userRatingsTotal = val;

  void incrementUserRatingsTotal(int amount) =>
      userRatingsTotal = userRatingsTotal + amount;

  bool hasUserRatingsTotal() => _userRatingsTotal != null;

  static ResultsStruct fromMap(Map<String, dynamic> data) => ResultsStruct(
        businessStatus: data['business_status'] as String?,
        formattedAddress: data['formatted_address'] as String?,
        geometry: data['geometry'] is GeometryStruct
            ? data['geometry']
            : GeometryStruct.maybeFromMap(data['geometry']),
        icon: data['icon'] as String?,
        iconBackgroundColor: data['icon_background_color'] as String?,
        iconMaskBaseUri: data['icon_mask_base_uri'] as String?,
        name: data['name'] as String?,
        openingHours: data['opening_hours'] is OpeningHoursStruct
            ? data['opening_hours']
            : OpeningHoursStruct.maybeFromMap(data['opening_hours']),
        photos: getStructList(
          data['photos'],
          PhotosStruct.fromMap,
        ),
        placeId: data['place_id'] as String?,
        plusCode: data['plus_code'] is PlusCodeStruct
            ? data['plus_code']
            : PlusCodeStruct.maybeFromMap(data['plus_code']),
        rating: castToType<double>(data['rating']),
        types: getDataList(data['types']),
        userRatingsTotal: castToType<int>(data['user_ratings_total']),
      );

  static ResultsStruct? maybeFromMap(dynamic data) =>
      data is Map ? ResultsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'business_status': _businessStatus,
        'formatted_address': _formattedAddress,
        'geometry': _geometry?.toMap(),
        'icon': _icon,
        'icon_background_color': _iconBackgroundColor,
        'icon_mask_base_uri': _iconMaskBaseUri,
        'name': _name,
        'opening_hours': _openingHours?.toMap(),
        'photos': _photos?.map((e) => e.toMap()).toList(),
        'place_id': _placeId,
        'plus_code': _plusCode?.toMap(),
        'rating': _rating,
        'types': _types,
        'user_ratings_total': _userRatingsTotal,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'business_status': serializeParam(
          _businessStatus,
          ParamType.String,
        ),
        'formatted_address': serializeParam(
          _formattedAddress,
          ParamType.String,
        ),
        'geometry': serializeParam(
          _geometry,
          ParamType.DataStruct,
        ),
        'icon': serializeParam(
          _icon,
          ParamType.String,
        ),
        'icon_background_color': serializeParam(
          _iconBackgroundColor,
          ParamType.String,
        ),
        'icon_mask_base_uri': serializeParam(
          _iconMaskBaseUri,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'opening_hours': serializeParam(
          _openingHours,
          ParamType.DataStruct,
        ),
        'photos': serializeParam(
          _photos,
          ParamType.DataStruct,
          isList: true,
        ),
        'place_id': serializeParam(
          _placeId,
          ParamType.String,
        ),
        'plus_code': serializeParam(
          _plusCode,
          ParamType.DataStruct,
        ),
        'rating': serializeParam(
          _rating,
          ParamType.double,
        ),
        'types': serializeParam(
          _types,
          ParamType.String,
          isList: true,
        ),
        'user_ratings_total': serializeParam(
          _userRatingsTotal,
          ParamType.int,
        ),
      }.withoutNulls;

  static ResultsStruct fromSerializableMap(Map<String, dynamic> data) =>
      ResultsStruct(
        businessStatus: deserializeParam(
          data['business_status'],
          ParamType.String,
          false,
        ),
        formattedAddress: deserializeParam(
          data['formatted_address'],
          ParamType.String,
          false,
        ),
        geometry: deserializeStructParam(
          data['geometry'],
          ParamType.DataStruct,
          false,
          structBuilder: GeometryStruct.fromSerializableMap,
        ),
        icon: deserializeParam(
          data['icon'],
          ParamType.String,
          false,
        ),
        iconBackgroundColor: deserializeParam(
          data['icon_background_color'],
          ParamType.String,
          false,
        ),
        iconMaskBaseUri: deserializeParam(
          data['icon_mask_base_uri'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        openingHours: deserializeStructParam(
          data['opening_hours'],
          ParamType.DataStruct,
          false,
          structBuilder: OpeningHoursStruct.fromSerializableMap,
        ),
        photos: deserializeStructParam<PhotosStruct>(
          data['photos'],
          ParamType.DataStruct,
          true,
          structBuilder: PhotosStruct.fromSerializableMap,
        ),
        placeId: deserializeParam(
          data['place_id'],
          ParamType.String,
          false,
        ),
        plusCode: deserializeStructParam(
          data['plus_code'],
          ParamType.DataStruct,
          false,
          structBuilder: PlusCodeStruct.fromSerializableMap,
        ),
        rating: deserializeParam(
          data['rating'],
          ParamType.double,
          false,
        ),
        types: deserializeParam<String>(
          data['types'],
          ParamType.String,
          true,
        ),
        userRatingsTotal: deserializeParam(
          data['user_ratings_total'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'ResultsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is ResultsStruct &&
        businessStatus == other.businessStatus &&
        formattedAddress == other.formattedAddress &&
        geometry == other.geometry &&
        icon == other.icon &&
        iconBackgroundColor == other.iconBackgroundColor &&
        iconMaskBaseUri == other.iconMaskBaseUri &&
        name == other.name &&
        openingHours == other.openingHours &&
        listEquality.equals(photos, other.photos) &&
        placeId == other.placeId &&
        plusCode == other.plusCode &&
        rating == other.rating &&
        listEquality.equals(types, other.types) &&
        userRatingsTotal == other.userRatingsTotal;
  }

  @override
  int get hashCode => const ListEquality().hash([
        businessStatus,
        formattedAddress,
        geometry,
        icon,
        iconBackgroundColor,
        iconMaskBaseUri,
        name,
        openingHours,
        photos,
        placeId,
        plusCode,
        rating,
        types,
        userRatingsTotal
      ]);
}

ResultsStruct createResultsStruct({
  String? businessStatus,
  String? formattedAddress,
  GeometryStruct? geometry,
  String? icon,
  String? iconBackgroundColor,
  String? iconMaskBaseUri,
  String? name,
  OpeningHoursStruct? openingHours,
  String? placeId,
  PlusCodeStruct? plusCode,
  double? rating,
  int? userRatingsTotal,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ResultsStruct(
      businessStatus: businessStatus,
      formattedAddress: formattedAddress,
      geometry: geometry ?? (clearUnsetFields ? GeometryStruct() : null),
      icon: icon,
      iconBackgroundColor: iconBackgroundColor,
      iconMaskBaseUri: iconMaskBaseUri,
      name: name,
      openingHours:
          openingHours ?? (clearUnsetFields ? OpeningHoursStruct() : null),
      placeId: placeId,
      plusCode: plusCode ?? (clearUnsetFields ? PlusCodeStruct() : null),
      rating: rating,
      userRatingsTotal: userRatingsTotal,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ResultsStruct? updateResultsStruct(
  ResultsStruct? results, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    results
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addResultsStructData(
  Map<String, dynamic> firestoreData,
  ResultsStruct? results,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (results == null) {
    return;
  }
  if (results.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && results.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final resultsData = getResultsFirestoreData(results, forFieldValue);
  final nestedData = resultsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = results.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getResultsFirestoreData(
  ResultsStruct? results, [
  bool forFieldValue = false,
]) {
  if (results == null) {
    return {};
  }
  final firestoreData = mapToFirestore(results.toMap());

  // Handle nested data for "geometry" field.
  addGeometryStructData(
    firestoreData,
    results.hasGeometry() ? results.geometry : null,
    'geometry',
    forFieldValue,
  );

  // Handle nested data for "opening_hours" field.
  addOpeningHoursStructData(
    firestoreData,
    results.hasOpeningHours() ? results.openingHours : null,
    'opening_hours',
    forFieldValue,
  );

  // Handle nested data for "plus_code" field.
  addPlusCodeStructData(
    firestoreData,
    results.hasPlusCode() ? results.plusCode : null,
    'plus_code',
    forFieldValue,
  );

  // Add any Firestore field values
  results.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getResultsListFirestoreData(
  List<ResultsStruct>? resultss,
) =>
    resultss?.map((e) => getResultsFirestoreData(e, true)).toList() ?? [];
