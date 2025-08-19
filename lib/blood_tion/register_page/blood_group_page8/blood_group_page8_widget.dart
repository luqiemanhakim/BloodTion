import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'blood_group_page8_model.dart';
export 'blood_group_page8_model.dart';

class BloodGroupPage8Widget extends StatefulWidget {
  const BloodGroupPage8Widget({super.key});

  static String routeName = 'BloodGroupPage8';
  static String routePath = '/bloodGroupPage8';

  @override
  State<BloodGroupPage8Widget> createState() => _BloodGroupPage8WidgetState();
}

class _BloodGroupPage8WidgetState extends State<BloodGroupPage8Widget> {
  late BloodGroupPage8Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BloodGroupPage8Model());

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
        body: Container(
          width: MediaQuery.sizeOf(context).width * 1.0,
          height: MediaQuery.sizeOf(context).height * 1.0,
          child: Stack(
            children: [
              Container(
                width: MediaQuery.sizeOf(context).width * 1.0,
                height: MediaQuery.sizeOf(context).height * 1.0,
                decoration: BoxDecoration(
                  color: Color(0xFFF7F7F7),
                ),
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(32.0, 24.0, 32.0, 24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: Image.asset(
                          'assets/images/BloodTion_(1).png',
                          width: 200.0,
                          height: 200.0,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Text(
                        'What is your blood group?',
                        style: FlutterFlowTheme.of(context).bodyLarge.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .fontStyle,
                              ),
                              color: Color(0xFF757575),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .fontStyle,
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
                                      padding: EdgeInsetsDirectional.fromSTEB(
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
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: valueOrDefault(
                                                          currentUserDocument
                                                              ?.bloodGroup,
                                                          '') ==
                                                      'O+'
                                                  ? Color(0xFFD32F2F)
                                                  : Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        font: GoogleFonts.lato(
                                                          fontWeight:
                                                              FontWeight.w900,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontStyle,
                                                        ),
                                                        color: valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.bloodGroup,
                                                                    '') ==
                                                                'O+'
                                                            ? Colors.white
                                                            : Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: Color(0xFFE53935),
                                            ),
                                            showLoadingIndicator: false,
                                          ),
                                          FFButtonWidget(
                                            onPressed: () async {
                                              await currentUserReference!
                                                  .update(createUsersRecordData(
                                                bloodGroup: 'O-',
                                              ));
                                            },
                                            text: 'O-',
                                            options: FFButtonOptions(
                                              width: 50.0,
                                              height: 50.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: valueOrDefault(
                                                          currentUserDocument
                                                              ?.bloodGroup,
                                                          '') ==
                                                      'O-'
                                                  ? Color(0xFFD32F2F)
                                                  : Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        font: GoogleFonts.lato(
                                                          fontWeight:
                                                              FontWeight.w900,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontStyle,
                                                        ),
                                                        color: valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.bloodGroup,
                                                                    '') ==
                                                                'O-'
                                                            ? Colors.white
                                                            : Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: Color(0xFFE53935),
                                            ),
                                            showLoadingIndicator: false,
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
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: valueOrDefault(
                                                          currentUserDocument
                                                              ?.bloodGroup,
                                                          '') ==
                                                      'A+'
                                                  ? Color(0xFFD32F2F)
                                                  : Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        font: GoogleFonts.lato(
                                                          fontWeight:
                                                              FontWeight.w900,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontStyle,
                                                        ),
                                                        color: valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.bloodGroup,
                                                                    '') ==
                                                                'A+'
                                                            ? Colors.white
                                                            : Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: Color(0xFFE53935),
                                            ),
                                            showLoadingIndicator: false,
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
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: valueOrDefault(
                                                          currentUserDocument
                                                              ?.bloodGroup,
                                                          '') ==
                                                      'A-'
                                                  ? Color(0xFFD32F2F)
                                                  : Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        font: GoogleFonts.lato(
                                                          fontWeight:
                                                              FontWeight.w900,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontStyle,
                                                        ),
                                                        color: valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.bloodGroup,
                                                                    '') ==
                                                                'A-'
                                                            ? Colors.white
                                                            : Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: Color(0xFFE53935),
                                            ),
                                            showLoadingIndicator: false,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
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
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: valueOrDefault(
                                                          currentUserDocument
                                                              ?.bloodGroup,
                                                          '') ==
                                                      'AB+'
                                                  ? Color(0xFFD32F2F)
                                                  : Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        font: GoogleFonts.lato(
                                                          fontWeight:
                                                              FontWeight.w900,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontStyle,
                                                        ),
                                                        color: valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.bloodGroup,
                                                                    '') ==
                                                                'AB+'
                                                            ? Colors.white
                                                            : Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: Color(0xFFE53935),
                                            ),
                                            showLoadingIndicator: false,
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
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: valueOrDefault(
                                                          currentUserDocument
                                                              ?.bloodGroup,
                                                          '') ==
                                                      'AB-'
                                                  ? Color(0xFFD32F2F)
                                                  : Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        font: GoogleFonts.lato(
                                                          fontWeight:
                                                              FontWeight.w900,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontStyle,
                                                        ),
                                                        color: valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.bloodGroup,
                                                                    '') ==
                                                                'AB-'
                                                            ? Colors.white
                                                            : Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: Color(0xFFE53935),
                                            ),
                                            showLoadingIndicator: false,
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
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: valueOrDefault(
                                                          currentUserDocument
                                                              ?.bloodGroup,
                                                          '') ==
                                                      'B+'
                                                  ? Color(0xFFD32F2F)
                                                  : Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        font: GoogleFonts.lato(
                                                          fontWeight:
                                                              FontWeight.w900,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontStyle,
                                                        ),
                                                        color: valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.bloodGroup,
                                                                    '') ==
                                                                'B+'
                                                            ? Colors.white
                                                            : Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: Color(0xFFE53935),
                                            ),
                                            showLoadingIndicator: false,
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
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: valueOrDefault(
                                                          currentUserDocument
                                                              ?.bloodGroup,
                                                          '') ==
                                                      'B-'
                                                  ? Color(0xFFD32F2F)
                                                  : Color(0xFFFCE4EC),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        font: GoogleFonts.lato(
                                                          fontWeight:
                                                              FontWeight.w900,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontStyle,
                                                        ),
                                                        color: valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.bloodGroup,
                                                                    '') ==
                                                                'B-'
                                                            ? Colors.white
                                                            : Colors.black,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                      ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color: Color(0xFFC9C9C9),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              hoverColor: Color(0xFFE53935),
                                            ),
                                            showLoadingIndicator: false,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                FFButtonWidget(
                                  onPressed: () async {
                                    if (_model.formKey.currentState == null ||
                                        !_model.formKey.currentState!
                                            .validate()) {
                                      return;
                                    }

                                    await currentUserReference!
                                        .update(createUsersRecordData(
                                      bloodGroup: valueOrDefault(
                                          currentUserDocument?.bloodGroup, ''),
                                    ));

                                    context.pushNamed(
                                        NicknamePage9Widget.routeName);
                                  },
                                  text: 'Continue',
                                  options: FFButtonOptions(
                                    width: 300.0,
                                    height: 40.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: Color(0xFFD32F2F),
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                          color: Colors.white,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    elevation: 0.0,
                                    borderSide: BorderSide(
                                      color: Color(0xFFE57373),
                                    ),
                                    borderRadius: BorderRadius.circular(20.0),
                                    hoverColor: Color(0xFFB71C1C),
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
                            alignment: AlignmentDirectional(0.0, 1.0),
                            child: Text(
                              'Already have an account?',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.roboto(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Colors.black,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                          Align(
                            alignment: AlignmentDirectional(0.0, 1.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(
                                  LoginPageWidget.routeName,
                                  extra: <String, dynamic>{
                                    kTransitionInfoKey: TransitionInfo(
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
                                      font: GoogleFonts.roboto(
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF4B39EF),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 4.0)),
                      ),
                    ].divide(SizedBox(height: 24.0)),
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
