// import 'package:flutter/material.dart';
// void main(){
//   runApp(myApp());
// }
//
// class myApp extends StatelessWidget {
//   const myApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: loginPage(),
//     );
//   }
// }
//
// class loginPage extends StatelessWidget{
//   const loginPage({super.key});
//   @override
//   Widget build(BuildContext context) {
//     final userController = TextEditingController();
//     final passController  = TextEditingController();
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Login Page" ,),
//       ),
//       body: Padding(padding: EdgeInsetsGeometry.all(15),
//       child: Column(
//         children: [
//           TextField(
//             controller: userController,
//             decoration: InputDecoration(
//               labelText: "Username"
//             ),
//           ),
//           TextField(
//             controller: passController,
//             decoration: InputDecoration(
//               labelText: "Password"
//             ),
//             obscureText: true,
//           ),
//           ElevatedButton(onPressed: (){
//             if(userController.text == "admin" && passController.text=="1234") {
//               Navigator.push(context, MaterialPageRoute(builder: (_) => HomePage()),
//               );
//             }
//             else{
//               ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: Colors.red,content: Text("Wrong Credentials"),));
//             }
//
//           }, child: Text("Login"))
//         ],
//       ),)
//     );
//   }
// }
//
// class HomePage extends StatelessWidget{
//   const HomePage({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Text("Login Successfull"),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF3797EF),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Controllers
    final userController = TextEditingController();
    final passController = TextEditingController();

    // Instagram Colors
    const Color instaBlue = Color(0xFF3797EF);
    const Color inputFill = Color(0xFFFAFAFA);
    const Color inputBorder = Color(0xFFDBDBDB);

    // Common Input Decoration
    InputDecoration inputStyle(String hint) {
      return InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        filled: true,
        fillColor: inputFill,
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: inputBorder),
          borderRadius: BorderRadius.circular(5),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.grey),
          borderRadius: BorderRadius.circular(5),
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Flexible(child: Container(), flex: 1), // Top spacer

            // Logo
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Image.network(
                "https://upload.wikimedia.org/wikipedia/commons/thumb/2/2a/Instagram_logo.svg/1200px-Instagram_logo.svg.png",
                height: 60,
              ),
            ),

            const SizedBox(height: 40),

            // Form Fields
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  TextField(
                    controller: userController,
                    decoration: inputStyle("Phone number, username, or email"),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: passController,
                    decoration: inputStyle("Password"),
                    obscureText: true,
                  ),

                  // Forgot Password
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Forgot password?",
                        style: TextStyle(color: instaBlue, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Login Button
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: instaBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {
                        if (userController.text == "admin" &&
                            passController.text == "1234") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const HomePage()),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Colors.red,
                              content: Text("Wrong Credentials"),
                            ),
                          );
                        }
                      },
                      child: const Text("Log in", style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),

            Flexible(child: Container(), flex: 1), // Bottom spacer

            // Footer
            const Divider(height: 0),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account? ", style: TextStyle(color: Colors.grey)),
                  GestureDetector(
                    onTap: (){},
                    child: const Text("Sign up.", style: TextStyle(color: instaBlue, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Image.network(
          "https://upload.wikimedia.org/wikipedia/commons/thumb/2/2a/Instagram_logo.svg/1200px-Instagram_logo.svg.png",
          height: 35,
        ),
        actions: [
          IconButton(onPressed: (){}, icon: const Icon(Icons.favorite_border, color: Colors.black)),
          IconButton(onPressed: (){}, icon: const Icon(Icons.message_outlined, color: Colors.black)),
        ],
      ),
      body: const Center(
        child: Text("Login Successful"),
      ),
    );
  }
}




