import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'fifth_page_model.dart';
export 'fifth_page_model.dart';

class FifthPageWidget extends StatefulWidget {
  const FifthPageWidget({super.key});

  @override
  State<FifthPageWidget> createState() => _FifthPageWidgetState();
}

class _FifthPageWidgetState extends State<FifthPageWidget> {
  late FifthPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FifthPageModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SizedBox(
          width: MediaQuery.sizeOf(context).width * 1.0,
          height: MediaQuery.sizeOf(context).height * 1.0,
          child: Stack(
            children: [
              Container(
                width: MediaQuery.sizeOf(context).width * 1.0,
                height: MediaQuery.sizeOf(context).height * 1.0,
                decoration: const BoxDecoration(
                  color: Color(0xFFF7F7F7),
                ),
                child: Padding(
                  padding:
                      const EdgeInsetsDirectional.fromSTEB(32.0, 24.0, 32.0, 24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Align(
                        alignment: const AlignmentDirectional(0.0, 0.0),
                        child: Text(
                          'Complete Profile',
                          style: FlutterFlowTheme.of(context)
                              .displaySmall
                              .override(
                                fontFamily: 'Poppins',
                                color: const Color(0xFF212121),
                                fontSize: 30.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                            0.0, 0.0, 0.0, 100.0),
                        child: Text(
                          'What is your blood group?',
                          style:
                              FlutterFlowTheme.of(context).bodyLarge.override(
                                    fontFamily: 'Roboto',
                                    color: const Color(0xFF757575),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                      ),
                      AuthUserStreamWidget(
                        builder: (context) => Container(
                          key: ValueKey(valueOrDefault(
                              currentUserDocument?.bloodGroup, '')),
                          child: Form(
                            key: _model.formKey,
                            autovalidateMode: AutovalidateMode.always,
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 15.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          FFButtonWidget(
                                            onPressed: () async {
                                              await currentUserReference!
                                                  .update(createUsersRecordData(
                                                bloodGroup: 'O+',
                                              ));
                                            },
                                            text: 'O+',
                                            options: FFButtonOptions(
                                              width: 50.0,
                                              height: 50.0,
                                              padding: const EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: const EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: const Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'Lato',
                                                        color: Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: const BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: const Color(0xFFE53935),
                                            ),
                                          ),
                                          FFButtonWidget(
                                            onPressed: () async {
                                              await currentUserReference!
                                                  .update(createUsersRecordData(
                                                gender: 'O-',
                                              ));
                                            },
                                            text: 'O-',
                                            options: FFButtonOptions(
                                              width: 50.0,
                                              height: 50.0,
                                              padding: const EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: const EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: const Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'Lato',
                                                        color: Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: const BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: const Color(0xFFE53935),
                                            ),
                                          ),
                                          FFButtonWidget(
                                            onPressed: () async {
                                              await currentUserReference!
                                                  .update(createUsersRecordData(
                                                bloodGroup: 'A+',
                                              ));
                                            },
                                            text: 'A+',
                                            options: FFButtonOptions(
                                              width: 50.0,
                                              height: 50.0,
                                              padding: const EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: const EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: const Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'Lato',
                                                        color: Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: const BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: const Color(0xFFE53935),
                                            ),
                                          ),
                                          FFButtonWidget(
                                            onPressed: () async {
                                              await currentUserReference!
                                                  .update(createUsersRecordData(
                                                bloodGroup: 'A-',
                                              ));
                                            },
                                            text: 'A-',
                                            options: FFButtonOptions(
                                              width: 50.0,
                                              height: 50.0,
                                              padding: const EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: const EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: const Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'Lato',
                                                        color: Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: const BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: const Color(0xFFE53935),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 30.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          FFButtonWidget(
                                            onPressed: () async {
                                              await currentUserReference!
                                                  .update(createUsersRecordData(
                                                bloodGroup: 'AB+',
                                              ));
                                            },
                                            text: 'AB+',
                                            options: FFButtonOptions(
                                              width: 50.0,
                                              height: 50.0,
                                              padding: const EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: const EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: const Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'Lato',
                                                        color: Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: const BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: const Color(0xFFE53935),
                                            ),
                                          ),
                                          FFButtonWidget(
                                            onPressed: () async {
                                              await currentUserReference!
                                                  .update(createUsersRecordData(
                                                bloodGroup: 'AB-',
                                              ));
                                            },
                                            text: 'AB-',
                                            options: FFButtonOptions(
                                              width: 50.0,
                                              height: 50.0,
                                              padding: const EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: const EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: const Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'Lato',
                                                        color: Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: const BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: const Color(0xFFE53935),
                                            ),
                                          ),
                                          FFButtonWidget(
                                            onPressed: () async {
                                              await currentUserReference!
                                                  .update(createUsersRecordData(
                                                bloodGroup: 'B+',
                                              ));
                                            },
                                            text: 'B+',
                                            options: FFButtonOptions(
                                              width: 50.0,
                                              height: 50.0,
                                              padding: const EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: const EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: const Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'Lato',
                                                        color: Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: const BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: const Color(0xFFE53935),
                                            ),
                                          ),
                                          FFButtonWidget(
                                            onPressed: () async {
                                              await currentUserReference!
                                                  .update(createUsersRecordData(
                                                bloodGroup: 'B-',
                                              ));
                                            },
                                            text: 'B-',
                                            options: FFButtonOptions(
                                              width: 50.0,
                                              height: 50.0,
                                              padding: const EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: const EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: const Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        fontFamily: 'Lato',
                                                        color: Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: const BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: const Color(0xFFE53935),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 80.0),
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      if (_model.formKey.currentState == null ||
                                          !_model.formKey.currentState!
                                              .validate()) {
                                        return;
                                      }

                                      await currentUserReference!
                                          .update(createUsersRecordData(
                                        bloodGroup: valueOrDefault(
                                            currentUserDocument?.bloodGroup,
                                            ''),
                                      ));

                                      context.pushNamed('nickname');
                                    },
                                    text: 'Continue',
                                    options: FFButtonOptions(
                                      width: 300.0,
                                      height: 40.0,
                                      padding: const EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 0.0),
                                      iconPadding:
                                          const EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: const Color(0xFFD32F2F),
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            fontFamily: 'Poppins',
                                            color: Colors.white,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.bold,
                                          ),
                                      elevation: 0.0,
                                      borderSide: const BorderSide(
                                        color: Color(0xFFE57373),
                                      ),
                                      borderRadius: BorderRadius.circular(20.0),
                                      hoverColor: const Color(0xFFB71C1C),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Align(
                            alignment: const AlignmentDirectional(0.0, 1.0),
                            child: Text(
                              'Already have an account?',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'Roboto',
                                    color: Colors.black,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                          ),
                          Align(
                            alignment: const AlignmentDirectional(0.0, 1.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(
                                  'LoginPage',
                                  extra: <String, dynamic>{
                                    kTransitionInfoKey: const TransitionInfo(
                                      hasTransition: true,
                                      transitionType: PageTransitionType.fade,
                                      duration: Duration(milliseconds: 0),
                                    ),
                                  },
                                );
                              },
                              child: Text(
                                'Sign In',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'Roboto',
                                      color: const Color(0xFF4B39EF),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                          ),
                        ].divide(const SizedBox(width: 4.0)),
                      ),
                    ].divide(const SizedBox(height: 24.0)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
