import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/event.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseUtils {
  static CollectionReference<Event> getEventCollection() {
    return FirebaseFirestore.instance
        .collection(Event.collectionName)
        .withConverter<Event>(
          fromFirestore: (snapshot, _) => Event.fromFireStore(snapshot.data()!),
          toFirestore: (event, options) => event.toFireStore(),
        );
  }

  static Future<void> addEventToFireStore(Event event) {
    var collection = getEventCollection();
    var docRef = collection.doc();
    event.id = docRef.id;
    event.userId = FirebaseAuth.instance.currentUser?.uid ?? '';
    return docRef.set(event);
  }

  static Future<void> deleteEventFromFireStore(String eventId) {
    return getEventCollection().doc(eventId).delete();
  }

  static Future<void> toggleFavorite(Event event) {
    var collection = getEventCollection();
    return collection.doc(event.id).update({
      'is_Favorite': !event.isFavorite,
    });
  }

  static Future<UserCredential> register(String email, String password, String name) async {
    var credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await credential.user?.updateDisplayName(name);
    return credential;
  }

  static Future<UserCredential> login(String email, String password) async {
    return await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  static Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
  }
}
