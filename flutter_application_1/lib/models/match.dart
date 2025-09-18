// Match model
class Match {
  final String id;
  final String sport;
  final String team1;
  final String team2;
  final DateTime startTime;
  final String status; // upcoming|live|completed

  Match({
    required this.id,
    required this.sport,
    required this.team1,
    required this.team2,
    required this.startTime,
    required this.status,
  });
  
  String get title => "$team1 vs $team2";
  
  bool get isUpcoming => status == 'upcoming';
  bool get isLive => status == 'live';
  bool get isCompleted => status == 'completed';
  
  String get formattedDate {
    return "${startTime.day}/${startTime.month}/${startTime.year}";
  }
  
  String get formattedTime {
    return "${startTime.hour}:${startTime.minute.toString().padLeft(2, '0')}";
  }
}