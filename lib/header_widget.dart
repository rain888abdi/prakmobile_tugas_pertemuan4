import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HeaderWidget extends StatelessWidget {
  final String name;
  final String role;
  final String rank;
  final int level;

  const HeaderWidget({
    super.key,
    required this.name,
    required this.role,
    required this.rank,
    required this.level,
    });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.white, Colors.brown]),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundImage: NetworkImage(
                  "https://picsum.photos/seed/picsum/536/354",
                ),
              ),
              Positioned(
                right: 3,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 249, 231, 197),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text("level $level",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 79, 73, 55),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),
                Text(role),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(color: Colors.white.withAlpha(32)),
            child: Text(rank,style: GoogleFonts.bubblegumSans(
              textStyle: TextStyle(fontSize: 48, color: Colors.white),
              )
            ),
            ),
          
        ],
      ),
    );
  }
}
