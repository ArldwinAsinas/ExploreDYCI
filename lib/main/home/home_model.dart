import '/comp/confirmation/confirmation_widget.dart';
import '/comp/sidenav/sidenav_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_widget.dart' show HomeWidget;
import 'package:flutter/material.dart';

class HomeModel extends FlutterFlowModel<HomeWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for sidenav component.
  late SidenavModel sidenavModel;
  // Model for confirmation component.
  late ConfirmationModel confirmationModel;

  @override
  void initState(BuildContext context) {
    sidenavModel = createModel(context, () => SidenavModel());
    confirmationModel = createModel(context, () => ConfirmationModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    sidenavModel.dispose();
    confirmationModel.dispose();
  }
}
