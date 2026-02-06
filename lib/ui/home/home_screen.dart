import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_translations.dart';
import 'package:evently/core/firebase_utils.dart';
import 'package:evently/main.dart';
import 'package:evently/models/event.dart';
import 'package:evently/ui/home/add_event/add_event_screen.dart';
import 'package:evently/ui/home/event_details/event_details_screen.dart';
import 'package:evently/ui/home/favorite_tab.dart';
import 'package:evently/ui/home/profile_tab.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _tabs = [
    const _HomeTabContent(),
    const FavoriteTab(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;
    String langCode = Localizations.localeOf(context).languageCode;
    var t = AppTranslations.translations[langCode]!;

    Color primaryColor = isDarkMode ? AppColors.primaryDark : AppColors.primary;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AddEventScreen.routeName);
        },
        backgroundColor: primaryColor,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: isDarkMode ? AppColors.backgroundDark : Colors.white,
          selectedItemColor: primaryColor,
          unselectedItemColor: isDarkMode ? Colors.white : AppColors.secondaryText,
          showUnselectedLabels: true,
          items: [
            BottomNavigationBarItem(
              icon: Icon(_currentIndex == 0 ? Icons.home : Icons.home_outlined),
              label: t['home'] ?? 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(_currentIndex == 1 ? Icons.favorite : Icons.favorite_border),
              label: t['favorite'] ?? 'Favorite',
            ),
            BottomNavigationBarItem(
              icon: Icon(_currentIndex == 2 ? Icons.person : Icons.person_outline),
              label: t['profile'] ?? 'profile',
            ),
          ],
        ),
      ),
      body: _tabs[_currentIndex],
    );
  }
}

class _HomeTabContent extends StatefulWidget {
  const _HomeTabContent();

  @override
  State<_HomeTabContent> createState() => _HomeTabContentState();
}

class _HomeTabContentState extends State<_HomeTabContent> {
  int _selectedCategoryIndex = 0;

  final List<Map<String, dynamic>> _categories = [
    {'name': 'all', 'icon': Icons.grid_view_rounded},
    {'name': 'sport', 'icon': Icons.directions_bike},
    {'name': 'birthday', 'icon': Icons.cake_outlined},
    {'name': 'meeting', 'icon': Icons.groups_outlined},
    {'name': 'book_club', 'icon': Icons.menu_book_outlined},
    {'name': 'exhibition', 'icon': Icons.palette_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;
    String langCode = Localizations.localeOf(context).languageCode;
    var t = AppTranslations.translations[langCode]!;

    Color primaryColor = isDarkMode ? AppColors.primaryDark : AppColors.primary;
    String userName = FirebaseAuth.instance.currentUser?.displayName ?? 'User';

    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t['welcome_back']!,
                      style: TextStyle(
                        color: isDarkMode ? AppColors.secondaryTextDark : AppColors.secondaryText,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      userName,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? AppColors.white : AppColors.mainText,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        if (isDarkMode) {
                          MyApp.of(context)?.changeTheme(ThemeMode.light);
                        } else {
                          MyApp.of(context)?.changeTheme(ThemeMode.dark);
                        }
                      },
                      icon: isDarkMode 
                        ? Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.rotationY(pi),
                            child: Icon(Icons.mode_night_outlined, color: primaryColor),
                          )
                        : Icon(Icons.wb_sunny_outlined, color: primaryColor),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () {
                        if (langCode == 'en') {
                          MyApp.of(context)?.changeLanguage(const Locale('ar'));
                        } else {
                          MyApp.of(context)?.changeLanguage(const Locale('en'));
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          langCode.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                bool isSelected = _selectedCategoryIndex == index;
                Color backgroundColor;
                Color iconColor;
                Color textColor;
                Color currentBorderColor;
                if (isDarkMode) {
                  backgroundColor = isSelected ? AppColors.primaryDark : Colors.transparent;
                  iconColor = isSelected ? Colors.white : AppColors.primaryDark;
                  textColor = Colors.white; 
                  currentBorderColor = isSelected ? AppColors.primaryDark : AppColors.primaryDark; 
                } else {
                  backgroundColor = isSelected ? AppColors.primary : Colors.white;
                  iconColor = isSelected ? Colors.white : AppColors.primary;
                  textColor = isSelected ? Colors.white : AppColors.mainText;
                  currentBorderColor = isSelected ? AppColors.primary : AppColors.stroke;
                }
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedCategoryIndex = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsetsDirectional.only(start: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: backgroundColor,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: currentBorderColor, width: 1.0),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(_categories[index]['icon'], size: 18, color: iconColor),
                        const SizedBox(width: 8),
                        Text(
                          t[_categories[index]['name']] ?? _categories[index]['name'],
                          style: TextStyle(color: textColor, fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: StreamBuilder<QuerySnapshot<Event>>(
              stream: FirebaseUtils.getEventCollection()
                  .where('user_Id', isEqualTo: FirebaseAuth.instance.currentUser?.uid ?? '')
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Something went wrong: ${snapshot.error}'));
                }
                
                var events = snapshot.data?.docs.map((doc) => doc.data()).toList() ?? [];
                
                String selectedCategory = _categories[_selectedCategoryIndex]['name'];
                var filteredEvents = selectedCategory == 'all'
                    ? events
                    : events.where((e) => e.eventName == selectedCategory).toList();

                if (filteredEvents.isEmpty) {
                  return const Center(child: Text('No events found for this category'));
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: filteredEvents.length,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          EventDetailsScreen.routeName,
                          arguments: filteredEvents[index],
                        );
                      },
                      child: _buildEventCard(filteredEvents[index], isDarkMode, primaryColor),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventCard(Event event, bool isDarkMode, Color primaryColor) {
    Color strokeColor = isDarkMode ? AppColors.strokeDark : AppColors.stroke;
    
    return Container(
      height: 230,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.backgroundDark : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: strokeColor, width: 1.0),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              event.eventImage,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.fill,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: const EdgeInsets.all(8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: isDarkMode ? AppColors.backgroundDark : Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: strokeColor, width: 1.0),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      event.eventTitle,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? Colors.white : AppColors.mainText,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      FirebaseUtils.toggleFavorite(event);
                    },
                    child: Icon(
                      event.isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isDarkMode ? AppColors.primaryDark : AppColors.primary,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: isDarkMode ? AppColors.backgroundDark.withValues(alpha: 0.8) : Colors.white.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: strokeColor, width: 1.0),
              ),
              child: Text(
                DateFormat('dd MMM').format(event.eventDate),
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
