import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const DigiHealthApp());
}

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_,__) => const WelcomeScreen()),
    GoRoute(path: '/login', builder: (_,__) => const LoginScreen()),
    GoRoute(path: '/home', builder: (_,__) => const HomeShell()),
  ],
);

class DigiHealthApp extends StatelessWidget {
  const DigiHealthApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'DigiHealth',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF0A6F80),
        textTheme: GoogleFonts.plusJakartaSansTextTheme(),
      ),
      routerConfig: _router,
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(
              width: 120, height: 120,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [cs.primary, cs.secondary]),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Icon(Icons.favorite, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 32),
            Text('DigiHealth', style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text('Connected care, made simple', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: cs.onSurfaceVariant)),
            const SizedBox(height: 48),
            FilledButton.icon(
              onPressed: () => context.go('/login'),
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Get Started'),
              style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16)),
            ),
            const SizedBox(height: 16),
            TextButton(onPressed: () => context.go('/login'), child: const Text('Already have an account? Sign in')),
          ]),
        ),
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _obscure = true;
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: Padding(padding: const EdgeInsets.all(24), child: Form(key: _formKey, child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Welcome Back', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 32),
          TextFormField(controller: _email, decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email)), validator: (v) => v!.contains('@') ? null : 'Enter valid email'),
          const SizedBox(height: 16),
          TextFormField(controller: _pass, obscureText: _obscure, decoration: InputDecoration(labelText: 'Password', prefixIcon: const Icon(Icons.lock), suffixIcon: IconButton(icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off), onPressed: () => setState(() => _obscure = !_obscure))), validator: (v) => v!.length >= 6 ? null : 'Min 6 chars'),
          const SizedBox(height: 24),
          FilledButton(onPressed: () { if(_formKey.currentState!.validate()) context.go('/home'); }, child: const Text('Sign In')),
          TextButton(onPressed: () {}, child: const Text('Forgot Password?')),
        ],
      ))),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override State<HomeShell> createState() => _HomeShellState();
}
class _HomeShellState extends State<HomeShell> {
  int _index = 0;
  final _pages = const [DashboardPage(), DoctorsPage(), AppointmentsPage(), ProfilePage()];
  @override Widget build(BuildContext context) {
    return Scaffold(
      drawer: _Sidebar(onTap: (i) { Navigator.pop(context); setState(() => _index = i); }),
      body: _pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.medical_services_outlined), selectedIcon: Icon(Icons.medical_services), label: 'Doctors'),
          NavigationDestination(icon: Icon(Icons.calendar_month_outlined), selectedIcon: Icon(Icons.calendar_month), label: 'Appointments'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      floatingActionButton: _index == 0 ? FloatingActionButton.extended(
        onPressed: () {}, icon: const Icon(Icons.emergency), label: const Text('Emergency'),
        backgroundColor: Theme.of(context).colorScheme.error,
      ) : null,
    );
  }
}

class _Sidebar extends StatelessWidget {
  final ValueChanged<int> onTap;
  const _Sidebar({required this.onTap});
  @override Widget build(BuildContext context) {
    return Drawer(child: ListView(padding: EdgeInsets.zero, children: [
      DrawerHeader(decoration: BoxDecoration(gradient: LinearGradient(colors: [Theme.of(context).colorScheme.primary, Theme.of(context).colorScheme.secondary])), child: const Text('DigiHealth', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w700))),
      ListTile(leading: const Icon(Icons.dashboard), title: const Text('Dashboard'), onTap: () => onTap(0)),
      ListTile(leading: const Icon(Icons.medical_services), title: const Text('Find Doctors'), onTap: () => onTap(1)),
      ListTile(leading: const Icon(Icons.calendar_month), title: const Text('Appointments'), onTap: () => onTap(2)),
      ListTile(leading: const Icon(Icons.medication), title: const Text('Prescriptions'), onTap: () => onTap(3)),
      ListTile(leading: const Icon(Icons.local_hospital), title: const Text('Emergency'), onTap: () {}),
      const Divider(),
      ListTile(leading: const Icon(Icons.settings), title: const Text('Settings'), onTap: () => onTap(4)),
      ListTile(leading: const Icon(Icons.logout, color: Colors.red), title: const Text('Sign Out', style: TextStyle(color: Colors.red)), onTap: () => context.go('/login')),
    ]));
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
  @override Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(appBar: AppBar(title: const Text('Dashboard'), actions: [Builder(builder: (c) => IconButton(icon: const Icon(Icons.menu), onPressed: () => Scaffold.of(c).openDrawer()))]), body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Quick Actions', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 16),
      GridView.count(crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.1, children: [
        _ActionCard(icon: Icons.medical_services, label: 'Find Doctor', color: cs.primary, onTap: () {}),
        _ActionCard(icon: Icons.calendar_month, label: 'Book Appointment', color: cs.secondary, onTap: () {}),
        _ActionCard(icon: Icons.medication, label: 'Prescriptions', color: Colors.green, onTap: () {}),
        _ActionCard(icon: Icons.favorite, label: 'Health Record', color: cs.error, onTap: () {}),
      ]),
      const SizedBox(height: 24),
      Text('Upcoming', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 12),
      Card(child: ListTile(leading: CircleAvatar(backgroundColor: cs.primaryContainer, child: Icon(Icons.calendar_month, color: cs.onPrimaryContainer)), title: const Text('No appointments'), subtitle: const Text('Book your first consultation'), trailing: FilledButton(onPressed: () {}, child: const Text('Book')))),
    ])));
  }
}

class _ActionCard extends StatelessWidget { final IconData icon; final String label; final Color color; final VoidCallback onTap; const _ActionCard({required this.icon, required this.label, required this.color, required this.onTap}); @override Widget build(BuildContext context) => Card(child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(16), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Container(width: 56, height: 56, decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(16)), child: Icon(icon, color: color, size: 28)), const SizedBox(height: 12), Text(label, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600), textAlign: TextAlign.center)])); }

class DoctorsPage extends StatelessWidget { const DoctorsPage({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Doctors'), actions: [Builder(builder: (c) => IconButton(icon: const Icon(Icons.menu), onPressed: () => Scaffold.of(c).openDrawer()))]), body: ListView(padding: const EdgeInsets.all(16), children: [ _DoctorCard(name: 'Dr. Hanna Alemu', specialty: 'Cardiology', rating: 4.9, fee: 500), _DoctorCard(name: 'Dr. Samuel Tekle', specialty: 'Dermatology', rating: 4.8, fee: 400), _DoctorCard(name: 'Dr. Meron Bekele', specialty: 'Pediatrics', rating: 4.9, fee: 450), ])); }

class _DoctorCard extends StatelessWidget { final String name, specialty; final double rating, fee; const _DoctorCard({required this.name, required this.specialty, required this.rating, required this.fee}); @override Widget build(BuildContext context) => Card(margin: const EdgeInsets.only(bottom: 16), child: ListTile(leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: Text(name.split(' ').map((e)=>e[0]).take(2).join())), title: Text(name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)), subtitle: Text(specialty), trailing: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.end, children: [Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.star, size: 16, color: Colors.amber), Text(rating.toString())]), Text('ETB $fee', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700))]))); }

class AppointmentsPage extends StatelessWidget { const AppointmentsPage({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Appointments'), actions: [Builder(builder: (c) => IconButton(icon: const Icon(Icons.menu), onPressed: () => Scaffold.of(c).openDrawer()))]), body: const Center(child: Text('Appointments - Coming Soon'))); }

class ProfilePage extends StatelessWidget { const ProfilePage({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Profile'), actions: [Builder(builder: (c) => IconButton(icon: const Icon(Icons.menu), onPressed: () => Scaffold.of(c).openDrawer()))]), body: ListView(padding: const EdgeInsets.all(16), children: [ CircleAvatar(radius: 48, backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: Text('User', style: TextStyle(color: Theme.of(context).colorScheme.onPrimaryContainer, fontSize: 24))), const SizedBox(height: 16), Text('Patient Name', style: Theme.of(context).textTheme.headlineSmall, textAlign: TextAlign.center), Text('patient@email.com', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)), const SizedBox(height: 24), Card(child: Column(children: [ ListTile(leading: const Icon(Icons.person), title: const Text('Edit Profile')), ListTile(leading: const Icon(Icons.lock), title: const Text('Change Password')), ListTile(leading: const Icon(Icons.palette), title: const Text('Theme & Palette')), ListTile(leading: const Icon(Icons.language), title: const Text('Language')), ListTile(leading: const Icon(Icons.logout, color: Colors.red), title: const Text('Sign Out', style: TextStyle(color: Colors.red)), onTap: () => context.go('/login')), ]))])); }