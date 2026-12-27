import 'package:material_ui/material_ui.dart';
import 'package:studycircle/widgets/study_widgets.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: studyBackground,
      body: SafeArea(child: DashboardHome()),
    );
  }
}

class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

  // Sprint 2 sample content. No live account or group data is required.
  static const _sessions = [
    (title: 'Flutter navigation', time: 'Today, 3:00 PM', place: 'Lab 2'),
    (title: 'REST API revision', time: 'Tomorrow, 10:00 AM', place: 'Online'),
  ];

  static const _groups = [
    (name: 'Flutter Study Circle', members: 12),
    (name: 'Web API Development', members: 8),
    (name: 'Data Structures', members: 15),
  ];

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ListView(
      key: const PageStorageKey<String>('dashboard-home'),
      padding: const EdgeInsets.all(20),
      children: [
        const Row(
          children: [
            Icon(Icons.menu_book_outlined, color: studyBlue),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'StudyCircle',
                style: TextStyle(color: studyBlue, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text('Dashboard', style: text.headlineMedium),
        const SizedBox(height: 24),
        Text('Upcoming sessions', style: text.titleLarge),
        const SizedBox(height: 8),
        for (final session in _sessions)
          Card(
            elevation: 0,
            color: Colors.white,
            child: ListTile(
              leading: const Icon(Icons.event_outlined, color: studyBlue),
              title: Text(session.title),
              subtitle: Text('${session.time} · ${session.place}'),
            ),
          ),
        const SizedBox(height: 24),
        Text('My groups', style: text.titleLarge),
        const SizedBox(height: 8),
        for (final group in _groups)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.groups_outlined, color: studyBlue),
            title: Text(group.name),
            subtitle: Text('${group.members} members'),
          ),
      ],
    );
  }
}
