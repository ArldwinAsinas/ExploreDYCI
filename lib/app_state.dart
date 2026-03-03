import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _snackbarMSG = '';
  String get snackbarMSG => _snackbarMSG;
  set snackbarMSG(String value) {
    _snackbarMSG = value;
  }

  Color _snackbarColor = Colors.transparent;
  Color get snackbarColor => _snackbarColor;
  set snackbarColor(Color value) {
    _snackbarColor = value;
  }

  bool _snackbarToggle = false;
  bool get snackbarToggle => _snackbarToggle;
  set snackbarToggle(bool value) {
    _snackbarToggle = value;
  }

  Color _snackbarColorTXT = Colors.transparent;
  Color get snackbarColorTXT => _snackbarColorTXT;
  set snackbarColorTXT(Color value) {
    _snackbarColorTXT = value;
  }

  int _snackbarDelay = 0;
  int get snackbarDelay => _snackbarDelay;
  set snackbarDelay(int value) {
    _snackbarDelay = value;
  }

  bool _signupUsernameState = false;
  bool get signupUsernameState => _signupUsernameState;
  set signupUsernameState(bool value) {
    _signupUsernameState = value;
  }

  bool _signupEmailState = false;
  bool get signupEmailState => _signupEmailState;
  set signupEmailState(bool value) {
    _signupEmailState = value;
  }

  bool _signupPasswordState = false;
  bool get signupPasswordState => _signupPasswordState;
  set signupPasswordState(bool value) {
    _signupPasswordState = value;
  }

  bool _signupConfirmPasswordState = false;
  bool get signupConfirmPasswordState => _signupConfirmPasswordState;
  set signupConfirmPasswordState(bool value) {
    _signupConfirmPasswordState = value;
  }

  String _confirmationMSG = 'confirmation message';
  String get confirmationMSG => _confirmationMSG;
  set confirmationMSG(String value) {
    _confirmationMSG = value;
  }

  String _confirmationTitle = 'confirmation title';
  String get confirmationTitle => _confirmationTitle;
  set confirmationTitle(String value) {
    _confirmationTitle = value;
  }

  String _confirmationAccept = 'Confirm';
  String get confirmationAccept => _confirmationAccept;
  set confirmationAccept(String value) {
    _confirmationAccept = value;
  }

  String _confirmationDeny = 'Cancel';
  String get confirmationDeny => _confirmationDeny;
  set confirmationDeny(String value) {
    _confirmationDeny = value;
  }

  Color _confirmationColor = Colors.transparent;
  Color get confirmationColor => _confirmationColor;
  set confirmationColor(Color value) {
    _confirmationColor = value;
  }

  Color _confirmationTXTColor = Colors.transparent;
  Color get confirmationTXTColor => _confirmationTXTColor;
  set confirmationTXTColor(Color value) {
    _confirmationTXTColor = value;
  }

  Color _confirmationColor2 = Colors.transparent;
  Color get confirmationColor2 => _confirmationColor2;
  set confirmationColor2(Color value) {
    _confirmationColor2 = value;
  }

  bool _confirmationToggle = false;
  bool get confirmationToggle => _confirmationToggle;
  set confirmationToggle(bool value) {
    _confirmationToggle = value;
  }

  String _confirmationAction = '';
  String get confirmationAction => _confirmationAction;
  set confirmationAction(String value) {
    _confirmationAction = value;
  }

  bool _sidenavToggle = false;
  bool get sidenavToggle => _sidenavToggle;
  set sidenavToggle(bool value) {
    _sidenavToggle = value;
  }
}

Color? _colorFromIntValue(int? val) {
  if (val == null) {
    return null;
  }
  return Color(val);
}
