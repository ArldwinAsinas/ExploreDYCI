import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class InfoDepartmentCollectionRecord extends FirestoreRecord {
  InfoDepartmentCollectionRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Program_Name" field.
  String? _programName;
  String get programName => _programName ?? '';
  bool hasProgramName() => _programName != null;

  // "Department_Name" field.
  List<String>? _departmentName;
  List<String> get departmentName => _departmentName ?? const [];
  bool hasDepartmentName() => _departmentName != null;

  // "fbContact" field.
  String? _fbContact;
  String get fbContact => _fbContact ?? '';
  bool hasFbContact() => _fbContact != null;

  // "ContactNumber" field.
  String? _contactNumber;
  String get contactNumber => _contactNumber ?? '';
  bool hasContactNumber() => _contactNumber != null;

  // "ContactEmail" field.
  String? _contactEmail;
  String get contactEmail => _contactEmail ?? '';
  bool hasContactEmail() => _contactEmail != null;

  void _initializeFields() {
    _programName = snapshotData['Program_Name'] as String?;
    _departmentName = getDataList(snapshotData['Department_Name']);
    _fbContact = snapshotData['fbContact'] as String?;
    _contactNumber = snapshotData['ContactNumber'] as String?;
    _contactEmail = snapshotData['ContactEmail'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Info_DepartmentCollection');

  static Stream<InfoDepartmentCollectionRecord> getDocument(
          DocumentReference ref) =>
      ref
          .snapshots()
          .map((s) => InfoDepartmentCollectionRecord.fromSnapshot(s));

  static Future<InfoDepartmentCollectionRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => InfoDepartmentCollectionRecord.fromSnapshot(s));

  static InfoDepartmentCollectionRecord fromSnapshot(
          DocumentSnapshot snapshot) =>
      InfoDepartmentCollectionRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static InfoDepartmentCollectionRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      InfoDepartmentCollectionRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'InfoDepartmentCollectionRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is InfoDepartmentCollectionRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createInfoDepartmentCollectionRecordData({
  String? programName,
  String? fbContact,
  String? contactNumber,
  String? contactEmail,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Program_Name': programName,
      'fbContact': fbContact,
      'ContactNumber': contactNumber,
      'ContactEmail': contactEmail,
    }.withoutNulls,
  );

  return firestoreData;
}

class InfoDepartmentCollectionRecordDocumentEquality
    implements Equality<InfoDepartmentCollectionRecord> {
  const InfoDepartmentCollectionRecordDocumentEquality();

  @override
  bool equals(
      InfoDepartmentCollectionRecord? e1, InfoDepartmentCollectionRecord? e2) {
    const listEquality = ListEquality();
    return e1?.programName == e2?.programName &&
        listEquality.equals(e1?.departmentName, e2?.departmentName) &&
        e1?.fbContact == e2?.fbContact &&
        e1?.contactNumber == e2?.contactNumber &&
        e1?.contactEmail == e2?.contactEmail;
  }

  @override
  int hash(InfoDepartmentCollectionRecord? e) => const ListEquality().hash([
        e?.programName,
        e?.departmentName,
        e?.fbContact,
        e?.contactNumber,
        e?.contactEmail
      ]);

  @override
  bool isValidKey(Object? o) => o is InfoDepartmentCollectionRecord;
}
