import 'package:flutter/material.dart';

class ShowcaseSidebar extends StatelessWidget {
  const ShowcaseSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(40),
      margin: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6B35).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.restaurant_menu,
                  color: Color(0xFFFF6B35),
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                "Healthy Recipes",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF212121),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          const Text(
            "UX/UI Design Concept",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFFFF6B35),
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Flutter Mobile Mockup",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF212121),
              height: 1.2,
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            "An elegant, high-fidelity recipe app layout designed in Flutter. Features synchronized state management, crisp category filters, details pane, and favorites list.",
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF757575),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 40),
          const Text(
            "Colors",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF212121),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildColorDot(const Color(0xFFFF6B35), "#FF6B35", "Accent"),
              _buildColorDot(Colors.white, "#FFFFFF", "Bg"),
              _buildColorDot(const Color(0xFFF5F5F7), "#F5F5F7", "Surface"),
              _buildColorDot(const Color(0xFF757575), "#757575", "Subtext"),
              _buildColorDot(const Color(0xFF212121), "#212121", "Dark"),
            ],
          ),
          const SizedBox(height: 40),
          const Text(
            "Typography",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF212121),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Aa",
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF212121),
                  height: 1.0,
                ),
              ),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Poppins Font",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF212121),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Clean, modern and\neasy to read font.",
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF757575),
                      height: 1.4,
                    ),
                  ),
                ],
              )
            ],
          ),
          const Spacer(),
          const Text(
            "Interactive Web Preview\nClick cards to sync across screens",
            style: TextStyle(
              fontSize: 12,
              fontStyle: FontStyle.italic,
              color: Color(0xFF757575),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorDot(Color color, String code, String label) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black.withOpacity(0.08), width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                )
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            code,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 9, color: Color(0xFF757575)),
          ),
        ],
      ),
    );
  }
}
