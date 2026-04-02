import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'custom_page_transition.dart';
import 'login_screen.dart';

class SuccessPage extends StatelessWidget {
  Future<void> _logout(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear(); 
    Navigator.pushReplacement(context, CustomPageRoute(page: LoginScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF4A00E0), Color(0xFF8E2DE2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

           Positioned(
            top: 100,
            left: 50,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.2),
              ),
            ).animate().scale(delay: 300.ms, duration: 1500.ms,curve: Curves.easeInOut),
          ),

          Positioned(
            bottom: 120,
            right: 40,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.15),
              ),
            ).animate().scale(delay: 500.ms, duration: 1500.ms, curve: Curves.easeInOut),
          ),

          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Animated Check Icon
                Icon(Icons.verified_rounded, size: 120, color: Colors.white)
                    .animate()
                    .scale(delay: 300.ms, duration: 800.ms, curve: Curves.elasticOut)
                    .fadeIn(),

                const SizedBox(height: 20),

                Text(
                  "Congratulations!",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                ).animate().fadeIn(delay: 600.ms),

                const SizedBox(height: 10),

                Text(
                  "You've successfully logged in 🎉",
                  style: TextStyle(fontSize: 18, color: Colors.white.withOpacity(0.9)),
                ).animate().fadeIn(delay: 800.ms),

                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () => _logout(context),
                  style: ElevatedButton.styleFrom(
                    // ignore: deprecated_member_use
                    backgroundColor: Colors.white.withOpacity(0.3),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  ),
                  child: const Text("Logout", style: TextStyle(fontSize: 18, color: Colors.white)),
                ).animate().scale(duration: 500.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
