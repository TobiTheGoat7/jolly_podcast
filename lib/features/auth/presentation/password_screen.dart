import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';
import '../../auth/providers/providers.dart';

class PasswordScreen extends ConsumerStatefulWidget {
  final String phone;

  const PasswordScreen({super.key, required this.phone});

  @override
  ConsumerState<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends ConsumerState<PasswordScreen> {
  final pass = TextEditingController();
  late VideoPlayerController _videoController;
  @override
  void initState() {
    super.initState();

    // Initialize background video
    _videoController = VideoPlayerController.asset("assets/mp4s/male.mp4")
      ..initialize().then((_) {
        setState(() {});
        _videoController.setLooping(true);
        _videoController.setVolume(0); // silent
        _videoController.play();
      });
  }

  @override
  void dispose() {
    _videoController.dispose();
    pass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loginProvider);

    ref.listen(loginProvider, (prev, next) {
      next.whenOrNull(
        data: (_) => Navigator.pushReplacementNamed(context, "/podcasts"),
        error:
            (err, _) => ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(err.toString()))),
      );
    });
    final size = MediaQuery.of(context).size;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          _videoController.value.isInitialized
              ? SizedBox.expand(
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: _videoController.value.size.width,
                    height: _videoController.value.size.height,
                    child: VideoPlayer(_videoController),
                  ),
                ),
              )
              : const SizedBox.shrink(),
          Container(color: Colors.black.withOpacity(0.4)),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: size.height * 0.54935),
                  SizedBox(
                    height: size.height * 0.0826,
                    width: size.width * 0.4,
                    child: Image.asset("assets/images/jolly_logo.png"),
                  ),
                  SizedBox(height: size.height * 0.02145),
                  Text(
                    "Enter your password for ${widget.phone}",
                    style: GoogleFonts.nunito(
                      color: Colors.white,
                      fontSize: size.height * 0.02575,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  SizedBox(height: size.height * 0.0193),

                  TextFormField(
                    controller: pass,
                    obscureText: true,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.0511,
                      ),
                      hintText: "Password",
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(40),
                        borderSide: const BorderSide(
                          color: Color(0xFFA3CB43),
                          width: 2,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(40),
                        borderSide: const BorderSide(
                          color: Color(0xFFA3CB43),
                          width: 2,
                        ),
                      ),
                      hintStyle: GoogleFonts.nunito(
                        fontSize: size.width * 0.0372,
                        color: Color(0XFF5A5A5A),
                        fontWeight: FontWeight.w400,
                      ),
                      fillColor: Colors.white,
                      filled: true,

                      prefixIconConstraints: const BoxConstraints(
                        minWidth: 0,
                        minHeight: 0,
                      ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.02145),

                  SizedBox(
                    width: double.infinity,
                    height: size.height * 0.0709,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0A5C4F),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                      ),
                      onPressed:
                          state.isLoading
                              ? null 
                              : () {
                                ref
                                    .read(loginProvider.notifier)
                                    .login(widget.phone, pass.text.trim());
                              },
                      child:
                          state.isLoading
                              ? SizedBox(
                                width:
                                    size.height * 0.03, 
                                height: size.height * 0.03,
                                child: const CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2.5,
                                ),
                              )
                              : Text(
                                "Login",
                                style: GoogleFonts.nunito(
                                  fontSize: size.width * 0.0465,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
