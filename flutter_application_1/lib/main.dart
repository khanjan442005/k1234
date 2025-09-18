import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'loginpage.dart';
import 'signup_page.dart';
import 'home_page.dart';
import 'age_gate_screen.dart';
import 'phone_auth_screen.dart';
import 'screens/my_contests_screen.dart';
import 'screens/wallet_screen.dart';
import 'providers/wallet_provider.dart';
import 'providers/contests_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WalletController()),
        ChangeNotifierProvider(create: (_) => ContestsProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Login/Signup Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const AgeGateScreen(),
      debugShowCheckedModeBanner: false,
      routes: {
        '/age-gate': (context) => const AgeGateScreen(),
        '/login': (context) => const LoginPage(),
        '/phone-auth': (context) => const PhoneAuthScreen(),
        '/signup': (context) => const SignupPage(),
        '/home': (context) => const HomePage(),
        '/fantasy': (context) => const HomePage(), // For now, using home page as placeholder
        '/contests': (context) => const HomePage(), // For now, using home page as placeholder
        '/my-contests': (context) => const MyContestsScreen(),
        '/wallet': (context) => const WalletScreen(),
        '/missing': (context) => Scaffold(
          appBar: AppBar(title: Text('404 - Page Not Found')),
          body: Center(child: Text('The page you are looking for does not exist.')),
        ),
      },
    );
  }
}


