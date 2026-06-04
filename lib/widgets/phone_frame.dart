import 'package:flutter/material.dart';

class PhoneFrame extends StatelessWidget {
  final Widget child;
  final String title;

  const PhoneFrame({
    super.key,
    required this.child,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 15),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF757575),
            ),
          ),
        ),
        Container(
          width: 360,
          height: 760,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
            border: Border.all(color: const Color(0xFF222222), width: 8),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: Column(
              children: [
                // Status bar mockup
                Container(
                  height: 35,
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "9:41",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Row(
                        children: const [
                          Icon(Icons.signal_cellular_alt, size: 12, color: Colors.black),
                          SizedBox(width: 4),
                          Icon(Icons.wifi, size: 12, color: Colors.black),
                          SizedBox(width: 4),
                          Icon(Icons.battery_full, size: 12, color: Colors.black),
                        ],
                      ),
                    ],
                  ),
                ),
                // Camera notch simulated
                Center(
                  child: Container(
                    width: 100,
                    height: 16,
                    decoration: const BoxDecoration(
                      color: Color(0xFF222222),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                // Inner Screen Child
                Expanded(child: child),
                // Bottom iOS-style home bar
                Container(
                  height: 12,
                  color: Colors.white,
                  alignment: Alignment.center,
                  child: Container(
                    width: 110,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
