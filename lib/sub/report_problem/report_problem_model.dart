import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'report_problem_widget.dart' show ReportProblemWidget;
import 'package:flutter/material.dart';

class ReportProblemModel extends FlutterFlowModel<ReportProblemWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Column widget.
  ScrollController? columnController;
  // State field(s) for dropboxProblemType widget.
  String? dropboxProblemTypeValue;
  FormFieldController<String>? dropboxProblemTypeValueController;
  // State field(s) for txtProblemDescription widget.
  FocusNode? txtProblemDescriptionFocusNode;
  TextEditingController? txtProblemDescriptionTextController;
  String? Function(BuildContext, String?)?
      txtProblemDescriptionTextControllerValidator;
  // State field(s) for txtEmail widget.
  FocusNode? txtEmailFocusNode;
  TextEditingController? txtEmailTextController;
  String? Function(BuildContext, String?)? txtEmailTextControllerValidator;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
  }

  @override
  void dispose() {
    columnController?.dispose();
    txtProblemDescriptionFocusNode?.dispose();
    txtProblemDescriptionTextController?.dispose();

    txtEmailFocusNode?.dispose();
    txtEmailTextController?.dispose();
  }
}
