import 'package:flutter/material.dart';
import 'components/notification_component.dart';
import 'components/settings_component.dart';
import 'components/review_feedback_component.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PreviewScreen(),
    );
  }
}

class PreviewScreen extends StatefulWidget {
  const PreviewScreen({super.key});

  @override
  State<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const NotificationComponent(),
      const SettingsComponent(),
      const ReviewFeedbackComponent(),
    ];

    return Scaffold(
      appBar: AppBar(
        // title: const Text("Component Preview"),
      ),
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (value) {
          setState(() => index = value);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: "Notifications",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.rate_review),
            label: "Review",
          ),
        ],
      ),
    );
  }
}
