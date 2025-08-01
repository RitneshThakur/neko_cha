import 'package:cat/controller/pet_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lottie/lottie.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final PetController _audioController = Get.put(PetController());

    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      body: Stack(
        children: [
          // Background Lottie Animation
          SizedBox(
            height: size.height,
            width: size.width,
            child: Lottie.asset(
              "assets/cat.json",
              fit: BoxFit.fill,
              repeat: true,
              animate: true,
            ),
          ),

          // Vertical button column on right
          Positioned(
            right: 20,
            top: size.height * 0.25,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomButton(
                  text: "Tap",
                  icon: Icons.touch_app,
                  onTap: () => print("Tap pressed"),
                ),
                SizedBox(height: 20),
                CustomButton(
                  text: "Feed",
                  icon: Icons.fastfood,
                  onTap: () => print("Feed pressed"),
                ),
                SizedBox(height: 20),
                CustomButton(
                  text: "Sing",
                  icon: Icons.music_note,
                  onTap: () => _audioController.playRandomSong(),
                ),
                SizedBox(height: 20),
                CustomButton(
                  text: "Purr",
                  icon: Icons.pets,
                  onTap: () => print("Purr pressed"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CustomButton extends StatefulWidget {
  final String text;
  final IconData icon;
  final VoidCallback? onTap;

  const CustomButton({
    super.key,
    required this.text,
    required this.icon,
    this.onTap,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;

  void _onTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
  }

  void _onTapCancel() {
    setState(() => _isPressed = false);
  }

  @override
  Widget build(BuildContext context) {
    final double size = 70;
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeInOut,
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: _isPressed ? Colors.deepPurpleAccent : Colors.deepPurple,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.deepPurpleAccent.withOpacity(0.7),
              offset: const Offset(0, 6),
              blurRadius: 12,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(widget.icon, color: Colors.white, size: 30),
            const SizedBox(height: 4),
            Text(
              widget.text,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 13,
                letterSpacing: 0.8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
