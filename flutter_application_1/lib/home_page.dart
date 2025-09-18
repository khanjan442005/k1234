import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'widgets/match_card_widget.dart';

import 'widgets/bottom_nav_bar_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scroll = ScrollController();
  int selectedIndex = 0;

  final List<String> menuItems = [
    "Home",
    "Fantasy",
    "Contests",
    "My Contests",
    "Wallet"
  ];

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  // Sample data for contests/games
  final List<Map<String, dynamic>> fantasyContests = [
    {
      "title": "IPL Mega Contest",
      "entryFee": "₹25",
      "prize": "₹1,00,000",
    },
    {
      "title": "Football Champions League",
      "entryFee": "₹50",
      "prize": "₹50,000",
    },
    {
      "title": "Cricket Premier League",
      "entryFee": "₹10",
      "prize": "₹10,000",
    },
  ];

  final List<Map<String, dynamic>> games = [
    {
      "title": "Quiz Challenge",
      "entryFee": "₹5",
      "prize": "₹5,000",
    },
    {
      "title": "Prediction Game",
      "entryFee": "₹15",
      "prize": "₹25,000",
    },
    {
      "title": "Tournament Mode",
      "entryFee": "₹100",
      "prize": "₹5,00,000",
    },
  ];

  Widget _buildContestCard(Map<String, dynamic> contest) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              contest["title"],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Entry: ${contest["entryFee"]}",
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "Prize: ${contest["prize"]}",
              style: const TextStyle(
                color: Colors.deepPurpleAccent,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.center,
              child: ElevatedButton(
                onPressed: () {
                  // Join contest functionality
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                ),
                child: const Text("Join", style: TextStyle(fontSize: 12)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    bool isMobile = screenWidth < 600;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: isMobile
          ? AppBar(
              backgroundColor: Colors.black.withOpacity(0.7),
              title: const Text("Modern Navbar"),
              actions: [
                Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.menu, color: Colors.white),
                    onPressed: () {
                      Scaffold.of(context).openEndDrawer();
                    },
                  ),
                )
              ],
            )
          : null,
      endDrawer: isMobile
          ? Drawer(
              backgroundColor: Colors.black.withOpacity(0.9),
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  const DrawerHeader(
                    decoration: BoxDecoration(color: Colors.deepPurple),
                    child: Text("Menu",
                        style: TextStyle(color: Colors.white, fontSize: 22)),
                  ),
                  ...List.generate(menuItems.length, (index) {
                    return ListTile(
                      title: Text(
                        menuItems[index],
                        style: TextStyle(
                          color: selectedIndex == index
                              ? Colors.deepPurpleAccent
                              : Colors.white,
                        ),
                      ),
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                        Navigator.pop(context); // close drawer
                      },
                    );
                  }),
                  const Divider(color: Colors.white54),
                  ListTile(
                    title: const Text(
                      "Logout",
                      style: TextStyle(color: Colors.deepPurpleAccent),
                    ),
                    onTap: () {
                      Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                    },
                  ),
                ],
              ),
            )
          : null,
      body: Column(
        children: [
          // ✅ Navbar (only for large screen)
          if (!isMobile)
            Container(
              color: Colors.black.withOpacity(0.5),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ...List.generate(menuItems.length, (index) {
                      return InkWell(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                menuItems[index],
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.white,
                                  fontWeight: selectedIndex == index
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                              const SizedBox(height: 6),
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeInOut,
                                height: 3,
                                width: selectedIndex == index ? 25 : 0,
                                decoration: BoxDecoration(
                                  color: Colors.deepPurpleAccent,
                                  borderRadius: BorderRadius.circular(2),
                                  boxShadow: selectedIndex == index
                                      ? [
                                          BoxShadow(
                                            color:
                                                Colors.deepPurpleAccent.withOpacity(0.7),
                                            blurRadius: 10,
                                            spreadRadius: 2,
                                          ),
                                        ]
                                      : [],
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    }),
                    const Spacer(),
                    // Logout button for desktop
                    Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text("Logout"),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Top Section (Header / Highlights)
          // 1. Header Row
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                // Left side: App logo (small, top-left corner)
                const Icon(Icons.sports_soccer, color: Colors.deepPurpleAccent, size: 32),
                const SizedBox(width: 16),
                // Center: Search bar
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: "Search contests, games...",
                        hintStyle: TextStyle(color: Colors.white70),
                        prefixIcon: Icon(Icons.search, color: Colors.white70),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Right side: Notification bell
                Stack(
                  children: [
                    const Icon(Icons.notifications, color: Colors.white, size: 32),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 20,
                          minHeight: 20,
                        ),
                        child: const Text(
                          '3',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // 2. Today's Highlights Banner
          Container(
            height: 120,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.deepPurple, Colors.purpleAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.deepPurple.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Daily Bonus Available! 🔥",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Claim your free entry to any contest",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          "₹50 Bonus",
                          style: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          "24h Remaining",
                          style: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // ✅ Page Content (changes on click)
          Expanded(
            child: IndexedStack(
              index: selectedIndex,
              children: [
                // Home content - Hub layout
                ListView(
                  controller: _scroll,
                  padding: const EdgeInsets.all(20),
                  children: [
                    // Fantasy Section
                    const Text(
                      "Fantasy Contests",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 200,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          ...fantasyContests.map((contest) => _buildContestCard(contest)).toList(),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Games Section
                    const Text(
                      "Games",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 200,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          ...games.map((game) => _buildContestCard(game)).toList(),
                        ],
                      ),
                    ),
                  ],
                ),
                // Fantasy content
                const Center(
                  child: Text(
                    'Fantasy Section',
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ),
                // Contests content
                const Center(
                  child: Text(
                    'Contests Section',
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ),
                // My Contests content
                const Center(
                  child: Text(
                    'My Contests Section',
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ),
                // Wallet content
                const Center(
                  child: Text(
                    'Wallet Section',
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: isMobile 
        ? NavigationBar(
            selectedIndex: selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                selectedIndex = index;
                
                // Navigate to different screens based on the selected index
                switch (index) {
                  case 0: // Home
                    // Already on home screen
                    break;
                  case 1: // Fantasy
                    // Navigate to fantasy screen
                    break;
                  case 2: // Contests
                    // Navigate to contests screen
                    break;
                  case 3: // My Contests
                    Navigator.pushNamed(context, '/my-contests');
                    break;
                  case 4: // Wallet
                    Navigator.pushNamed(context, '/wallet');
                    break;
                }
              });
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.sports_cricket),
                label: 'Fantasy',
              ),
              NavigationDestination(
                icon: Icon(Icons.emoji_events),
                label: 'Contests',
              ),
              NavigationDestination(
                icon: Icon(Icons.list_alt),
                label: 'My Contests',
              ),
              NavigationDestination(
                icon: Icon(Icons.account_balance_wallet),
                label: 'Wallet',
              ),
            ],
          )
        : null,
    );
  }
}
