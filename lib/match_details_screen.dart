import 'package:flutter/material.dart';
import 'match_model.dart'; // Ensure match_model.dart is in the same directory (lib/)

class MatchDetailsScreen extends StatelessWidget {
  final MatchModel match;

  const MatchDetailsScreen({super.key, required this.match});

  // Helper to map sport names to your LOCAL BACKGROUND assets
  // Matches filenames like: football_background.jpg
  String _getSportBackgroundAsset(String sport) {
    switch (sport.toLowerCase()) {
      case 'futsal':
      case 'football':
      case 'soccer':
        return 'assets/images/football_background.jpg';
      case 'badminton':
        return 'assets/images/badminton_background.jpg';
      case 'basketball':
        return 'assets/images/basketball_background.jpg';
      case 'chess':
        return 'assets/images/chess_background.jpg';
      case 'hockey':
        return 'assets/images/hockey_background.jpg';
      case 'rugby':
        return 'assets/images/rugby_background.jpg';
      case 'ping pong':
      case 'table tennis':
        return 'assets/images/pingpong_background.jpg';
      case 'tennis':
        return 'assets/images/tennis_background.jpg';
      default:
        // Use 'others_background.jpg' for fallback if available, or any generic one
        return 'assets/images/others_background.jpg'; 
    }
  }

  @override
  Widget build(BuildContext context) {
    int emptySlots = match.totalSlots - match.currentPlayers;

    return Scaffold(
      // Allow the image to go behind the status bar
      body: Stack(
        children: [
          // 1. HERO IMAGE (Using Local Assets)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.5,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // THE BACKGROUND IMAGE
                Image.asset(
                  _getSportBackgroundAsset(match.sport),
                  fit: BoxFit.cover, // Ensures it fills the space
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback color if image missing
                    return Container(color: const Color(0xFF00509D)); 
                  },
                ),
                
                // Dark Gradient (To make top buttons visible)
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.6), // Dark at top
                        Colors.transparent,
                        Colors.black.withOpacity(0.4), // Dark at bottom
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 2. TOP BUTTONS (Back & Share)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.share, color: Colors.black),
                        onPressed: () {
                           ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Link copied to clipboard!")));
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 3. CONTENT SHEET (Draggable)
          DraggableScrollableSheet(
            initialChildSize: 0.6, 
            minChildSize: 0.5,     
            maxChildSize: 0.95,    
            builder: (context, scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                  boxShadow: [
                    BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, -2))
                  ],
                ),
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(24),
                  children: [
                    // Drag Handle
                    Center(
                      child: Container(
                        width: 40,
                        height: 5,
                        margin: const EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),

                    // Title Section
                    Text(match.title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.grey[200],
                          child: const Icon(Icons.person, size: 16, color: Colors.grey),
                        ),
                        const SizedBox(width: 8),
                        Text("Hosted by Wan Mohd Alfian", style: TextStyle(color: Colors.grey[600], fontSize: 14, fontWeight: FontWeight.w500)),
                      ],
                    ),
                    
                    const SizedBox(height: 25),
                    
                    // Location Badge
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F9FF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.location_on, color: Color(0xFF00509D)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(match.venue, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF00509D))),
                          ),
                        ],
                      ),
                    ),
                    
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 25),
                      child: Divider(height: 1, color: Color(0xFFEEEEEE)),
                    ),
                    
                    // Slot Status
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Slot Status", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(
                          "${match.currentPlayers}/${match.totalSlots} Filled", 
                          style: TextStyle(
                            color: match.isAlmostFull ? Colors.red : Colors.grey[600],
                            fontWeight: FontWeight.bold
                          )
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ...List.generate(match.currentPlayers, (index) => _buildCircle(true)),
                        ...List.generate(emptySlots, (index) => _buildCircle(false)),
                      ],
                    ),
                    
                    const SizedBox(height: 30),
                    
                    // Match Notes
                    const Text("Match Notes / Rules", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Text(
                        // Use match.notes if available, else fallback text
                        (match.notes.isNotEmpty) 
                            ? match.notes 
                            : "Friendly match only. Please bring your own water. Split court fee RM3 per person.",
                        style: const TextStyle(height: 1.5, color: Colors.black87),
                      ),
                    ),
                    
                    const SizedBox(height: 100), 
                  ],
                ),
              );
            },
          ),

          // 4. FLOATING JOIN BUTTON
          Positioned(
            left: 20,
            right: 20,
            bottom: 30,
            child: SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: match.isAlmostFull && emptySlots == 0 
                    ? null 
                    : () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text("Confirm Join"),
                              content: Text("Are you sure you want to join ${match.title}?"),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                              actions: [
                                TextButton(
                                  child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
                                  onPressed: () => Navigator.of(context).pop(),
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00509D), foregroundColor: Colors.white),
                                  child: const Text("Yes, Join"),
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                    Navigator.of(context).pop();
                                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Success! You have joined the match."), backgroundColor: Colors.green));
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00509D),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 5,
                  shadowColor: const Color(0xFF00509D).withOpacity(0.4),
                ),
                child: Text(
                  match.isAlmostFull && emptySlots == 0 ? "GAME FULL" : "JOIN MATCH",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircle(bool isFilled) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: isFilled ? const Color(0xFF00509D) : Colors.grey[200],
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: isFilled ? [BoxShadow(color: const Color(0xFF00509D).withOpacity(0.3), blurRadius: 4, offset: const Offset(0, 2))] : [],
      ),
    );
  }
}