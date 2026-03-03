import '/comp/confirmation/confirmation_widget.dart';
import '/comp/sidenav/sidenav_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'information_center_widget.dart' show InformationCenterWidget;
import 'package:flutter/material.dart';

class InformationCenterModel extends FlutterFlowModel<InformationCenterWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // State field(s) for Row widget.
  ScrollController? rowController1;
  // State field(s) for Row widget.
  ScrollController? rowController2;
  // State field(s) for Row widget.
  ScrollController? rowController3;
  // State field(s) for Row widget.
  ScrollController? rowController4;
  // Model for sidenav component.
  late SidenavModel sidenavModel;
  // Model for confirmation component.
  late ConfirmationModel confirmationModel;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    rowController1 = ScrollController();
    rowController2 = ScrollController();
    rowController3 = ScrollController();
    rowController4 = ScrollController();
    sidenavModel = createModel(context, () => SidenavModel());
    confirmationModel = createModel(context, () => ConfirmationModel());
  }

  @override
  void dispose() {
    columnController?.dispose();
    rowController1?.dispose();
    rowController2?.dispose();
    rowController3?.dispose();
    rowController4?.dispose();
    sidenavModel.dispose();
    confirmationModel.dispose();
  }
}
