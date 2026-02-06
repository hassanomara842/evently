class Event {
  static const String collectionName = 'Events';

  String id;
  String userId;
  String eventName;
  String eventImage;
  String eventTitle;
  String eventDescription;
  DateTime eventDate;
  String eventTime;
  bool isFavorite;

  Event({
    this.id = '',
    this.userId = '',
    required this.eventName,
    required this.eventImage,
    required this.eventTitle,
    required this.eventDescription,
    required this.eventDate,
    required this.eventTime,
    this.isFavorite = false,
  });

  Event.fromFireStore(Map<String, dynamic> data)
      : this(
          id: data['id'],
          userId: data['user_Id'] ?? '',
          eventName: data['event_Name'],
          eventImage: data['event_Image'],
          eventTitle: data['event_Title'],
          eventDescription: data['event_Description'],
          eventDate: DateTime.fromMicrosecondsSinceEpoch(data['event_Date']),
          eventTime: data['event_Time'],
          isFavorite: data['is_Favorite'],
        );

  Map<String, dynamic> toFireStore() {
    return {
      'id': id,
      'user_Id': userId,
      'event_Name': eventName,
      'event_Image': eventImage,
      'event_Title': eventTitle,
      'event_Description': eventDescription,
      'event_Date': eventDate.microsecondsSinceEpoch,
      'event_Time': eventTime,
      'is_Favorite': isFavorite,
    };
  }
}
