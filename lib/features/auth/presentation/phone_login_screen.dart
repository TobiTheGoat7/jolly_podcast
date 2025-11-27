import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jolly_podcast_app/features/auth/presentation/password_screen.dart';


class PhoneLoginScreen extends ConsumerStatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  ConsumerState<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends ConsumerState<PhoneLoginScreen> {
  final phone = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          SizedBox(
            height: size.height,
            width: size.width,
            child: Image.asset(
              "assets/images/image_36.png", 
              fit: BoxFit.cover,
            ),
          ),

          // Dark overlay
          Container(color: Colors.black.withOpacity(0.4)),

          // Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: size.height * 0.42489),
                  SizedBox(
                    height: size.height * 0.1158,
                    width: size.width * 0.5627,
                    child: Image.asset("assets/images/jolly_logo.png"),
                  ),
              
                  SizedBox(height: size.height * 0.00536),
              
                  Text(
                    "PODCASTS FOR\nAFRICA, BY AFRICANS",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.nunito(
                      color: Colors.white,
                      fontSize: size.width * 0.065,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
              
                  SizedBox(height: size.height * 0.03004),
              
                  // Phone input field
                  TextFormField(
                    controller: phone,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.0511,
                      ),
                      hintText: "Enter your phone number",
                      hintStyle: GoogleFonts.nunito(
                        fontSize: size.width * 0.0372,
                        color: Color(0XFF5A5A5A),
                        fontWeight: FontWeight.w400,
                      ),
                      fillColor: Colors.white,
                      filled: true,
                      // Prefix flag icon
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        child: Image.asset(
                          'assets/images/flag_ng.png',
                          height: size.height * 0.0258,
                          width: size.width * 0.0571,
                        ),
                      ),
              
                      // Remove default padding for prefixIcon
                      prefixIconConstraints: const BoxConstraints(
                        minWidth: 0,
                        minHeight: 0,
                      ),
              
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
                    ),
                  ),
              
                  SizedBox(height: size.height * 0.02145),
              
                  // Continue button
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
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) => PasswordScreen(phone: phone.text.trim()),
                          ),
                        );
                      },
                      child: Text(
                        "Continue",
                        style: GoogleFonts.nunito(
                          fontSize: size.width * 0.0465,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              
                  SizedBox(height: size.height * 0.01824),
              
                  Center(
                    child: Text(
                      "By proceeding, you agree to our T&C",
                      style: GoogleFonts.nunito(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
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
