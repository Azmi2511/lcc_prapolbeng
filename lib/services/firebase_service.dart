import 'package:firebase_database/firebase_database.dart';

class FirebaseService {

  static final FirebaseDatabase database =
      FirebaseDatabase.instance;

  // ROOT
  static final DatabaseReference root =
      database.ref();

  // TABLES
  static final DatabaseReference teamsRef =
      root.child('teams');

  static final DatabaseReference buzzerRef =
      root.child('buzzer');

  static final DatabaseReference judgesRef =
      root.child('judges');

  static final DatabaseReference timerRef =
      root.child('timer');

  static final DatabaseReference settingsRef =
      root.child('settings');

  static final DatabaseReference roundsRef =
      root.child('rounds');

  static final DatabaseReference historyRef =
      root.child('history');

  static final DatabaseReference questionsRef =
      root.child('questions');

}