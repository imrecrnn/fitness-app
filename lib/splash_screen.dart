import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _slideAnimation = Tween<double>(begin: 30.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
      ),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _navigateToWelcome() {
    Navigator.of(context).pushReplacementNamed('/welcome');
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE7FAFE), // Açık mavi (üst)
              Colors.white, // Beyaz (alt)
            ],
            stops: [0.0, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Sağ alt köşede yeşil alan - temiz
            Positioned(
              right: -80,
              bottom: -50,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: const Color(0xFFB0C929).withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ),

            // Ana içerik
            SafeArea(
              child: Column(
                children: [
                  // Resim kısmı (Figma'daki gibi daha büyük ve merkezi)
                  Expanded(
                    flex: 5,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.05,
                        vertical: screenHeight * 0.02,
                      ),
                      child: AnimatedBuilder(
                        animation: _animationController,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(0, _slideAnimation.value),
                            child: FadeTransition(
                              opacity: _fadeAnimation,
                              child: Container(
                                width: double.infinity,
                                padding: EdgeInsets.symmetric(
                                  horizontal: screenWidth * 0.01,
                                  vertical: screenHeight * 0.02,
                                ),
                                child: Container(
                                  width: double.infinity,
                                  height: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.1,
                                        ),
                                        blurRadius: 20,
                                        offset: const Offset(0, 10),
                                      ),
                                    ],
                                  ),
                                  child: Image.asset(
                                    'assets/images/splash_image.png',
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) {
                                      // Görsel yüklenemezse placeholder göster
                                      return Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFFB0C929),
                                              Color(0xFF8FA726),
                                            ],
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.fitness_center,
                                          size: screenWidth * 0.2,
                                          color: Colors.white,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  // Alt kısım - metin ve buton (Figma'daki gibi daha küçük)
                  Expanded(
                    flex: 4,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.08,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // PACE UP yazısı - siyah ve yeşil
                          AnimatedBuilder(
                            animation: _animationController,
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(0, _slideAnimation.value),
                                child: FadeTransition(
                                  opacity: _fadeAnimation,
                                  child: RichText(
                                    textAlign: TextAlign.center,
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: 'PACE ',
                                          style: TextStyle(
                                            fontSize:
                                                56, // Figma'daki gibi daha büyük
                                            fontWeight:
                                                FontWeight
                                                    .w700, // Figma'daki gibi daha bold
                                            fontFamily: 'Bebas Neue',
                                            color: Colors.black,
                                            letterSpacing:
                                                2.5, // Figma'daki gibi daha geniş
                                          ),
                                        ),
                                        TextSpan(
                                          text: 'UP',
                                          style: TextStyle(
                                            fontSize:
                                                56, // Figma'daki gibi daha büyük
                                            fontWeight:
                                                FontWeight
                                                    .w700, // Figma'daki gibi daha bold
                                            fontFamily: 'Bebas Neue',
                                            color: const Color(0xFFB0C929),
                                            letterSpacing:
                                                2.5, // Figma'daki gibi daha geniş
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),

                          SizedBox(
                            height: screenHeight * 0.03,
                          ), // Figma'daki gibi daha fazla boşluk
                          // Açıklama metni
                          AnimatedBuilder(
                            animation: _animationController,
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(0, _slideAnimation.value),
                                child: FadeTransition(
                                  opacity: _fadeAnimation,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: screenWidth * 0.1,
                                    ),
                                    child: Text(
                                      'We train your body to be in great shape.',
                                      style: TextStyle(
                                        fontSize:
                                            18, // Figma'daki gibi daha büyük
                                        fontWeight:
                                            FontWeight
                                                .w500, // Figma'daki gibi daha bold
                                        fontFamily: 'DM Sans',
                                        color: Colors.black.withValues(
                                          alpha: 0.8,
                                        ), // Figma'daki gibi daha koyu
                                        height:
                                            1.5, // Figma'daki gibi daha geniş
                                        letterSpacing:
                                            0.5, // Figma'daki gibi daha geniş
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),

                          SizedBox(height: screenHeight * 0.06),
                          // Let's Start butonu
                          AnimatedBuilder(
                            animation: _animationController,
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(0, _slideAnimation.value),
                                child: FadeTransition(
                                  opacity: _fadeAnimation,
                                  child: SizedBox(
                                    width: 160, // Figma'daki gibi daha geniş
                                    height: 52, // Figma'daki gibi daha yüksek
                                    child: ElevatedButton(
                                      onPressed: _navigateToWelcome,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.black,
                                        foregroundColor: Colors.white,
                                        padding: EdgeInsets.zero,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ), // Figma'daki gibi yuvarlak köşeler
                                        ),
                                        elevation:
                                            4, // Figma'daki gibi daha az gölge
                                        shadowColor: Colors.black.withValues(
                                          alpha: 0.2,
                                        ),
                                      ),
                                      child: Text(
                                        "LET'S START",
                                        style: TextStyle(
                                          fontSize:
                                              18, // Figma'daki gibi daha büyük
                                          fontWeight:
                                              FontWeight
                                                  .w700, // Figma'daki gibi daha bold
                                          fontFamily:
                                              'DM Sans', // Figma'daki gibi DM Sans
                                          letterSpacing:
                                              1.5, // Figma'daki gibi daha geniş
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
