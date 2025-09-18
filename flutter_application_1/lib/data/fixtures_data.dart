// Sample fixtures data for fantasy contests
class Fixture {
  final String id;
  final String team1;
  final String team2;
  final String league;
  final String date;
  final String time;
  final List<Player> team1Players;
  final List<Player> team2Players;

  Fixture({
    required this.id,
    required this.team1,
    required this.team2,
    required this.league,
    required this.date,
    required this.time,
    required this.team1Players,
    required this.team2Players,
  });
}

class Player {
  final String id;
  final String name;
  final String role;
  final double points;
  final double credits;

  Player({
    required this.id,
    required this.name,
    required this.role,
    required this.points,
    required this.credits,
  });
}

// Sample data
final List<Fixture> sampleFixtures = [
  Fixture(
    id: "1",
    team1: "Mumbai Indians",
    team2: "Chennai Super Kings",
    league: "IPL 2024",
    date: "2024-05-15",
    time: "19:30",
    team1Players: [
      Player(id: "1", name: "Rohit Sharma", role: "Batsman", points: 0, credits: 9.5),
      Player(id: "2", name: "Jasprit Bumrah", role: "Bowler", points: 0, credits: 8.5),
      Player(id: "3", name: "Hardik Pandya", role: "All-rounder", points: 0, credits: 8.0),
      Player(id: "4", name: "Suryakumar Yadav", role: "Batsman", points: 0, credits: 7.5),
      Player(id: "5", name: "Kieron Pollard", role: "All-rounder", points: 0, credits: 7.0),
    ],
    team2Players: [
      Player(id: "6", name: "MS Dhoni", role: "Wicket-keeper", points: 0, credits: 9.0),
      Player(id: "7", name: "Ravindra Jadeja", role: "All-rounder", points: 0, credits: 8.0),
      Player(id: "8", name: "Deepak Chahar", role: "Bowler", points: 0, credits: 7.5),
      Player(id: "9", name: "Faf du Plessis", role: "Batsman", points: 0, credits: 7.0),
      Player(id: "10", name: "Ambati Rayudu", role: "Batsman", points: 0, credits: 6.5),
    ],
  ),
  Fixture(
    id: "2",
    team1: "Royal Challengers Bangalore",
    team2: "Kolkata Knight Riders",
    league: "IPL 2024",
    date: "2024-05-16",
    time: "15:30",
    team1Players: [
      Player(id: "11", name: "Virat Kohli", role: "Batsman", points: 0, credits: 9.0),
      Player(id: "12", name: "AB de Villiers", role: "Batsman", points: 0, credits: 8.5),
      Player(id: "13", name: "Glenn Maxwell", role: "All-rounder", points: 0, credits: 8.0),
      Player(id: "14", name: "Yuzvendra Chahal", role: "Bowler", points: 0, credits: 7.0),
      Player(id: "15", name: "Mohammed Siraj", role: "Bowler", points: 0, credits: 6.5),
    ],
    team2Players: [
      Player(id: "16", name: "Eoin Morgan", role: "Batsman", points: 0, credits: 8.0),
      Player(id: "17", name: "Andre Russell", role: "All-rounder", points: 0, credits: 9.0),
      Player(id: "18", name: "Sunil Narine", role: "All-rounder", points: 0, credits: 8.5),
      Player(id: "19", name: "Kuldeep Yadav", role: "Bowler", points: 0, credits: 7.0),
      Player(id: "20", name: "Shubman Gill", role: "Batsman", points: 0, credits: 7.5),
    ],
  ),
];

// Sample contests data
class Contest {
  final String id;
  final String title;
  final String entryFee;
  final String prize;
  final int totalSpots;
  final int filledSpots;
  final String fixtureId;
  final bool isJoined;

  Contest({
    required this.id,
    required this.title,
    required this.entryFee,
    required this.prize,
    required this.totalSpots,
    required this.filledSpots,
    required this.fixtureId,
    this.isJoined = false,
  });
}

final List<Contest> sampleContests = [
  Contest(
    id: "1",
    title: "Mega Contest",
    entryFee: "₹25",
    prize: "₹1,00,000",
    totalSpots: 1000,
    filledSpots: 750,
    fixtureId: "1",
  ),
  Contest(
    id: "2",
    title: "Winner Takes All",
    entryFee: "₹50",
    prize: "₹50,000",
    totalSpots: 500,
    filledSpots: 480,
    fixtureId: "1",
  ),
  Contest(
    id: "3",
    title: "Mini Contest",
    entryFee: "₹10",
    prize: "₹10,000",
    totalSpots: 100,
    filledSpots: 85,
    fixtureId: "2",
  ),
];