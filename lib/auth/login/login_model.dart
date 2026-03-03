import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_widget.dart' show LoginWidget;
import 'package:flutter/material.dart';

class LoginModel extends FlutterFlowModel<LoginWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for fldEmail widget.
  FocusNode? fldEmailFocusNode;
  TextEditingController? fldEmailTextController;
  String? Function(BuildContext, String?)? fldEmailTextControllerValidator;
  String? _fldEmailTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Email is required';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Has to be a valid email address.';
    }
    return null;
  }

  // State field(s) for fldPassword widget.
  FocusNode? fldPasswordFocusNode;
  TextEditingController? fldPasswordTextController;
  late bool fldPasswordVisibility;
  String? Function(BuildContext, String?)? fldPasswordTextControllerValidator;
  String? _fldPasswordTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Password is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    fldEmailTextControllerValidator = _fldEmailTextControllerValidator;
    fldPasswordVisibility = false;
    fldPasswordTextControllerValidator = _fldPasswordTextControllerValidator;
  }

  @override
  void dispose() {
    fldEmailFocusNode?.dispose();
    fldEmailTextController?.dispose();

    fldPasswordFocusNode?.dispose();
    fldPasswordTextController?.dispose();
  }
}
