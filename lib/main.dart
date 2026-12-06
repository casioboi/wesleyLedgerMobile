import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/wesley_ledger_app.dart';

const firebaseOptions = FirebaseOptions(
  apiKey: 'AIzaSyB8nuHDGyqPcOK5GI9q98k32FDb_KIR_yM',
  appId: '1:572127274350:web:691f9193bbbc25704bcd7f',
  messagingSenderId: '572127274350',
  projectId: 'wesleyledger',
  authDomain: 'wesleyledger.firebaseapp.com',
  storageBucket: 'wesleyledger.firebasestorage.app',
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: firebaseOptions);
  runApp(const ProviderScope(child: WesleyLedgerApp()));
}
