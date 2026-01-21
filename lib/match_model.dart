class MatchModel {
  final String id;
  final String sport;
  final String title;
  final String time;
  final String venue;
  final int currentPlayers;
  final int totalSlots;
  final String notes;
  final bool isHostedByMe; // <--- NEW FIELD: The "Owner" badge

  MatchModel({
    required this.id,
    required this.sport,
    required this.title,
    required this.time,
    required this.venue,
    required this.currentPlayers,
    required this.totalSlots,
    this.notes = "", 
    this.isHostedByMe = false, // Default is false (Player)
  });

  bool get isAlmostFull => currentPlayers >= (totalSlots - 1);
}