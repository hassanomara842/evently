import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_images.dart';
import 'package:evently/core/app_prefs.dart';
import 'package:evently/core/app_translations.dart';
import 'package:evently/ui/auth/login/login_screen.dart';
import 'package:evently/main.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  static const String routeName = 'onboarding';

  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;
    String langCode = Localizations.localeOf(context).languageCode;
    var t = AppTranslations.translations[langCode]!;

    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.backgroundDark : AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
              child: SizedBox(
                height: 50,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (_currentPage > 0)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: InkWell(
                          onTap: () {
                            _pageController.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut);
                          },
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: isDarkMode ? AppColors.inputs : AppColors.white,
                              border: Border.all(
                                  color: isDarkMode ? AppColors.strokeDark : AppColors.stroke,
                                  width: 1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              Icons.arrow_back_ios_new,
                              color: isDarkMode ? AppColors.white : AppColors.primary,
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                    Image.asset(
                      isDarkMode ? AppImages.eventlyBlackWhiteLogo : AppImages.eventlyBlueWhiteLogo,
                      height: 40,
                    ),
                    if (_currentPage > 0 && _currentPage < 3)
                      Align(
                        alignment: Alignment.centerRight,
                        child: InkWell(
                          onTap: () {
                            _pageController.animateToPage(3,
                                duration: const Duration(milliseconds: 500),
                                curve: Curves.easeInOut);
                          },
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: isDarkMode ? AppColors.inputs : AppColors.white,
                              border: Border.all(
                                  color: isDarkMode ? AppColors.strokeDark : AppColors.stroke,
                                  width: 1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              t['skip']!,
                              style: TextStyle(
                                color: isDarkMode ? AppColors.white : AppColors.primary,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                children: [
                  _buildFirstPage(t, isDarkMode, langCode),
                  _buildSubsequentPage(
                    title: t['find_events_title']!,
                    desc: t['find_events_desc']!,
                    image: isDarkMode ? AppImages.groupBlack2 : AppImages.groupWhite2,
                    isDarkMode: isDarkMode,
                    t: t,
                  ),
                  _buildSubsequentPage(
                    title: t['effortless_planning_title']!,
                    desc: t['effortless_planning_desc']!,
                    image: isDarkMode ? AppImages.groupBlack3 : AppImages.groupWhite3,
                    isDarkMode: isDarkMode,
                    t: t,
                  ),
                  _buildSubsequentPage(
                    title: t['connect_friends_title']!,
                    desc: t['connect_friends_desc']!,
                    image: isDarkMode ? AppImages.groupBlack4 : AppImages.groupWhite4,
                    isDarkMode: isDarkMode,
                    t: t,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFirstPage(Map<String, String> t, bool isDarkMode, String langCode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Image.asset(
                isDarkMode ? AppImages.groupBlack1 : AppImages.groupWhite1,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 15),
          Text(
            t['personalize_title']!,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? AppColors.white : AppColors.mainText,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            t['personalize_desc']!,
            style: TextStyle(
              fontSize: 16,
              color: isDarkMode ? AppColors.secondaryTextDark : AppColors.secondaryText,
              fontWeight: FontWeight.w500,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 20),
          _buildToggleRow(
            label: t['language']!,
            options: [t['english']!, t['arabic']!],
            selectedIndex: langCode == 'en' ? 0 : 1,
            isDarkMode: isDarkMode,
            onToggle: (index) {
              if (index == 0) {
                MyApp.of(context)?.changeLanguage(const Locale('en'));
              } else {
                MyApp.of(context)?.changeLanguage(const Locale('ar'));
              }
            },
          ),
          const SizedBox(height: 16),
          _buildToggleRow(
            label: t['theme']!,
            options: [Icons.wb_sunny, Icons.nightlight_round],
            selectedIndex: isDarkMode ? 1 : 0,
            isDarkMode: isDarkMode,
            isIcon: true,
            onToggle: (index) {
              if (index == 0) {
                MyApp.of(context)?.changeTheme(ThemeMode.light);
              } else {
                MyApp.of(context)?.changeTheme(ThemeMode.dark);
              }
            },
          ),
          const SizedBox(height: 25),
          ElevatedButton(
            onPressed: () {
              _pageController.nextPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isDarkMode ? AppColors.primaryDark : AppColors.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: Text(
              t['let_start']!,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }

  Widget _buildSubsequentPage({
    required String title,
    required String desc,
    required String image,
    required bool isDarkMode,
    required Map<String, String> t,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Image.asset(
                image,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 15),
          Center(child: _buildPageIndicator(isDarkMode)),
          const SizedBox(height: 15),
          Text(
            title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? AppColors.white : AppColors.primary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            desc,
            style: TextStyle(
              fontSize: 16,
              color: isDarkMode ? AppColors.secondaryTextDark : AppColors.secondaryText,
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 25),
          ElevatedButton(
            onPressed: () {
              if (_currentPage < 3) {
                _pageController.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              } else {
                _finishOnboarding();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isDarkMode ? AppColors.primaryDark : AppColors.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: Text(
              _currentPage == 3 ? t['get_started']! : t['next']!,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }

  void _finishOnboarding() async {
    await AppPrefs.setOnboardingShown(true);
    if (mounted) {
      Navigator.pushReplacementNamed(context, LoginScreen.routeName);
    }
  }

  Widget _buildPageIndicator(bool isDarkMode) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        bool isActive = (_currentPage - 1) == index;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: isActive ? 24 : 8,
          decoration: BoxDecoration(
            color: isActive
                ? (isDarkMode ? AppColors.primaryDark : AppColors.primary)
                : (isDarkMode ? AppColors.white : AppColors.disable),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }

  Widget _buildToggleRow({
    required String label,
    required List<dynamic> options,
    required int selectedIndex,
    required bool isDarkMode,
    required Function(int) onToggle,
    bool isIcon = false,
  }) {
    Color primaryDark = AppColors.primaryDark;
    Color primaryLight = AppColors.primary;
    Color labelColor = isDarkMode ? AppColors.white : primaryLight;
    Color strokeColor = isDarkMode ? AppColors.strokeDark : AppColors.stroke;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: labelColor,
          ),
        ),
        Row(
          children: List.generate(options.length, (index) {
            bool isSelected = index == selectedIndex;
            Color backgroundColor;
            Color contentColor;
            if (isDarkMode) {
              backgroundColor = isSelected ? primaryDark : Colors.transparent;
              contentColor = AppColors.white;
            } else {
              backgroundColor = isSelected ? primaryLight : AppColors.white;
              contentColor = isSelected ? Colors.white : primaryLight;
            }
            return InkWell(
              onTap: () => onToggle(index),
              child: Container(
                margin: EdgeInsetsDirectional.only(start: index == 0 ? 0 : 10),
                height: 36,
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected ? (isDarkMode ? primaryDark : primaryLight) : strokeColor,
                    width: isDarkMode ? 1.0 : 1.5,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Center(
                    child: isIcon
                        ? Icon(
                            options[index] as IconData,
                            color: contentColor,
                            size: 20,
                          )
                        : Text(
                            options[index] as String,
                            style: TextStyle(
                              color: contentColor,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
