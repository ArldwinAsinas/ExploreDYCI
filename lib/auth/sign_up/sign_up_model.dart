import '/comp/snackbar/snackbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'sign_up_widget.dart' show SignUpWidget;
import 'package:flutter/material.dart';

class SignUpModel extends FlutterFlowModel<SignUpWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for fldUsername widget.
  FocusNode? fldUsernameFocusNode;
  TextEditingController? fldUsernameTextController;
  String? Function(BuildContext, String?)? fldUsernameTextControllerValidator;
  String? _fldUsernameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Username is required';
    }

    if (!RegExp(kTextValidatorUsernameRegex).hasMatch(val)) {
      return 'Must start with a letter and can only contain letters, digits and - or _.';
    }
    return null;
  }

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

  // State field(s) for fldConfirmPassword widget.
  FocusNode? fldConfirmPasswordFocusNode;
  TextEditingController? fldConfirmPasswordTextController;
  late bool fldConfirmPasswordVisibility;
  String? Function(BuildContext, String?)?
      fldConfirmPasswordTextControllerValidator;
  String? _fldConfirmPasswordTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Confirm Password is required';
    }

    return null;
  }

  // Model for snackbar component.
  late SnackbarModel snackbarModel;

  @override
  void initState(BuildContext context) {
    fldUsernameTextControllerValidator = _fldUsernameTextControllerValidator;
    fldEmailTextControllerValidator = _fldEmailTextControllerValidator;
    fldPasswordVisibility = false;
    fldPasswordTextControllerValidator = _fldPasswordTextControllerValidator;
    fldConfirmPasswordVisibility = false;
    fldConfirmPasswordTextControllerValidator =
        _fldConfirmPasswordTextControllerValidator;
    snackbarModel = createModel(context, () => SnackbarModel());
  }

  @override
  void dispose() {
    fldUsernameFocusNode?.dispose();
    fldUsernameTextController?.dispose();

    fldEmailFocusNode?.dispose();
    fldEmailTextController?.dispose();

    fldPasswordFocusNode?.dispose();
    fldPasswordTextController?.dispose();

    fldConfirmPasswordFocusNode?.dispose();
    fldConfirmPasswordTextController?.dispose();

    snackbarModel.dispose();
  }
}
