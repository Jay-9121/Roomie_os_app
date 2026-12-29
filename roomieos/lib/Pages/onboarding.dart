import 'package:flutter/material.dart';

import 'login_page.dart';

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});

  @override
  Widget build(BuildContext context) {
    return const OnboardingPage(
      icon: Icons.home_rounded,
      step: "1 of 3",
      title: "Find Your Perfect Room",
      description: "Browse rooms and discover places that match your needs.",
      nextLabel: "Next",
      nextPage: Onboarding2(),
    );
  }
}

class Onboarding2 extends StatelessWidget {
  const Onboarding2({super.key});

  @override
  Widget build(BuildContext context) {
    return const OnboardingPage(
      icon: Icons.people_rounded,
      step: "2 of 3",
      title: "Find Compatible Roommates",
      description:
          "Connect with people who match your lifestyle and preferences.",
      nextLabel: "Next",
      nextPage: Onboarding3(),
    );
  }
}

class Onboarding3 extends StatelessWidget {
  const Onboarding3({super.key});

  @override
  Widget build(BuildContext context) {
    return const OnboardingPage(
      icon: Icons.favorite_rounded,
      step: "3 of 3",
      title: "Live Better Together",
      description: "Find a comfortable place where you feel at home.",
      nextLabel: "Get Started",
      nextPage: LoginPage(),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  final IconData icon;
  final String step;
  final String title;
  final String description;
  final String nextLabel;
  final Widget nextPage;

  const OnboardingPage({
    super.key,
    required this.icon,
    required this.step,
    required this.title,
    required this.description,
    required this.nextLabel,
    required this.nextPage,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                step,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Container(
                width: 118,
                height: 118,
                margin: const EdgeInsets.only(bottom: 28),
                decoration: BoxDecoration(
                  color: Colors.pink.shade50,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Icon(icon, size: 62, color: Colors.pink),
              ),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 29,
                  height: 1.15,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF252525),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                description,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: Colors.grey.shade600,
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => nextPage),
                  );
                },
                child: Text(nextLabel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
