import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_translations.dart';
import 'package:evently/core/firebase_utils.dart';
import 'package:evently/models/event.dart';
import 'package:evently/ui/home/edit_event/edit_event_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EventDetailsScreen extends StatelessWidget {
  static const String routeName = 'event_details';

  const EventDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;
    String langCode = Localizations.localeOf(context).languageCode;
    var t = AppTranslations.translations[langCode]!;

    final event = ModalRoute.of(context)!.settings.arguments as Event;

    Color primaryColor = isDarkMode ? AppColors.primaryDark : AppColors.primary;
    Color textColor = isDarkMode ? AppColors.white : AppColors.mainText;
    Color strokeColor = isDarkMode ? AppColors.strokeDark : AppColors.stroke;
    Color cardBgColor = isDarkMode ? Colors.transparent : AppColors.white;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          t['event_details'] ?? 'Event details',
          style: TextStyle(
            color: isDarkMode ? AppColors.white : AppColors.primary,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        leadingWidth: 70,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Center(
            child: InkWell(
              onTap: () => Navigator.pop(context),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isDarkMode ? AppColors.backgroundDark : AppColors.white,
                  border: Border.all(
                    color: strokeColor,
                    width: 1,
                  ),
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
        ),
        actions: [
          Center(
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  EditEventScreen.routeName,
                  arguments: event,
                );
              },
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isDarkMode ? AppColors.backgroundDark : AppColors.white,
                  border: Border.all(
                    color: strokeColor,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.edit_outlined,
                  color: isDarkMode ? AppColors.white : AppColors.primary,
                  size: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Center(
            child: InkWell(
              onTap: () {
                _showDeleteDialog(context, event.id);
              },
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isDarkMode ? AppColors.backgroundDark : AppColors.white,
                  border: Border.all(
                    color: strokeColor,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.delete_outline,
                  color: Colors.red,
                  size: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: strokeColor,
                  width: 1,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  event.eventImage,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.fill,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              event.eventTitle,
              style: TextStyle(
                color: textColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: cardBgColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: strokeColor,
                  width: 1.0,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isDarkMode ? AppColors.backgroundDark : AppColors.background,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: strokeColor,
                        width: 1.0,
                      ),
                    ),
                    child: Icon(Icons.calendar_month_outlined, color: primaryColor, size: 28),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DateFormat('dd MMMM').format(event.eventDate),
                          style: TextStyle(
                            color: primaryColor,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          event.eventTime,
                          style: TextStyle(
                            color: isDarkMode ? Colors.white : AppColors.mainText,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              t['description'] ?? 'Description',
              style: TextStyle(
                color: textColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardBgColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: strokeColor,
                  width: 1.0,
                ),
              ),
              child: Text(
                event.eventDescription,
                style: TextStyle(
                  color: textColor,
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, String eventId) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Event'),
          content: const Text('Are you sure you want to delete this event?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                await FirebaseUtils.deleteEventFromFireStore(eventId);
                if (context.mounted) {
                  Navigator.pop(context);
                  Navigator.pop(context);
                }
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
