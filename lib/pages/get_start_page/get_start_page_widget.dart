import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'get_start_page_model.dart';
export 'get_start_page_model.dart';

class GetStartPageWidget extends StatefulWidget {
  const GetStartPageWidget({super.key});

  @override
  State<GetStartPageWidget> createState() => _GetStartPageWidgetState();
}

class _GetStartPageWidgetState extends State<GetStartPageWidget> {
  late GetStartPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GetStartPageModel());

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
          width: 424.0,
          height: 852.0,
          decoration: const BoxDecoration(
            color: Color(0xFFE9E9E9),
          ),
          child: Stack(
            children: [
              Opacity(
                opacity: 0.8,
                child: Align(
                  alignment: const AlignmentDirectional(0.0, 1.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.asset(
                      'assets/images/A+.png',
                      width: 399.0,
                      height: 698.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Align(
                alignment: const AlignmentDirectional(-0.4, -0.64),
                child: Text(
                  'Everyone Could Be \na Hero\nwith BloodTion',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Montserrat',
                    color: const Color(0xFFD40000),
                    fontSize: 30.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w800,
                    shadows: [
                      const Shadow(
                        color: Color(0xFFADADAD),
                        offset: Offset(2.0, 2.0),
                        blurRadius: 2.0,
                      )
                    ],
                  ),
                ),
              ),
              Align(
                alignment: const AlignmentDirectional(-0.66, -0.39),
                child: Text(
                  'Saving Lives, Spreading Smiles',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'Poppins',
                        fontSize: 15.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              Align(
                alignment: const AlignmentDirectional(0.0, 0.88),
                child: FFButtonWidget(
                  onPressed: () async {
                    context.pushNamed(
                      'firstPage',
                      extra: <String, dynamic>{
                        kTransitionInfoKey: const TransitionInfo(
                          hasTransition: true,
                          transitionType: PageTransitionType.rightToLeft,
                          duration: Duration(milliseconds: 60),
                        ),
                      },
                    );
                  },
                  text: 'Let\'s Get Started ',
                  icon: const Icon(
                    Icons.arrow_forward_outlined,
                    color: Colors.black,
                    size: 20.0,
                  ),
                  options: FFButtonOptions(
                    width: 250.0,
                    height: 40.0,
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    iconAlignment: IconAlignment.end,
                    iconPadding:
                        const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Colors.white,
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                          fontFamily: 'Poppins',
                          color: const Color(0xFFBB2B29),
                          fontSize: 18.0,
                          letterSpacing: 0.0,
                        ),
                    elevation: 0.0,
                    borderRadius: BorderRadius.circular(18.0),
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
