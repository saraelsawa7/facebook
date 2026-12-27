import 'package:flutter/material.dart';
import '../widgets/logo.dart';
import 'home.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
final emailController = TextEditingController();
final passwordController = TextEditingController();

bool hidePassword = true;

void login() {
if (emailController.text.trim().isEmpty ||
passwordController.text.isEmpty) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text('Please enter your email and password'),
),
);
return;
}

Navigator.pushReplacement(
context,
MaterialPageRoute(
builder: (context) => const HomeScreen(),
),
);
}

@override
void dispose() {
emailController.dispose();
passwordController.dispose();
super.dispose();
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: Colors.white,
body: SafeArea(
child: SingleChildScrollView(
padding: const EdgeInsets.symmetric(horizontal: 22),
child: ConstrainedBox(
constraints: BoxConstraints(
minHeight: MediaQuery.of(context).size.height - 50,
),
child: Column(
children: [
const SizedBox(height: 75),

const FacebookLogo(size: 90),

const SizedBox(height: 65),

TextField(
controller: emailController,
keyboardType: TextInputType.emailAddress,
decoration: InputDecoration(
hintText: 'Mobile Number or Email Address',
filled: true,
fillColor: const Color(0xFFF5F6F7),
contentPadding: const EdgeInsets.all(16),
border: OutlineInputBorder(
borderRadius: BorderRadius.circular(13),
),
),
),

const SizedBox(height: 15),

TextField(
controller: passwordController,
obscureText: hidePassword,
decoration: InputDecoration(
hintText: 'Password',
filled: true,
fillColor: const Color(0xFFF5F6F7),
contentPadding: const EdgeInsets.all(16),
suffixIcon: IconButton(
icon: Icon(
hidePassword
? Icons.visibility_off
: Icons.visibility,
),
onPressed: () {
setState(() {
hidePassword = !hidePassword;
});
},
),
border: OutlineInputBorder(
borderRadius: BorderRadius.circular(13),
),
),
),

const SizedBox(height: 22),

SizedBox(
width: double.infinity,
height: 52,
child: ElevatedButton(
onPressed: login,
style: ElevatedButton.styleFrom(
backgroundColor: const Color(0xFF1877F2),
foregroundColor: Colors.white,
elevation: 0,
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
),
),
child: const Text(
'Login',
style: TextStyle(fontSize: 18),
),
),
),

TextButton(
onPressed: () {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text('Password recovery is not connected yet'),
),
);
},
child: const Text(
'Forgotten Password?',
style: TextStyle(
color: Color(0xFF606770),
),
),
),

const SizedBox(height: 100),

SizedBox(
width: double.infinity,
height: 50,child: OutlinedButton(
  onPressed: () {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Create Account is not connected yet'),
      ),
    );
  },
  style: OutlinedButton.styleFrom(
    foregroundColor: const Color(0xFF1877F2),
    side: const BorderSide(
      color: Color(0xFF1877F2),
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  child: const Text('Create Account'),
),
),

  const SizedBox(height: 20),

  const Text(
    '∞ Meta',
    style: TextStyle(
      color: Color(0xFF1877F2),
      fontSize: 25,
    ),
  ),

  const SizedBox(height: 25),
],
),
),
),
),
);
}
}
