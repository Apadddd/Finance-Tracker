import 'package:flutter/material.dart';
import 'pages/dashboard_page.dart';
import 'pages/transaction_page.dart';
import 'pages/budget_page.dart';
import 'pages/summary_page.dart';
import 'pages/login_page.dart';
import 'pages/user_profile_page.dart';
import 'data/transaction_data.dart';
import 'data/auth_data.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadTransactions();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF0F1419),
        scaffoldBackgroundColor: const Color(0xFF0F1419),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A1F2E),
          foregroundColor: Color(0xFF00D9FF),
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF1A1F2E),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF00D9FF), width: 1.5),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF2A3142), width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF00D9FF), width: 2),
          ),
          labelStyle: const TextStyle(color: Color(0xFF00D9FF)),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF00D9FF),
          foregroundColor: Color(0xFF0F1419),
        ),
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});
  
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;
  bool _isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  void _checkLoginStatus() {
    setState(() {
      _isLoggedIn = isLoggedIn();
    });
  }

  void _handleLogin(bool loggedIn) {
    setState(() {
      _isLoggedIn = loggedIn;
    });
  }

  void _handleLogout() {
    logout();
    setState(() {
      _isLoggedIn = false;
      _currentIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Tampilkan login page jika belum login
    if (!_isLoggedIn) {
      return LoginPage(onLoginStatusChanged: _handleLogin);
    }

    // Definisikan pages di dalam build agar bisa akses _handleLogout
    final List<Widget> pages = [
      DashboardPage(),
      TransactionPage(),
      BudgetPage(),
      SummaryPage(),
      UserProfilePage(onLogout: _handleLogout),
    ];

    final primaryColor = const Color(0xFF00D9FF);
    final bgColor = const Color(0xFF1A1F2E);
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Halo, ${currentUser?.username ?? 'User'}!'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: _handleLogout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: bgColor,
          border: const Border(
            top: BorderSide(
              color: Color(0xFF00D9FF),
              width: 0.5,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: primaryColor.withOpacity(0.1),
              blurRadius: 10,
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          currentIndex: _currentIndex,
          selectedItemColor: primaryColor,
          unselectedItemColor: const Color(0xFF6B7280),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_rounded),
              label: 'Overview',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.receipt_long_rounded), label: 'Transaksi'),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_balance_wallet_rounded),
              label: 'Budgets',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.analytics_rounded),
              label: 'Summary',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: 'Profil',
            ),
          ],
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
        ),
      ),
    );
  }
}
