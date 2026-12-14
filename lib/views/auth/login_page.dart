
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recarepoint/providers/auth_provider.dart';
import 'package:recarepoint/views/auth/phone_login_page.dart';
import 'package:recarepoint/views/main/main_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {

  late AnimationController _bikeController;
  late Animation<Offset> _bikeAnimation;

  @override
  void initState() {
    super.initState();

    _bikeController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    );

    _bikeAnimation = Tween<Offset>(
      begin: const Offset(-1, 0),
      end: const Offset(1, 0),
    ).animate(_bikeController);

    _bikeController.repeat();
  }

  @override
  void dispose() {
    _bikeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            height: 300,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFFB3262D),
              image: DecorationImage(
                image: NetworkImage(
                  'https://images.pexels.com/photos/27545240/pexels-photo-27545240/free-photo-of-royal-enfield-classic-350-review.jpeg?auto=compress&w=1260&h=750&dpr=1',
                ),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(50),
                bottomLeft: Radius.circular(50),
              ),
            ),
          ),

          const SizedBox(height: 40),

          const Column(
            children: [
              Text(
                "WELCOME!",
                style: TextStyle(
                  fontSize: 24,
                  color: Color(0xFFB3262D),
                ),
              ),
              Text(
                "SignIn to continue",
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),

          const SizedBox(height: 30),

          Consumer<AuthProvider>(
            builder: (context, auth, child) {
              return GestureDetector(
                onTap: auth.status == AuthStatus.loading
                    ? null
                    : () async {
                        await auth.signInWithGoogle();

                        if (!context.mounted) return;

                        if (auth.status == AuthStatus.success) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MainPage(),
                            ),
                          );
                        } else if (auth.status == AuthStatus.error) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                auth.errorMessage ??
                                    'Google Sign-In failed',
                              ),
                            ),
                          );
                        }
                      },
                child: Container(
                  width: 300,
                  height: 70,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Center(
                    child: auth.status == AuthStatus.loading
                        ? const CircularProgressIndicator()
                        : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                radius: 15,
                                backgroundImage: NetworkImage(
                                  'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/3840px-Google_%22G%22_logo.svg.png?utm_source=commons.wikimedia.org&utm_campaign=index&utm_content=thumbnail',
                                ),
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Continue With Google',
                                style: TextStyle(
                                  color: Color(0xFFB3262D),
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              );
            },
          ),

          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                const Expanded(
                  child: Divider(color: Colors.grey),
                ),
                const Padding(
                  padding: EdgeInsets.all(10),
                  child: Text("OR"),
                ),
                const Expanded(
                  child: Divider(color: Colors.grey),
                ),
              ],
            ),
          ),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PhoneLoginPage(),
                ),
              );
            },
            child: Container(
              width: 300,
              height: 70,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.phone),
                    SizedBox(width: 10),
                    Text(
                      "Continue With Phone Number",
                      style: TextStyle(
                        color: Color(0xFFB3262D),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bike Animation
          Expanded(
            child: ClipRect(
              child: SlideTransition(
                position: _bikeAnimation,
                child: SizedBox(
                  width: double.infinity,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Image.asset(
                      'assets/images/bike.png',
                      width: 180,
                      height: 110,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
