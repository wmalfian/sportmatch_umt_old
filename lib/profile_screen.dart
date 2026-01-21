import 'package:flutter/material.dart';
import 'main_navigation.dart'; 

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. CUSTOM HEADER WITH FUNCTIONAL BACK BUTTON
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none, 
              children: [
                Container(
                  height: 200,
                  decoration: const BoxDecoration(
                    color: Color(0xFF00509D),
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
                  ),
                ),
                
                const Positioned(
                  top: 60,
                  child: Text(
                    "My Profile",
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),

                // BACK BUTTON
                Positioned(
                  top: 50,
                  left: 10,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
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

                // Floating Profile Card
                Positioned(
                  bottom: -60,
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.85,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10)),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 70, height: 70,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xFF00509D), width: 3),
                            image: const DecorationImage(
                              image: NetworkImage('https://i.pravatar.cc/300?img=11'), 
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("alfian", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF00509D))), // Match Figma color
                            const SizedBox(height: 4),
                            Text("wmalfian@gmail.com", style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                            Text("+601120698035", style: TextStyle(color: Colors.grey[600], fontSize: 13)), // Added Phone
                          ],
                        ),
                        const Spacer(),
                        const Icon(Icons.edit_outlined, color: Color(0xFF00509D)), // Changed icon style to match Figma
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 80), 
            
            // 2. SETTINGS MENU (Updated)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                children: [
                  _buildMenuTile(Icons.security_outlined, "Login and Security"), // Match icon style
                  const SizedBox(height: 15),
                  // Removed Notifications Tile
                  _buildMenuTile(Icons.headset_mic_outlined, "Help and Support"),
                  const SizedBox(height: 15),
                  _buildMenuTile(Icons.logout, "Log out", isDestructive: true), // Kept destructive for logic, but icon style matches Figma (logout with arrow) if available, standard is fine.
                ],
              ),
            ),

            const SizedBox(height: 40),
            
            const Text(
              "SportMatch UMT",
              style: TextStyle(color: Color(0xFF00509D), fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuTile(IconData icon, String title, {bool isDestructive = false}) {
    // In Figma, the destructive logout has a light red background.
    // The other items have light blue backgrounds.
    
    // Figma shows specific styling: Icons are inside colored squares.
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        // Removed shadow to match flatter Figma look, or kept very subtle
        border: Border.all(color: Colors.grey.shade200), // Added border to match Figma card style
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isDestructive ? const Color(0xFFFFEBEE) : const Color(0xFFE3F2FD), // Match Figma colors approx
            borderRadius: BorderRadius.circular(10),
          ),
          // Destructive icon color is red, others are blue
          child: Icon(
              // For logout, Figma uses a specific 'exit' style icon. Icons.logout is close.
              // For security, a shield. 
              icon, 
              color: isDestructive ? Colors.red : const Color(0xFF00509D), 
              size: 22
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w500, 
            fontSize: 16,
            color: Colors.black87 // Text is always black in Figma screenshot
          ),
        ),
        trailing: const Icon(Icons.chevron_right, size: 24, color: Colors.grey), // Chevron style arrow
        onTap: () {},
      ),
    );
  }
}