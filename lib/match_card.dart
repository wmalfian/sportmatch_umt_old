import 'package:flutter/material.dart';
import 'match_model.dart';
import 'match_details_screen.dart'; 

class MatchCard extends StatelessWidget {
  final MatchModel match;

  const MatchCard({super.key, required this.match});

  // FIX: Filenames are now all lowercase
  String _getSportAsset(String sport) {
    switch (sport.toLowerCase()) {
      case 'futsal':
      case 'football':
      case 'soccer':
        return 'assets/images/football.png';
      case 'badminton':
        return 'assets/images/badminton.png';
      case 'basketball':
        return 'assets/images/basketball.png';
      case 'chess':
        return 'assets/images/chess.png';
      case 'hockey':
        return 'assets/images/hockey.png';
      case 'rugby':
        return 'assets/images/rugby.png';
      case 'ping pong':
      case 'table tennis':
        return 'assets/images/pingpong.png';
      case 'tennis':
        return 'assets/images/tennis.png';
      default:
        return 'assets/images/others.png'; 
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = match.isAlmostFull ? Colors.red : Colors.green;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MatchDetailsScreen(match: match),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.blueGrey.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // 3D IMAGE CONTAINER
              Container(
                width: 70, // Increased size
                height: 70, // Increased size
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: const EdgeInsets.all(6.0), // Reduced padding to make image larger
                child: Image.asset(
                  _getSportAsset(match.sport),
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 16),
              
              // Text Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(match.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(match.time, style: TextStyle(color: Colors.grey[600], fontSize: 13, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 2),
                    Text(match.venue, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.grey[400], fontSize: 12)),
                  ],
                ),
              ),
              
              // Status Logic (The Fraction)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "${match.currentPlayers}/${match.totalSlots}",
                  style: TextStyle(
                    color: statusColor, 
                    fontWeight: FontWeight.w800,
                    fontSize: 12
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}