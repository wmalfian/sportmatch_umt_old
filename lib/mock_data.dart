import 'match_model.dart';

class MockData {
  // 1. The Master List of all available games (Home Screen)
  static List<MatchModel> allMatches = [
    MatchModel(
      id: '1', 
      sport: 'Football', 
      title: 'Futsal Santai (Night)', 
      time: 'Tonight, 9:00 PM', 
      venue: 'Gelanggang Futsal KOSiS', 
      currentPlayers: 7, 
      totalSlots: 10,
      notes: "Friendly match only. RM3 per person."
    ),
    MatchModel(
      id: '2', 
      sport: 'Badminton', 
      title: 'Badminton Doubles', 
      time: 'Tomorrow, 5:00 PM', 
      venue: 'Kompleks Sukan UMT', 
      currentPlayers: 3, 
      totalSlots: 4,
      notes: "Need 1 player for doubles partner!"
    ),
    MatchModel(
      id: '3', 
      sport: 'Basketball', 
      title: '3-on-3 Pickup', 
      time: 'Friday, 6:00 PM', 
      venue: 'Gelanggang Terbuka A', 
      currentPlayers: 4, 
      totalSlots: 6
    ),
    MatchModel(
      id: '4', 
      sport: 'Chess', 
      title: 'Chess Sparring', 
      time: 'Today, 2:30 PM', 
      venue: 'Library Discussion Room', 
      currentPlayers: 1, 
      totalSlots: 2
    ),
    MatchModel(
      id: '5', 
      sport: 'Ping Pong', 
      title: 'Table Tennis Friendly', 
      time: 'Saturday, 10:00 AM', 
      venue: 'Kolej Siswa Lounge', 
      currentPlayers: 2, 
      totalSlots: 4
    ),
    MatchModel(
      id: '6', 
      sport: 'Rugby', 
      title: 'Touch Rugby Training', 
      time: 'Sunday, 5:30 PM', 
      venue: 'Padang Ragbi UMT', 
      currentPlayers: 10, 
      totalSlots: 14
    ),
  ];

  // 2. The List of games YOU have joined/hosted (My Games Screen)
  static List<MatchModel> myGames = [
    // 1. HOSTED (You see "Cancel Match")
    MatchModel(
      id: '1', 
      sport: 'Football', 
      title: 'Futsal Santai (Night)', 
      time: 'Tonight, 9:00 PM', 
      venue: 'Gelanggang Futsal KOSiS', 
      currentPlayers: 7, 
      totalSlots: 10,
      isHostedByMe: true // <--- YOU ARE THE HOST
    ),
    
    // 2. JOINED (You see "Leave Game")
    MatchModel(
      id: '2', 
      sport: 'Badminton', 
      title: 'Badminton Doubles', 
      time: 'Tomorrow, 5:00 PM', 
      venue: 'Kompleks Sukan UMT (Court 2)', 
      currentPlayers: 3, 
      totalSlots: 4,
      isHostedByMe: false // <--- YOU ARE A PLAYER
    ),

    // 3. JOINED
    MatchModel(
      id: '3', 
      sport: 'Basketball', 
      title: '3-on-3 Pickup', 
      time: 'Friday, 6:00 PM', 
      venue: 'Gelanggang Terbuka A', 
      currentPlayers: 4, 
      totalSlots: 6,
      isHostedByMe: false
    ),

    // 4. HOSTED
    MatchModel(
      id: '7', 
      sport: 'Tennis', 
      title: 'Tennis Beginner Rally', 
      time: 'Saturday, 8:00 AM', 
      venue: 'Tennis Court A', 
      currentPlayers: 2, 
      totalSlots: 2,
      isHostedByMe: true // <--- HOSTED
    ),

    // 5. JOINED
    MatchModel(
      id: '8', 
      sport: 'Hockey', 
      title: 'Hockey 5s', 
      time: 'Sunday, 4:30 PM', 
      venue: 'Padang Astroturf', 
      currentPlayers: 8, 
      totalSlots: 10,
      isHostedByMe: false
    ),

    // 6. JOINED
    MatchModel(
      id: '9', 
      sport: 'Ping Pong', 
      title: 'Late Night Ping Pong', 
      time: 'Monday, 9:00 PM', 
      venue: 'Block C Lounge', 
      currentPlayers: 2, 
      totalSlots: 4,
      isHostedByMe: false
    ),

    // 7. JOINED
    MatchModel(
      id: '10', 
      sport: 'Chess', 
      title: 'Chess Tournament Prep', 
      time: 'Tuesday, 8:00 PM', 
      venue: 'Library Discussion Room', 
      currentPlayers: 1, 
      totalSlots: 2,
      isHostedByMe: false
    ),
  ];

  // Helper to add a new game (Hosting)
  static void addMatch(MatchModel match) {
    allMatches.insert(0, match); 
    myGames.add(match);          
  }

  // Helper to join a game
  static void joinMatch(MatchModel match) {
    if (!myGames.contains(match)) {
      myGames.add(match);
    }
  }

  // Helper to leave/cancel a game
  static void removeMyGame(MatchModel match) {
    myGames.remove(match);
  }
}