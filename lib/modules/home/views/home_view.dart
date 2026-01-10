import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../widgets/category_card.dart';
import '../widgets/quiz_list_section.dart';

// Import Navigation Controller
import 'package:quiz/modules/navigationbar/controllers/controllers/navigation_controller.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Initialize Home Controller
    final HomeController homeController = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(HomeController());

    // 2. Initialize Navigation Controller
    final NavigationController navController = Get.put(NavigationController());

    // 3. Set index to 0 (Home) whenever this view builds
    WidgetsBinding.instance.addPostFrameCallback((_) {
      navController.selectedIndex.value = 0;
    });

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBEB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Welcome, Sakshi 👋',
          style: TextStyle(color: Colors.black, fontSize: 18),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.red),
            onPressed: () {},
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, color: Colors.white),
            ),
          ),
        ],
      ),
      // Use Stack to position the Navbar on top of the content
      body: Stack(
        children: [
          // --- Main Scrollable Content ---
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBanner('assets/quizison.jpg'),

                // Live Quizzes
                QuizListSection(
                  title: 'Live Quizzes',
                  quizzes: homeController.liveQuizzes,
                  isLiveQuiz: true,
                ),

                _buildCategoriesSection(),

                // Upcoming Quizzes
                QuizListSection(
                  title: 'Upcoming Quizzes',
                  quizzes: homeController.upcomingQuizzes,
                  isLiveQuiz: false,
                ),

                _buildBanner('assets/referandearn.jpg'),

                _buildRecentWinnersSection(homeController),

                _buildFooterBanner('assets/footer.png'),

                // Add extra space at the bottom so content isn't hidden behind the navbar
                const SizedBox(height: 100),
              ],
            ),
          ),

          // --- Floating Bottom Navigation Bar ---
          Align(
            alignment: Alignment.bottomCenter,
            child: _buildCustomNavbar(navController),
          ),
        ],
      ),
    );
  }

  // --- Widgets ---

  Widget _buildRecentWinnersSection(HomeController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Recent Winners',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text('See all', style: TextStyle(color: Colors.grey.shade600)),
            ],
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.85,
            ),
            itemCount: controller.recentWinners.length,
            itemBuilder: (context, index) {
              final winner = controller.recentWinners[index];
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage(winner.avatarPath),
                    ),
                    const SizedBox(height: 8),
                    Text(winner.name,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(255, 167, 38, 1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text('Won ${winner.amount}',
                          style: const TextStyle(
                              fontSize: 10, color: Colors.white)),
                    )
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFooterBanner(String imagePath) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Image.asset(imagePath, fit: BoxFit.contain),
    );
  }

  Widget _buildBanner(String imagePath) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: AspectRatio(
        aspectRatio: 361 / 140,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoriesSection() {
    return Padding(
      padding: const EdgeInsets.only(top: 24, left: 16, right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Categories',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87)),
              Text('See all',
                  style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w500)),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                CategoryCard(
                    title: 'Mechanical',
                    icon: Icons.settings,
                    color: Colors.orange),
                CategoryCard(
                    title: 'Civil',
                    icon: Icons.architecture,
                    color: Colors.amber),
                CategoryCard(
                    title: 'Electrical',
                    icon: Icons.flash_on,
                    color: Colors.yellow),
                CategoryCard(
                    title: 'Computer',
                    icon: Icons.computer,
                    color: Colors.blue),
                CategoryCard(
                    title: 'Chemical',
                    icon: Icons.science,
                    color: Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Custom Navigation Bar UI ---

  Widget _buildCustomNavbar(NavigationController controller) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20, left: 16, right: 16),
      height: 75,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _navItem(0, Icons.home_rounded, "Home", controller),
          _navItem(1, Icons.lightbulb, "Quiz", controller),
          _navItem(2, Icons.card_giftcard, "Rewards", controller),
          _navItem(3, Icons.person_rounded, "Account", controller),
        ],
      ),
    );
  }

  Widget _navItem(
      int index, IconData icon, String label, NavigationController controller) {
    return Obx(() {
      bool isActive = controller.selectedIndex.value == index;

      return GestureDetector(
        onTap: () => controller.changeTabIndex(index),
        child: Container(
          color: Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                padding: EdgeInsets.symmetric(
                    horizontal: isActive ? 22 : 0, vertical: 5),
                decoration: BoxDecoration(
                  color:
                      isActive ? const Color(0xFFFFC107) : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  icon,
                  color: isActive ? Colors.black : Colors.grey.shade500,
                  size: 24,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: isActive ? Colors.black : Colors.grey.shade500,
                  fontWeight: isActive ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
