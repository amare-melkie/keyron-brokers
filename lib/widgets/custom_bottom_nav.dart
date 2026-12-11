import 'package:flutter/material.dart';

class CustomBottomNav extends StatelessWidget {
  const CustomBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
      height: 65,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Home Button (Active)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF800020),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(Icons.home, color: Colors.white, size: 20),
                SizedBox(width: 5),
                Text('Home', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          const Icon(Icons.bookmark, color: Color(0xFF800020)),
          
          // Sold Icon
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF800020), width: 1),
                ),
                child: const Text('SOLD', style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Color(0xFF800020))),
              )
            ],
          ),
          
          const Icon(Icons.add_box, color: Color(0xFF800020)),
          const Icon(Icons.person, color: Color(0xFF800020)),
        ],
      ),
    );
  }
}
