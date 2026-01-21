import 'package:flutter/material.dart';
import 'match_model.dart';
import 'match_card.dart';
import 'mock_data.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 1. STATE VARIABLES
  String selectedCategory = 'All';
  String searchQuery = ''; 
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    
    // 2. THE BUSINESS LOGIC (Filtering)
    List<MatchModel> displayedMatches = MockData.allMatches.where((match) {
      // Step A: Filter by Category (Chip)
      bool matchesCategory = (selectedCategory == 'All') || (match.sport == selectedCategory);
      
      // Step B: Filter by Search Text
      bool matchesSearch = searchQuery.isEmpty || 
          match.title.toLowerCase().contains(searchQuery.toLowerCase()) || 
          match.venue.toLowerCase().contains(searchQuery.toLowerCase());

      // Return true only if BOTH match
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // Consistent background
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        // BRANDING DESIGN: LOGO + NAME
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFF00509D),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.sports_handball, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            RichText(
              text: const TextSpan(
                style: TextStyle(fontSize: 20, color: Colors.black),
                children: [
                  TextSpan(text: "Sport", style: TextStyle(fontWeight: FontWeight.w900)),
                  TextSpan(text: "Match", style: TextStyle(fontWeight: FontWeight.w400)),
                  TextSpan(text: " UMT", style: TextStyle(color: Color(0xFF00509D), fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded, color: Colors.black, size: 28))
        ],
        automaticallyImplyLeading: false, 
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            
            // 3. SEARCH BAR
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Find a game (e.g. Futsal, KOSiS)...',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  prefixIcon: const Icon(Icons.search, color: Color(0xFF00509D)),
                  suffixIcon: searchQuery.isNotEmpty 
                      ? IconButton(
                          icon: const Icon(Icons.clear, color: Colors.grey),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              searchQuery = '';
                            });
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // 4. FILTERS (Updated with Futsal)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('All'),
                  _buildFilterChip('Futsal'),   // <--- ADDED HERE
                  _buildFilterChip('Football'),
                  _buildFilterChip('Badminton'),
                  _buildFilterChip('Basketball'),
                  _buildFilterChip('Ping Pong'),
                  _buildFilterChip('Chess'),
                  _buildFilterChip('Hockey'),
                  _buildFilterChip('Rugby'),
                  _buildFilterChip('Tennis'),
                  _buildFilterChip('Others'),
                ],
              ),
            ),
            
            const SizedBox(height: 25),
            
            // Results Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Available Matches", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                Text("${displayedMatches.length} found", style: TextStyle(color: Colors.grey[600], fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 15),
            
            // LIST
            Expanded(
              child: displayedMatches.isEmpty 
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search_off, size: 60, color: Colors.grey[300]),
                      const SizedBox(height: 10),
                      Text("No matches found for this filter.", style: TextStyle(color: Colors.grey[500])),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: displayedMatches.length,
                  itemBuilder: (context, index) => MatchCard(match: displayedMatches[index]),
                ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    bool isSelected = selectedCategory == label;
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedCategory = label;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF00509D) : Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: isSelected ? const Color(0xFF00509D) : Colors.grey.shade300),
            boxShadow: isSelected ? [BoxShadow(color: const Color(0xFF00509D).withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))] : [],
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey[700],
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}