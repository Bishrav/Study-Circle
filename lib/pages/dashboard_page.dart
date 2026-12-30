import 'package:material_ui/material_ui.dart';
import 'package:studycircle/widgets/study_widgets.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: studyBackground,
      body: SafeArea(
        child: IndexedStack(
          index: _selectedIndex,
          children: const [
            DashboardHome(),
            _GroupsPage(),
            _SessionsPage(),
            _ProfilePage(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: studyBlue,
        unselectedItemColor: studyMuted,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups_outlined),
            activeIcon: Icon(Icons.groups),
            label: 'Groups',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event_outlined),
            activeIcon: Icon(Icons.event),
            label: 'Sessions',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// Shared Sprint 2 examples keep the dashboard and detail tabs consistent.
const _sessions = [
  (
    title: 'Flutter navigation',
    time: 'Today, 3:00 PM',
    place: 'Lab 2',
    group: 'Flutter Study Circle',
  ),
  (
    title: 'REST API revision',
    time: 'Tomorrow, 10:00 AM',
    place: 'Online',
    group: 'Web API Development',
  ),
];

const _groups = [
  (
    name: 'Flutter Study Circle',
    members: 12,
    subject: 'ST6002CEM · Mobile Application Development',
  ),
  (
    name: 'Web API Development',
    members: 8,
    subject: 'ST6003CEM · Web API Development',
  ),
  (
    name: 'Data Structures',
    members: 15,
    subject: 'Algorithms and problem solving',
  ),
];

class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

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

class _GroupsPage extends StatelessWidget {
  const _GroupsPage();

  @override
  Widget build(BuildContext context) {
    return _TabList(
      title: 'My groups',
      children: [
        for (final group in _groups)
          _DetailCard(
            icon: Icons.groups_outlined,
            title: group.name,
            detail: '${group.subject}\n${group.members} members',
          ),
      ],
    );
  }
}

class _SessionsPage extends StatelessWidget {
  const _SessionsPage();

  @override
  Widget build(BuildContext context) {
    return _TabList(
      title: 'Upcoming sessions',
      children: [
        for (final session in _sessions)
          _DetailCard(
            icon: Icons.event_outlined,
            title: session.title,
            detail: '${session.group}\n${session.time} · ${session.place}',
          ),
      ],
    );
  }
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage();

  @override
  Widget build(BuildContext context) {
    return const _TabList(
      title: 'Student profile',
      children: [
        _DetailCard(
          icon: Icons.person_outline,
          title: 'Asha Rai',
          detail: 'BSc (Hons) Computing · Batch 37A',
        ),
        _DetailCard(
          icon: Icons.school_outlined,
          title: 'Softwarica College of IT and E-commerce',
          detail: 'Coventry University',
        ),
        _DetailCard(
          icon: Icons.menu_book_outlined,
          title: 'Subjects',
          detail: 'Mobile Application Development\nWeb API Development',
        ),
      ],
    );
  }
}

class _TabList extends StatelessWidget {
  const _TabList({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ListView(
      primary: false,
      padding: const EdgeInsets.all(20),
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 16),
        ...children,
      ],
    );
  }
}

class _DetailCard extends StatelessWidget {
  const _DetailCard({
    required this.icon,
    required this.title,
    required this.detail,
  });

  final IconData icon;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      child: ListTile(
        leading: Icon(icon, color: studyBlue),
        title: Text(title),
        subtitle: Text(detail),
      ),
    );
  }
}
