import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_images.dart';
import 'package:evently/core/app_translations.dart';
import 'package:evently/core/firebase_utils.dart';
import 'package:evently/models/event.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AddEventScreen extends StatefulWidget {
  static const String routeName = 'add_event';

  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  int _selectedCategoryIndex = 0;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  
  bool _showDateError = false;
  bool _showTimeError = false;

  final List<Map<String, dynamic>> _categories = [
    {'name': 'book_club', 'icon': Icons.menu_book_outlined, 'image_light': AppImages.bookClubWhite, 'image_dark': AppImages.bookClubDark},
    {'name': 'sport', 'icon': Icons.directions_bike, 'image_light': AppImages.sportWhite, 'image_dark': AppImages.sportDark},
    {'name': 'birthday', 'icon': Icons.cake_outlined, 'image_light': AppImages.birthdayWhite, 'image_dark': AppImages.birthdayDark},
    {'name': 'meeting', 'icon': Icons.groups_outlined, 'image_light': AppImages.meetingWhite, 'image_dark': AppImages.meetingDark},
    {'name': 'exhibition', 'icon': Icons.palette_outlined, 'image_light': AppImages.exhibitionWhite, 'image_dark': AppImages.exhibitionDark},
  ];

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;
    String langCode = Localizations.localeOf(context).languageCode;
    var t = AppTranslations.translations[langCode]!;

    Color primaryColor = isDarkMode ? AppColors.primaryDark : AppColors.primary;
    Color textColor = isDarkMode ? AppColors.white : AppColors.mainText;
    Color hintColor = isDarkMode ? AppColors.secondaryTextDark : AppColors.secondaryText;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          t['add_event'] ?? 'Add event',
          style: TextStyle(
            color: isDarkMode ? AppColors.white : AppColors.mainText,
            fontSize: 18,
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
                  color: isDarkMode ? AppColors.inputs : AppColors.white,
                  border: Border.all(
                    color: isDarkMode ? AppColors.strokeDark : AppColors.stroke,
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
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDarkMode ? AppColors.strokeDark : AppColors.stroke,
                    width: 1,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    isDarkMode 
                      ? _categories[_selectedCategoryIndex]['image_dark'] 
                      : _categories[_selectedCategoryIndex]['image_light'],
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    bool isSelected = _selectedCategoryIndex == index;
                    Color backgroundColor;
                    Color iconColor;
                    Color itemTextColor;
                    Color currentBorderColor;

                    if (isDarkMode) {
                      backgroundColor = isSelected ? AppColors.primaryDark : Colors.transparent;
                      iconColor = isSelected ? Colors.white : AppColors.primaryDark;
                      itemTextColor = Colors.white;
                      currentBorderColor = AppColors.primaryDark;
                    } else {
                      backgroundColor = isSelected ? AppColors.primary : Colors.white;
                      iconColor = isSelected ? Colors.white : AppColors.primary;
                      itemTextColor = isSelected ? Colors.white : AppColors.mainText;
                      currentBorderColor = isSelected ? AppColors.primary : AppColors.stroke;
                    }

                    return GestureDetector(
                      onTap: () => setState(() => _selectedCategoryIndex = index),
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: currentBorderColor, width: 1.0),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              _categories[index]['icon'],
                              color: iconColor,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              t[_categories[index]['name']] ?? _categories[index]['name'],
                              style: TextStyle(
                                color: itemTextColor,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),

              Text(
                t['title'] ?? 'Title',
                style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _titleController,
                style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter event title';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: isDarkMode ? AppColors.inputs : AppColors.white,
                  hintText: t['event_title_hint'] ?? 'Event Title',
                  hintStyle: TextStyle(color: hintColor),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: isDarkMode ? AppColors.strokeDark : AppColors.stroke),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: isDarkMode ? AppColors.strokeDark : AppColors.stroke),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Colors.red),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Colors.red),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                t['description'] ?? 'Description',
                style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _descriptionController,
                maxLines: 4,
                style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter event description';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: isDarkMode ? AppColors.inputs : AppColors.white,
                  hintText: t['event_desc_hint'] ?? 'Event Description..',
                  hintStyle: TextStyle(color: hintColor),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: isDarkMode ? AppColors.strokeDark : AppColors.stroke),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: isDarkMode ? AppColors.strokeDark : AppColors.stroke),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Colors.red),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Colors.red),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _buildDateTimeRow(
                icon: Icons.calendar_month_outlined,
                label: t['event_date'] ?? 'Event Date',
                actionLabel: _selectedDate == null 
                    ? (t['choose_date'] ?? 'Choose date') 
                    : DateFormat('dd/MM/yyyy').format(_selectedDate!),
                primaryColor: primaryColor,
                textColor: textColor,
                onTap: _pickDate,
                showError: _showDateError,
                errorText: 'please choose date',
              ),
              const SizedBox(height: 8),
              _buildDateTimeRow(
                icon: Icons.access_time_outlined,
                label: t['event_time'] ?? 'Event Time',
                actionLabel: _selectedTime == null 
                    ? (t['choose_time'] ?? 'Choose time') 
                    : _selectedTime!.format(context),
                primaryColor: primaryColor,
                textColor: textColor,
                onTap: _pickTime,
                showError: _showTimeError,
                errorText: 'please choose time',
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _addEvent,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(
                    t['add_event'] ?? 'Add event',
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  void _addEvent() async {
    setState(() {
      _showDateError = _selectedDate == null;
      _showTimeError = _selectedTime == null;
    });

    if (_formKey.currentState?.validate() ?? false) {
      if (_selectedDate == null || _selectedTime == null) {
        return;
      }

      var event = Event(
        eventName: _categories[_selectedCategoryIndex]['name'],
        eventImage: isDarkMode() 
            ? _categories[_selectedCategoryIndex]['image_dark'] 
            : _categories[_selectedCategoryIndex]['image_light'],
        eventTitle: _titleController.text,
        eventDescription: _descriptionController.text,
        eventDate: _selectedDate!,
        eventTime: _selectedTime!.format(context),
      );

      try {
        await FirebaseUtils.addEventToFireStore(event);
        if (mounted) {
          Navigator.pop(context);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error adding event: $e')),
          );
        }
      }
    }
  }

  bool isDarkMode() {
    return Theme.of(context).brightness == Brightness.dark;
  }

  void _pickDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) {
      setState(() {
        _selectedDate = date;
        _showDateError = false;
      });
    }
  }

  void _pickTime() async {
    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time != null) {
      setState(() {
        _selectedTime = time;
        _showTimeError = false;
      });
    }
  }

  Widget _buildDateTimeRow({
    required IconData icon,
    required String label,
    required String actionLabel,
    required Color primaryColor,
    required Color textColor,
    required VoidCallback onTap,
    bool showError = false,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: primaryColor),
            const SizedBox(width: 8),
            Text(label, style: TextStyle(color: textColor, fontSize: 16, fontWeight: FontWeight.w500)),
            const Spacer(),
            TextButton(
              onPressed: onTap,
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                actionLabel,
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  decoration: TextDecoration.underline,
                  decorationColor: primaryColor,
                ),
              ),
            ),
          ],
        ),
        if (showError) ...[
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 4),
            child: Text(
              errorText ?? '',
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
        ]
      ],
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
