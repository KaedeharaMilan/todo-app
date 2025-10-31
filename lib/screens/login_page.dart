import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_screen.dart'; // adjust path if needed

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState(); // ✅ correct
}

class _LoginPageState extends State<LoginPage> {
  // 🔹 These variables belong inside the State class
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  // 🔹 Now this function can access setState(), context, etc.
  void _login() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      Future.delayed(const Duration(seconds: 2), () {
        setState(() => _isLoading = false);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Welcome, ${_emailController.text}!')),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("It's been a while, mate👋", style: GoogleFonts.plusJakartaSans(
                fontSize: 32,
                fontWeight: FontWeight.normal,
                color: const Color(0xFF333333),
              ),),
              const SizedBox(height: 20),
              Text("Password", style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF333333),
              ),),
              const SizedBox(height: 5),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  hintText: "Email",
                  hintStyle: GoogleFonts.plusJakartaSans(color: Colors.grey[400],),
                    enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Please enter your email" : null,
              ),
              const SizedBox(height: 16),
              Text("Password", style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF333333),
              ),),
              const SizedBox(height: 5),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Password",
                  hintStyle: GoogleFonts.plusJakartaSans(color: Colors.grey[400],),
                    enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Please enter your password" : null,
              ),
              const SizedBox(height: 24),
              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
  onPressed: _login,
  style: ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFF000000),
    foregroundColor: Colors.white,
    elevation: 0,
    padding: EdgeInsets.zero, // biar controllable dari Container
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(30), // radius cakep
    ),
  ),
  child: Container(
    width: double.infinity, // bikin kayak div full width
    alignment: Alignment.center, // semua konten di tengah
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 17),
    child: Text(
      "Login",
      textAlign: TextAlign.center,
      style: GoogleFonts.plusJakartaSans(
        textStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w100,
          color: Colors.white,
        ),
      ),
    ),
  ),
),


  const SizedBox(height: 14),

  OutlinedButton(
  onPressed: _login, // <- ini cukup sampai sini, ga perlu titik koma/koma lagi
  style: OutlinedButton.styleFrom(
    side: const BorderSide(color: Color(0xFF000000)), // border color
    elevation: 0,
    padding: EdgeInsets.zero, // biar controllable dari Container
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(30), // radius cakep
    ),
  ),
  child: Container(
    width: double.infinity, // kayak div full width
    alignment: Alignment.center, // konten di tengah
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 17),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Image(
          image: AssetImage ('assets/image/google.png'),
          height: 20,
          width: 20,
        ),
        const SizedBox(width: 10,),
        Text(
          "Login with Google",
          textAlign: TextAlign.center,
          style: GoogleFonts.plusJakartaSans(
            textStyle: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
        ),
      ],
    ),

  ),
),

const SizedBox(height: 14),

OutlinedButton(
  onPressed: _login, // <- ini cukup sampai sini, ga perlu titik koma/koma lagi
  style: OutlinedButton.styleFrom(
    side: const BorderSide(color: Color(0xFF000000)), // border color
    elevation: 0,
    padding: EdgeInsets.zero, // biar controllable dari Container
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(30), // radius cakep
    ),
  ),
  child: Container(
    width: double.infinity, // kayak div full width
    alignment: Alignment.center, // konten di tengah
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 17),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Image(
          image: AssetImage ('assets/image/fesnuk.png'),
          height: 20,
          width: 20,
        ),
        const SizedBox(width: 10,),
        Text(
          "Login with Google",
          textAlign: TextAlign.center,
          style: GoogleFonts.plusJakartaSans(
            textStyle: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
        ),
      ],
    ),

  ),
),
          // Add this line

            ],
        ),
      ),
     )
    );
  }
}
