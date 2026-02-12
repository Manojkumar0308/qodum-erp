import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/app_colors.dart';
import '../../widgets/custom_appBar.dart';
import '../../widgets/custom_text.dart';

class QuotesView extends StatelessWidget {
  const QuotesView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: CustomAppBar(title: 'Daily Quotes', borderRadius: 0, height: 130),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.themeGradient),
      ),
      bottomSheet: Material(
        color: Colors.transparent,
        child: Container(
          height: size.height * 0.86,
          width: size.width,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset('assets/images/doodle.png', fit: BoxFit.cover),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 26),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 56,
                        width: 56,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primaryColor,
                        ),
                        child: const Icon(
                          Icons.format_quote_rounded,
                          size: 30,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 24),

                      /// QUOTE TEXT
                      CustomText(
                        text:
                            'Believe in yourself, trust your journey, and keep pushing forward no matter the obstacles, for every challenge is an opportunity to grow stronger and achieve greatness.',
                        customStyle: GoogleFonts.dancingScript(
                          fontSize: 28,
                          color: Colors.black.withOpacity(0.7),
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                        lineHeight: 1.5,
                      ),
                      const SizedBox(height: 22),

                      Divider(),

                      const SizedBox(height: 16),

                      CustomText(
                        text: '— Winston Churchill',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
