import 'package:flutter/material.dart';
import 'mock_data.dart';
import 'match_model.dart';
import 'main_navigation.dart';

class MyGamesScreen extends StatefulWidget {
  const MyGamesScreen({super.key});

  @override
  State<MyGamesScreen> createState() => _MyGamesScreenState();
}

class _MyGamesScreenState extends State<MyGamesScreen> {
  
  // FIX: Filenames are all lowercase to match your assets folder exactly
  String _getSportAsset(String sport) {
    switch (sport.toLowerCase()) {
      case 'futsal':
      case 'football':
      case 'soccer':
        return 'assets/images/football.png'; // lowercase 'f'
      case 'badminton':
        return 'assets/images/badminton.png'; // lowercase 'b'
      case 'basketball':
        return 'assets/images/basketball.png'; // lowercase 'b'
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
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // Modern light grey bg
      appBar: AppBar(
        title: const Text("My Games", style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF00509D))),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        // Functional Back Button
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              Navigator.pushReplacement(
                context, 
                MaterialPageRoute(builder: (context) => const MainNavigationScreen())
              );
            }
          },
        ),
      ),
      
      body: MockData.myGames.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Opacity(
                    opacity: 0.5,
                    child: Image.asset('assets/images/others.png', width: 100)
                  ),
                  const SizedBox(height: 20),
                  Text("No games scheduled yet.", style: TextStyle(color: Colors.grey[500], fontSize: 16)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: MockData.myGames.length,
              itemBuilder: (context, index) {
                final match = MockData.myGames[index];
                return _buildMyGameCard(match);
              },
            ),
    );
  }

  Widget _buildMyGameCard(MatchModel match) {
    bool isHost = match.isHostedByMe;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20), // Modern rounded corners
        boxShadow: [
          BoxShadow(
            color: Colors.blueGrey.withOpacity(0.1), // Soft shadow
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Top Info Section
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // 3D IMAGE CONTAINER
                Container(
                  width: 70, height: 70,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F2FD), // Light Blue bg
                    borderRadius: BorderRadius.circular(15),
                  ),
                  padding: const EdgeInsets.all(6.0), // Reduced padding for larger image
                  child: Image.asset(
                    _getSportAsset(match.sport),
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: 16),
                
                // Text Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(match.title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                      const SizedBox(height: 6),
                      // Role Badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: isHost ? Colors.orange.shade50 : Colors.green.shade50,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          isHost ? 'HOST' : 'PLAYER',
                          style: TextStyle(
                            color: isHost ? Colors.orange.shade800 : Colors.green.shade800,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(match.time, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black54)),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          const Icon(Icons.location_on, size: 14, color: Colors.grey),
                          const SizedBox(width: 4),
                          Expanded(child: Text(match.venue, style: const TextStyle(color: Colors.grey, fontSize: 12), overflow: TextOverflow.ellipsis)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const Divider(height: 1, thickness: 1, color: Color(0xFFF0F0F0)),
          
          // Bottom Action (SOLID RED BUTTON)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  _showLeaveDialog(match, isHost);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD32F2F), // Solid Red
                  foregroundColor: Colors.white, // White Text
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.logout, size: 20, color: Colors.white),
                label: Text(
                  isHost ? "Cancel Match" : "Leave Game",
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLeaveDialog(MatchModel match, bool isHost) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(isHost ? "Cancel Match?" : "Leave Game?", style: const TextStyle(fontWeight: FontWeight.bold)),
          content: Text(isHost ? "This will delete the event for everyone." : "You will be removed from the squad."),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          actions: [
            TextButton(
              child: const Text("Keep it", style: TextStyle(color: Colors.grey)),
              onPressed: () => Navigator.of(context).pop(),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD32F2F), foregroundColor: Colors.white),
              child: const Text("Confirm"),
              onPressed: () {
                MockData.removeMyGame(match);
                setState(() {});
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Updated successfully"), backgroundColor: Colors.red));
              },
            ),
          ],
        );
      },
    );
  }
}