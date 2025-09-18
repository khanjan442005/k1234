import 'package:flutter/material.dart';

class PhoneAuthScreen extends StatefulWidget {
  const PhoneAuthScreen({super.key});

  @override
  State<PhoneAuthScreen> createState() => _PhoneAuthScreenState();
}

class _PhoneAuthScreenState extends State<PhoneAuthScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  bool _isOtpSent = false;
  bool _isVerified = false;

  // Mock function to send OTP
  void _sendOTP() {
    // In a real app, you would use Firebase to send OTP
    // For now, we'll just simulate it
    setState(() {
      _isOtpSent = true;
    });
    
    // Show a snackbar to indicate OTP has been sent
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('OTP sent to your phone number')),
    );
  }

  // Mock function to verify OTP
  void _verifyOTP() {
    // In a real app, you would use Firebase to verify OTP
    // For now, we'll just simulate it
    setState(() {
      _isVerified = true;
    });
    
    // Show a snackbar to indicate verification success
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Phone number verified successfully')),
    );
    
    // Navigate to home page
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 340,
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: const Color(0xFFe0e5ec),
              borderRadius: BorderRadius.circular(25),
              boxShadow: const [
                BoxShadow(
                  color: Color(0xFFa3b1c6),
                  offset: Offset(10, 10),
                  blurRadius: 20,
                ),
                BoxShadow(
                  color: Colors.white,
                  offset: Offset(-10, -10),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _isVerified ? "Success!" : "Login with Phone Number",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 20),
                if (!_isVerified)
                  Text(
                    _isOtpSent
                      ? "OTP has been sent to your phone number"
                      : "Enter your phone number",
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                const SizedBox(height: 30),
                if (!_isVerified && !_isOtpSent)
                  // Phone number input
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFe0e5ec),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0xFFa3b1c6),
                          offset: Offset(5, 5),
                          blurRadius: 15,
                        ),
                        BoxShadow(
                          color: Colors.white,
                          offset: Offset(-5, -5),
                          blurRadius: 15,
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        hintText: "Phone Number (e.g., 9876543210)",
                        border: InputBorder.none,
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      ),
                    ),
                  ),
                if (!_isVerified && !_isOtpSent)
                  const SizedBox(height: 20),
                if (!_isVerified && !_isOtpSent)
                  // Send OTP Button
                  GestureDetector(
                    onTap: _sendOTP,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 60, vertical: 18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFe0e5ec),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0xFFa3b1c6),
                            offset: Offset(5, 5),
                            blurRadius: 15,
                          ),
                          BoxShadow(
                            color: Colors.white,
                            offset: Offset(-5, -5),
                            blurRadius: 15,
                          ),
                        ],
                      ),
                      child: const Text(
                        "Send OTP",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                if (!_isVerified && _isOtpSent)
                  // OTP input
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFe0e5ec),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0xFFa3b1c6),
                          offset: Offset(5, 5),
                          blurRadius: 15,
                        ),
                        BoxShadow(
                          color: Colors.white,
                          offset: Offset(-5, -5),
                          blurRadius: 15,
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _otpController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        hintText: "Enter OTP",
                        border: InputBorder.none,
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      ),
                    ),
                  ),
                if (!_isVerified && _isOtpSent)
                  const SizedBox(height: 20),
                if (!_isVerified && _isOtpSent)
                  // Verify OTP Button
                  GestureDetector(
                    onTap: _verifyOTP,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 60, vertical: 18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFe0e5ec),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0xFFa3b1c6),
                            offset: Offset(5, 5),
                            blurRadius: 15,
                          ),
                          BoxShadow(
                            color: Colors.white,
                            offset: Offset(-5, -5),
                            blurRadius: 15,
                          ),
                        ],
                      ),
                      child: const Text(
                        "Verify OTP",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                if (_isVerified)
                  // Success message
                  const Text(
                    "Your phone number has been successfully verified!",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                if (_isVerified)
                  const SizedBox(height: 20),
                if (_isVerified)
                  // Continue Button
                  GestureDetector(
                    onTap: () {
                      // Navigate to home page
                      Navigator.pushReplacementNamed(context, '/home');
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 60, vertical: 18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFe0e5ec),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0xFFa3b1c6),
                            offset: Offset(5, 5),
                            blurRadius: 15,
                          ),
                          BoxShadow(
                            color: Colors.white,
                            offset: Offset(-5, -5),
                            blurRadius: 15,
                          ),
                        ],
                      ),
                      child: const Text(
                        "Continue",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}