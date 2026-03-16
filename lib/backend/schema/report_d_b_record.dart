import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReportDBRecord extends FirestoreRecord {
  ReportDBRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "User_Email" field.
  String? _userEmail;
  String get userEmail => _userEmail ?? '';
  bool hasUserEmail() => _userEmail != null;

  // "DateTime" field.
  DateTime? _dateTime;
  DateTime? get dateTime => _dateTime;
  bool hasDateTime() => _dateTime != null;

  // "Report_Status" field.
  bool? _reportStatus;
  bool get reportStatus => _reportStatus ?? false;
  bool hasReportStatus() => _reportStatus != null;

  // "Report_Type" field.
  String? _reportType;
  String get reportType => _reportType ?? '';
  bool hasReportType() => _reportType != null;

  // "Report_Description" field.
  String? _reportDescription;
  String get reportDescription => _reportDescription ?? '';
  bool hasReportDescription() => _reportDescription != null;

  void _initializeFields() {
    _userEmail = snapshotData['User_Email'] as String?;
    _dateTime = snapshotData['DateTime'] as DateTime?;
    _reportStatus = snapshotData['Report_Status'] as bool?;
    _reportType = snapshotData['Report_Type'] as String?;
    _reportDescription = snapshotData['Report_Description'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Report_DB');

  static Stream<ReportDBRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReportDBRecord.fromSnapshot(s));

  static Future<ReportDBRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReportDBRecord.fromSnapshot(s));

  static ReportDBRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReportDBRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReportDBRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReportDBRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReportDBRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReportDBRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createReportDBRecordData({
  String? userEmail,
  DateTime? dateTime,
  bool? reportStatus,
  String? reportType,
  String? reportDescription,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'User_Email': userEmail,
      'DateTime': dateTime,
      'Report_Status': reportStatus,
      'Report_Type': reportType,
      'Report_Description': reportDescription,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReportDBRecordDocumentEquality implements Equality<ReportDBRecord> {
  const ReportDBRecordDocumentEquality();

  @override
  bool equals(ReportDBRecord? e1, ReportDBRecord? e2) {
    return e1?.userEmail == e2?.userEmail &&
        e1?.dateTime == e2?.dateTime &&
        e1?.reportStatus == e2?.reportStatus &&
        e1?.reportType == e2?.reportType &&
        e1?.reportDescription == e2?.reportDescription;
  }

  @override
  int hash(ReportDBRecord? e) => const ListEquality().hash([
        e?.userEmail,
        e?.dateTime,
        e?.reportStatus,
        e?.reportType,
        e?.reportDescription
      ]);

  @override
  bool isValidKey(Object? o) => o is ReportDBRecord;
}
