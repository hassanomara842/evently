import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_translations.dart';
import 'package:evently/core/firebase_utils.dart';
import 'package:evently/models/event.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class FavoriteTab extends StatefulWidget {
  const FavoriteTab({super.key});

  @override
  State<FavoriteTab> createState() => _FavoriteTabState();
}

class _FavoriteTabState extends State<FavoriteTab> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;
    String langCode = Localizations.localeOf(context).languageCode;
    var t = AppTranslations.translations[langCode]!;

    Color primaryColor = isDarkMode ? AppColors.primaryDark : AppColors.primary;
    Color strokeColor = isDarkMode ? AppColors.strokeDark : AppColors.stroke;
    Color contentBg = isDarkMode ? AppColors.backgroundDark : AppColors.background;
    Color hintColor = isDarkMode ? AppColors.secondaryTextDark : AppColors.secondaryText;
    Color searchBorderColor = isDarkMode ? AppColors.strokeDark : AppColors.stroke;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextFormField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.toLowerCase();
                });
              },
              style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
              decoration: InputDecoration(
                hintText: t['search_hint'] ?? 'Search for event',
                hintStyle: TextStyle(color: hintColor, fontWeight: FontWeight.bold),
                suffixIcon: Icon(Icons.search, color: primaryColor, size: 28),
                filled: true,
                fillColor: isDarkMode ? Colors.transparent : Colors.white,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: searchBorderColor, width: 1.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: searchBorderColor, width: 1.0),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: StreamBuilder<QuerySnapshot<Event>>(
              stream: FirebaseUtils.getEventCollection()
                  .where('user_Id', isEqualTo: FirebaseAuth.instance.currentUser?.uid ?? '')
                  .where('is_Favorite', isEqualTo: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Something went wrong: ${snapshot.error}'));
                }

                var events = snapshot.data?.docs.map((doc) => doc.data()).toList() ?? [];

                if (_searchQuery.isNotEmpty) {
                  events = events
                      .where((e) => e.eventTitle.toLowerCase().contains(_searchQuery))
                      .toList();
                }

                if (events.isEmpty) {
                  return Center(
                    child: Text(
                      t['no_favorite_found'] ?? 'No favorite events found',
                      style: TextStyle(color: textColor(isDarkMode)),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: events.length,
                  itemBuilder: (context, index) {
                    return _buildEventCard(events[index], isDarkMode, primaryColor, strokeColor, contentBg);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Color textColor(bool isDarkMode) => isDarkMode ? Colors.white : AppColors.mainText;

  Widget _buildEventCard(Event event, bool isDarkMode, Color primaryColor, Color strokeColor, Color contentBg) {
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
