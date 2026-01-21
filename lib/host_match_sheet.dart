import 'package:flutter/material.dart';
import 'mock_data.dart';
import 'match_model.dart';

class HostMatchScreen extends StatefulWidget {
  const HostMatchScreen({super.key});

  @override
  State<HostMatchScreen> createState() => _HostMatchScreenState();
}

class _HostMatchScreenState extends State<HostMatchScreen> {
  // Controllers
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _venueController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  
  // Scroll Controller for the Calendar
  late ScrollController _scrollController;
  
  // State Variables
  int currentPlayers = 1;
  int totalSlots = 10;
  String selectedSport = 'Futsal';
  int selectedDateIndex = 0; 
  
  // TIME LOGIC
  TimeOfDay selectedTime = const TimeOfDay(hour: 17, minute: 0);
  DateTime currentMonth = DateTime.now();

  // SPORTS LIST
  final List<String> sportsList = [
    'Futsal',    
    'Football',  
    'Badminton',
    'Basketball',
    'Ping Pong',
    'Rugby',
    'Chess',
    'Hockey',
    'Tennis',
    'Others'
  ];

  @override
  void initState() {
    super.initState();
    // LOGIC FIX 1: Set the selected index to TODAY's date (Day - 1)
    // e.g. If today is Dec 4th, index is 3.
    selectedDateIndex = DateTime.now().day - 1;

    // LOGIC FIX 2: Calculate scroll position to center today's date
    // Each date box is 65px wide + 10px margin = 75px total width per item.
    double initialScrollOffset = (selectedDateIndex * 75.0) - 20; 
    if (initialScrollOffset < 0) initialScrollOffset = 0;

    _scrollController = ScrollController(initialScrollOffset: initialScrollOffset);
  }

  @override
  void dispose() {
    _scrollController.dispose(); // Clean up controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int daysInMonth = DateTime(currentMonth.year, currentMonth.month + 1, 0).day;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Host a New Game", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- CALENDAR ---
                    Center(
                      child: TextButton.icon(
                        onPressed: () async {
                          final DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: currentMonth,
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2026),
                          );
                          if (picked != null) {
                            setState(() {
                              currentMonth = picked;
                              // If picking current month, jump to today. Else jump to 1st.
                              if (picked.month == DateTime.now().month && picked.year == DateTime.now().year) {
                                selectedDateIndex = DateTime.now().day - 1;
                              } else {
                                selectedDateIndex = 0;
                                if (_scrollController.hasClients) {
                                  _scrollController.jumpTo(0);
                                }
                              }
                            });
                          }
                        },
                        icon: Text(
                          "${_getMonthName(currentMonth.month)} ${currentMonth.year}", 
                          style: const TextStyle(color: Color(0xFF00509D), fontWeight: FontWeight.bold, fontSize: 16)
                        ),
                        label: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF00509D), size: 20),
                      ),
                    ),
                    
                    SingleChildScrollView(
                      controller: _scrollController, // <--- Attached the controller here
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(daysInMonth, (index) {
                          int dayNumber = index + 1;
                          DateTime date = DateTime(currentMonth.year, currentMonth.month, dayNumber);
                          String dayName = _getWeekdayName(date.weekday);
                          bool isSelected = index == selectedDateIndex;
                          
                          return GestureDetector(
                            onTap: () => setState(() => selectedDateIndex = index),
                            child: Container(
                              width: 65,
                              height: 80,
                              margin: const EdgeInsets.only(right: 10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isSelected ? const Color(0xFF00509D) : Colors.grey.shade300,
                                  width: isSelected ? 2 : 1
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "$dayNumber", 
                                    style: TextStyle(
                                      fontSize: 20, 
                                      fontWeight: FontWeight.bold,
                                      color: isSelected ? const Color(0xFF00509D) : Colors.black
                                    )
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    dayName, 
                                    style: TextStyle(
                                      fontSize: 12, 
                                      color: isSelected ? const Color(0xFF00509D) : Colors.grey
                                    )
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // --- TIME PICKER ---
                    Row(
                      children: [
                        const Text("Time:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                        const SizedBox(width: 15),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline, size: 24, color: Colors.grey),
                                onPressed: () => _updateTime(-30),
                              ),
                              SizedBox(
                                width: 80,
                                child: Text(
                                  selectedTime.format(context), 
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline, size: 24, color: Colors.grey),
                                onPressed: () => _updateTime(30),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),

                    const SizedBox(height: 25),

                    // --- SPORT CHIPS ---
                    const Text("Sport:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 10),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: sportsList.map((sport) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: _buildSportChip(sport),
                          );
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // --- MATCH TITLE ---
                    const Text("Match Name:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _titleController,
                      decoration: InputDecoration(
                        hintText: "e.g. Futsal Santai (Night)",
                        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // --- VENUE INPUT ---
                    const Text("Venue:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _venueController,
                      decoration: InputDecoration(
                        hintText: "Enter venue name...",
                        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // --- COUNTERS ---
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Text("Total Slots: ", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                            _buildSmallCounter(totalSlots, (val) => setState(() => totalSlots = val)),
                          ],
                        ),
                        Row(
                          children: [
                            const Text("Current Players: ", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                            _buildSmallCounter(currentPlayers, (val) => setState(() => currentPlayers = val)),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // --- NOTE INPUT ---
                    const Text("Note:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _notesController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: "Any rules?",
                        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // FIXED BOTTOM BUTTONS
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 10, offset: const Offset(0, -5))],
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: SizedBox(
                      height: 50,
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            _titleController.clear();
                            _venueController.clear();
                            _notesController.clear();
                            currentPlayers = 1;
                            totalSlots = 10;
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          side: BorderSide(color: Colors.grey.shade300),
                        ),
                        child: const Text("Reset", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          String dateString = "${_getMonthName(currentMonth.month)} ${selectedDateIndex + 1}, ${selectedTime.format(context)}";
                          String finalTitle = _titleController.text.isEmpty ? "$selectedSport Match" : _titleController.text;

                          final newMatch = MatchModel(
                            id: DateTime.now().toString(),
                            sport: selectedSport,
                            title: finalTitle,
                            time: dateString,
                            venue: _venueController.text.isEmpty ? "Unknown Venue" : _venueController.text,
                            currentPlayers: currentPlayers,
                            totalSlots: totalSlots,
                            notes: _notesController.text, // Fix: Passing notes
                            isHostedByMe: true, // Fix: Host flag
                          );
                          MockData.addMatch(newMatch);
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                             const SnackBar(content: Text("Match Created Successfully!"))
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00509D),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text("Create Match", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // --- LOGIC FUNCTIONS ---
  void _updateTime(int minutesToAdd) {
    setState(() {
      int totalMinutes = selectedTime.hour * 60 + selectedTime.minute + minutesToAdd;
      int newHour = (totalMinutes ~/ 60) % 24;
      int newMinute = totalMinutes % 60;
      selectedTime = TimeOfDay(hour: newHour, minute: newMinute);
    });
  }

  String _getMonthName(int month) {
    const months = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"];
    return months[month - 1];
  }

  String _getWeekdayName(int weekday) {
    const days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    return days[weekday - 1];
  }

  Widget _buildSportChip(String label) {
    bool isSelected = selectedSport == label;
    return GestureDetector(
      onTap: () => setState(() => selectedSport = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: isSelected ? const Color(0xFF00509D) : Colors.grey.shade300, 
            width: isSelected ? 2 : 1
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label, 
          style: TextStyle(
            color: isSelected ? const Color(0xFF00509D) : Colors.grey, 
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal
          )
        ),
      ),
    );
  }

  Widget _buildSmallCounter(int value, Function(int) onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: () => onChanged(value > 1 ? value - 1 : 1),
            child: const Padding(
              padding: EdgeInsets.all(4.0),
              child: Icon(Icons.remove_circle_outline, size: 20, color: Colors.grey),
            ),
          ),
          Text(" $value ", style: const TextStyle(fontWeight: FontWeight.bold)),
          InkWell(
            onTap: () => onChanged(value + 1),
            child: const Padding(
              padding: EdgeInsets.all(4.0),
              child: Icon(Icons.add_circle_outline, size: 20, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}