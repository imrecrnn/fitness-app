import 'package:flutter/material.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  // Hamburger Menu
                  Icon(Icons.menu, size: 24, color: Colors.grey.shade700),
                  const SizedBox(width: 16),
                  // Title
                  const Expanded(
                    child: Text(
                      'CATEGORIES',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        letterSpacing: 1,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 40), // Balance the hamburger menu
                ],
              ),
            ),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey.shade600, size: 20),
                    const SizedBox(width: 12),
                    Text(
                      'Search',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Categories Grid
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.8,
                  children: [
                    _buildCategoryCard(
                      'Yoga',
                      'assets/images/Ellipse 214.png',
                      selectedCategory == 'Yoga',
                    ),
                    _buildCategoryCard(
                      'Gym',
                      'assets/images/Ellipse 215.png',
                      selectedCategory == 'Gym',
                    ),
                    _buildCategoryCard(
                      'Cardio',
                      'assets/images/Ellipse 216.png',
                      selectedCategory == 'Cardio',
                    ),
                    _buildCategoryCard(
                      'Stretch',
                      'assets/images/Ellipse 217.png',
                      selectedCategory == 'Stretch',
                    ),
                    _buildCategoryCard(
                      'Full Body',
                      'assets/images/Ellipse 218.png',
                      selectedCategory == 'Full Body',
                    ),
                    _buildCategoryCard(
                      'Legs',
                      'assets/images/Ellipse 207.png',
                      selectedCategory == 'Legs',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildBottomNavItem('assets/images/icon_home.png', 'Home', 0, true),
            _buildBottomNavItem('assets/images/Diet.png', 'Diet', 1, false),
            _buildBottomNavItem('assets/images/menu-3.png', 'Menu', 2, false),
            _buildBottomNavItem(
              'assets/images/icon_profile.png',
              'Profile',
              3,
              false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(String title, String imagePath, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = title;
        });
        // Navigate to category detail or back to home
        Navigator.of(context).pop();
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border:
                  isSelected
                      ? Border.all(color: const Color(0xFFB0C929), width: 3)
                      : null,
            ),
            child: ClipOval(
              child: Image.asset(
                imagePath,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey.shade100,
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavItem(
    dynamic iconOrImage,
    String label,
    int index,
    bool isSelected,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (iconOrImage is IconData)
          Icon(
            iconOrImage,
            size: 15,
            color: isSelected ? const Color(0xFFB0C929) : Colors.grey.shade600,
          )
        else
          Image.asset(
            iconOrImage,
            width: 15,
            height: 15,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 15,
                height: 15,
                decoration: BoxDecoration(color: Colors.grey.shade100),
                child: Icon(Icons.error, color: Colors.grey.shade400, size: 14),
              );
            },
          ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: isSelected ? const Color(0xFFB0C929) : Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}
