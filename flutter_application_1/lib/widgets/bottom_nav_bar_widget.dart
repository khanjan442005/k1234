import 'dart:async';
import 'package:flutter/material.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  String active = "home";
  int tickerIndex = 0;
  late Timer tickerTimer;

  final List<Map<String, String>> scores = [
    {
      "text": "IND 245/6 vs AUS",
      "logo": "https://upload.wikimedia.org/wikipedia/en/4/41/Flag_of_India.svg"
    },
    {
      "text": "FCB 2-1 RMA",
      "logo": "https://upload.wikimedia.org/wikipedia/en/4/47/FC_Barcelona_%28crest%29.svg"
    },
    {
      "text": "MI 178/5 vs CSK",
      "logo": "https://upload.wikimedia.org/wikipedia/en/2/25/Mumbai_Indians_Logo.svg"
    },
    {
      "text": "LAL 110-108 GSW",
      "logo": "https://upload.wikimedia.org/wikipedia/en/3/3c/Los_Angeles_Lakers_logo.svg"
    },
  ];

  @override
  void initState() {
    super.initState();
    tickerTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      setState(() {
        tickerIndex = (tickerIndex + 1) % scores.length;
      });
    });
  }

  @override
  void dispose() {
    tickerTimer.cancel();
    super.dispose();
  }

  final List<Map<String, dynamic>> tabs = [
    {"id": "home", "label": "Home", "icon": Icons.home},
    {"id": "matches", "label": "Matches", "icon": Icons.calendar_month},
    {"id": "quick", "label": "Quick", "icon": Icons.add, "fab": true},
    {"id": "teams", "label": "Teams", "icon": Icons.people},
    {"id": "notifications", "label": "Notifications", "icon": Icons.notifications},
    {"id": "profile", "label": "Profile", "icon": Icons.person},
  ];

  @override
  Widget build(BuildContext context) {
    final currentTicker = scores[tickerIndex];

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        width: MediaQuery.of(context).size.width * 0.95,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
          // Glassmorphism blur
          backgroundBlendMode: BlendMode.overlay,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: tabs.map((tab) {
            bool isActive = active == tab["id"];
            bool isFab = tab["fab"] == true;

            if (isFab) {
              return Transform.translate(
                offset: const Offset(0, -20),
                child: FloatingActionButton(
                  onPressed: () => setState(() => active = tab["id"]!),
                  backgroundColor: Colors.pink,
                  child: const Icon(Icons.add, size: 28, color: Colors.white),
                ),
              );
            }

            return GestureDetector(
              onTap: () => setState(() => active = tab["id"]!),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(tab["icon"] as IconData,
                      color: isActive ? Colors.white : Colors.grey.shade400),
                  const SizedBox(height: 4),
                  Text(
                    tab["label"]!,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                      color: isActive ? Colors.white : Colors.grey.shade400,
                    ),
                  ),
                  if (tab["id"] == "matches" && active != "matches")
                    Container(
                      margin: const EdgeInsets.only(top: 6),
                      width: 120,
                      height: 18,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipOval(
                            child: Image.network(
                              currentTicker["logo"] ?? "",
                              width: 16,
                              height: 16,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 16,
                                  height: 16,
                                  color: Colors.grey,
                                  child: const Icon(Icons.flag, size: 12, color: Colors.white),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Text(
                                currentTicker["text"] ?? "",
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 10),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}