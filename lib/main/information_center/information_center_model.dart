import '/comp/confirmation/confirmation_widget.dart';
import '/comp/sidenav/sidenav_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'information_center_widget.dart' show InformationCenterWidget;
import 'package:flutter/material.dart';

class InformationCenterModel extends FlutterFlowModel<InformationCenterWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Row widget.
  ScrollController? rowController;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // Model for sidenav component.
  late SidenavModel sidenavModel;
  // Model for confirmation component.
  late ConfirmationModel confirmationModel;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    rowController = ScrollController();
    columnController2 = ScrollController();
    sidenavModel = createModel(context, () => SidenavModel());
    confirmationModel = createModel(context, () => ConfirmationModel());
  }

  @override
  void dispose() {
    columnController1?.dispose();
    rowController?.dispose();
    columnController2?.dispose();
    sidenavModel.dispose();
    confirmationModel.dispose();
  }
}
