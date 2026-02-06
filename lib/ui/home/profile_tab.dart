import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_images.dart';
import 'package:evently/core/app_translations.dart';
import 'package:evently/main.dart';
import 'package:evently/ui/auth/login/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;
    String langCode = Localizations.localeOf(context).languageCode;
    var t = AppTranslations.translations[langCode]!;

    Color primaryColor = isDarkMode ? AppColors.primaryDark : AppColors.primary;
    Color strokeColor = isDarkMode ? AppColors.strokeDark : AppColors.stroke;
    Color textColor = isDarkMode ? AppColors.white : AppColors.mainText;
    Color subTextColor = isDarkMode ? AppColors.secondaryTextDark : AppColors.secondaryText;
    Color cardBgColor = isDarkMode ? AppColors.inputs : AppColors.white;

    final user = FirebaseAuth.instance.currentUser;

    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 30),
          Center(
            child: SizedBox(
              width: 120,
              height: 120,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(60),
                child: Image.asset(
                  AppImages.profile,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            user?.displayName ?? 'No Name',
            style: TextStyle(
              color: textColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            user?.email ?? 'No Email',
            style: TextStyle(
              color: subTextColor,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                _buildOptionRow(
                  label: t['dark_mode'] ?? 'Dark mode',
                  textColor: textColor,
                  strokeColor: strokeColor,
                  cardBgColor: cardBgColor,
                  trailing: Switch(
                    value: isDarkMode,
                    onChanged: (value) {
                      MyApp.of(context)?.changeTheme(
                        value ? ThemeMode.dark : ThemeMode.light,
                      );
                    },
                    activeTrackColor: AppColors.primaryDark,
                    trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
                    thumbColor: WidgetStateProperty.resolveWith<Color?>(
                      (states) => Colors.white,
                    ),
                    inactiveTrackColor: isDarkMode ? AppColors.backgroundDark : const Color(0xFFE5E5E5),
                  ),
                ),
                const SizedBox(height: 16),
                _buildOptionRow(
                  label: t['language'] ?? 'Language',
                  textColor: textColor,
                  strokeColor: strokeColor,
                  cardBgColor: cardBgColor,
                  onTap: () {
                    _showLanguageBottomSheet(context);
                  },
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    color: primaryColor,
                    size: 20,
                  ),
                ),
                const SizedBox(height: 16),
                _buildOptionRow(
                  label: t['logout'] ?? 'Logout',
                  textColor: textColor,
                  strokeColor: strokeColor,
                  cardBgColor: cardBgColor,
                  onTap: () {
                    FirebaseAuth.instance.signOut();
                    Navigator.pushReplacementNamed(context, LoginScreen.routeName);
                  },
                  trailing: const Icon(
                    Icons.logout,
                    color: Colors.redAccent,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showLanguageBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      builder: (context) {
        String langCode = Localizations.localeOf(context).languageCode;
        bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
        var t = AppTranslations.translations[langCode]!;
        
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: isDarkMode ? AppColors.backgroundDark : Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildLanguageItem(
                context,
                label: t['english'] ?? 'English',
                isSelected: langCode == 'en',
                onTap: () {
                  MyApp.of(context)?.changeLanguage(const Locale('en'));
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 20),
              _buildLanguageItem(
                context,
                label: t['arabic'] ?? 'Arabic',
                isSelected: langCode == 'ar',
                onTap: () {
                  MyApp.of(context)?.changeLanguage(const Locale('ar'));
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLanguageItem(BuildContext context,
      {required String label, required bool isSelected, required VoidCallback onTap}) {
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    Color primaryColor = isDarkMode ? AppColors.primaryDark : AppColors.primary;
    Color textColor = isDarkMode ? Colors.white : AppColors.mainText;

    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isSelected ? primaryColor : textColor,
            ),
          ),
          if (isSelected)
            Icon(Icons.check, color: primaryColor, size: 30),
        ],
      ),
    );
  }

  Widget _buildOptionRow({
    required String label,
    required Color textColor,
    required Color strokeColor,
    required Color cardBgColor,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: cardBgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: strokeColor, width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                color: textColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}
