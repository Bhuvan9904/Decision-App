import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'nav_screen.dart';

// ✅ MODIFICATION: Created a class to hold the data for each onboarding page.
// This makes the code much cleaner and easier to manage.
class _OnboardInfo {
  final String title;
  final String subtitle;
  final String gifPath;

  const _OnboardInfo({
    required this.title,
    required this.subtitle,
    required this.gifPath,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  // ✅ MODIFICATION: Defined all onboarding content in a single list.
  // To add, remove, or reorder pages, you only need to change this list!
  final List<_OnboardInfo> _onboardingData = [
    const _OnboardInfo(
      title: "Welcome to F²",
      subtitle: "Smart financial decisions start here.",
      gifPath: "assets/images/launch.gif",
    ),
    const _OnboardInfo(
      title: "Compare Returns",
      subtitle: "SIP vs Loan Interest – What benefits you more?",
      gifPath: "assets/images/compare.gif",
    ),
    const _OnboardInfo(
      title: "Make Smarter Moves",
      subtitle: "Let logic guide your money journey.",
      gifPath: "assets/images/money_growth.gif",
    ),
  ];

 void _navigateToHome() async {
  final box = await Hive.openBox('settings');
  await box.put('isFirstLaunch', false); // ✅ Mark onboarding complete

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (_) => const NavScreen()),
  );
}


  @override
  Widget build(BuildContext context) {
    final Color activeColor = Colors.orangeAccent;
    final Color inactiveColor = Colors.grey.shade400;
    
    // ✅ Check if it's the last page
    final bool isLastPage = _currentPage == _onboardingData.length - 1;

    return Scaffold(
      // ✅ MODIFICATION: Used PageView.builder to create pages from the data list.
      body: PageView.builder(
        controller: _controller,
        itemCount: _onboardingData.length,
        onPageChanged: (index) {
          setState(() => _currentPage = index);
        },
        itemBuilder: (_, index) {
          return _OnboardPage(
            info: _onboardingData[index],
            bgColor: Colors.teal, // You can still customize color here if needed
          );
        },
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        height: 90,
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // ✅ MODIFICATION: Skip button now navigates directly to home.
            TextButton(
              onPressed: _navigateToHome,
              child: const Text("SKIP", style: TextStyle(fontWeight: FontWeight.w600)),
            ),
            // Dots indicator
            Row(
              children: List.generate(
                _onboardingData.length, // ✅ No more hardcoded number
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == index ? 12 : 8,
                  height: _currentPage == index ? 12 : 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index ? activeColor : inactiveColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
            // Next / Get Started Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              ),
              onPressed: () {
                if (isLastPage) {
                  _navigateToHome(); // ✅ Navigate when on the last page
                } else {
                  _controller.nextPage(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                  );
                }
              },
              // ✅ MODIFICATION: Logic is simpler now.
              child: Text(isLastPage ? "GET STARTED" : "NEXT"),
            ),
          ],
        ),
      ),
    );
  }
}


// ✅ MODIFICATION: This widget is now simpler. It just takes an `_OnboardInfo` object.
class _OnboardPage extends StatelessWidget {
  final _OnboardInfo info;
  final Color bgColor;

  const _OnboardPage({
    required this.info,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: bgColor.withOpacity(0.05),
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              info.gifPath,
              height: 220,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 32),
          Text(
            info.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
          ),
          const SizedBox(height: 16),
          Text(
            info.subtitle,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey[800],
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}