import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_checkbox_group.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'qtn1_model.dart';
export 'qtn1_model.dart';

class Qtn1Widget extends StatefulWidget {
  const Qtn1Widget({super.key});

  @override
  State<Qtn1Widget> createState() => _Qtn1WidgetState();
}

class _Qtn1WidgetState extends State<Qtn1Widget> {
  late Qtn1Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Qtn1Model());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 10.0, 0.0),
      child: Row(
        key: ValueKey(currentUserEmail),
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: 200.0,
            decoration: const BoxDecoration(),
            child: FlutterFlowCheckboxGroup(
              options: const [
                'Jaundice',
                'Hepatitis B/C',
                'HIV',
                'Malaria',
                'Heart Disease'
              ],
              onChanged: (val) =>
                  safeSetState(() => _model.checkboxGroupValues1 = val),
              controller: _model.checkboxGroupValueController1 ??=
                  FormFieldController<List<String>>(
                [],
              ),
              activeColor: FlutterFlowTheme.of(context).primary,
              checkColor: FlutterFlowTheme.of(context).info,
              checkboxBorderColor: FlutterFlowTheme.of(context).secondaryText,
              textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Inter',
                    letterSpacing: 0.0,
                  ),
              checkboxBorderRadius: BorderRadius.circular(4.0),
              initialized: _model.checkboxGroupValues1 != null,
            ),
          ),
          Container(
            width: 200.0,
            decoration: const BoxDecoration(),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 10.0, 0.0),
              child: FlutterFlowCheckboxGroup(
                options: const [
                  'STDs / Syphilis',
                  'Renal Disease / Renal Failure',
                  'Asthma',
                  'Diabetes',
                  ' I\'m healthy'
                ],
                onChanged: (val) =>
                    safeSetState(() => _model.checkboxGroupValues2 = val),
                controller: _model.checkboxGroupValueController2 ??=
                    FormFieldController<List<String>>(
                  [],
                ),
                activeColor: FlutterFlowTheme.of(context).primary,
                checkColor: FlutterFlowTheme.of(context).info,
                checkboxBorderColor: FlutterFlowTheme.of(context).secondaryText,
                textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'Inter',
                      letterSpacing: 0.0,
                    ),
                checkboxBorderRadius: BorderRadius.circular(4.0),
                initialized: _model.checkboxGroupValues2 != null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
