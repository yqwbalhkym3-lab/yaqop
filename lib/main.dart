import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Yaqoop  alhkeeym Cash',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Arial', // يفضل استخدام Cairo إذا كان متوفراً في مشروعك
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  _MainNavigationScreenState createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 2; // البدء من الصفحة الرئيسية

  // قائمة تخزين المستخدمين المضافين (بيانات مشتركة)
  List<String> usersList = ["يعقوب (المالك)", "شركة العامري"];

  void addNewUser(String name) {
    setState(() {
      usersList.add(name);
    });
  }

  @override
  Widget build(BuildContext context) {
    // ربط الصفحات ببعضها وتمرير البيانات
    final List<Widget> _pages = [
      const SettingsPage(), // أيقونة الإعدادات (0)
      PartnersPage(users: usersList, onAdd: addNewUser), // أيقونة الشركاء (1)
      const HomePage(), // أيقونة الرئيسية (2)
    ];

    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF006967),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "الإعدادات"),
          BottomNavigationBarItem(icon: Icon(Icons.groups), label: "الشركاء"),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
        ],
      ),
    );
  }
}

// --- 1. الصفحة الرئيسية (واجهة الرصيد والخدمات الثابتة) ---
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _showBalance = false;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        children: [
          const SizedBox(height: 50),
          // بطاقة الرصيد الثابتة
          GestureDetector(
            onTap: () => setState(() => _showBalance = !_showBalance),
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF006967), Color(0xFF004D40)],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black26, blurRadius: 8, offset: const Offset(0, 4))
                ],
              ),
              child: Column(
                children: [
                  const Text("إجمالي الرصيد المتوفر",
                      style: TextStyle(color: Colors.white70, fontSize: 16)),
                  const SizedBox(height: 10),
                  Text(
                    _showBalance ? "1,250,000 ريال" : "*******",
                    style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Icon(_showBalance ? Icons.visibility_off : Icons.visibility, color: Colors.white54),
                  const Text("اضغط لعرض الرصيد", style: TextStyle(color: Colors.white38, fontSize: 10)),
                ],
              ),
            ),
          ),

          const SizedBox(height: 15),

          // صف الخدمات الأول (ثابت)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [
                _buildFixedServiceCard(Icons.send_rounded, "تحويل أموال", Colors.blue),
                const SizedBox(width: 15),
                _buildFixedServiceCard(Icons.shopping_bag_rounded, "المشتريات", Colors.orange),
              ],
            ),
          ),

          const SizedBox(height: 15),

          // صف الخدمات الثاني (ثابت)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [
                _buildFixedServiceCard(Icons.account_balance_wallet_rounded, "المدفوعات", Colors.purple),
                const SizedBox(width: 15),
                _buildFixedServiceCard(Icons.history_rounded, "كشف العمليات", Colors.teal),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // بناء مربعات الخدمات
  Widget _buildFixedServiceCard(IconData icon, String label, Color color) {
    return Expanded(
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 2))
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 35, color: color),
            const SizedBox(height: 10),
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
      ),
    );
  }
}

// --- 2. صفحة الشركاء ---
class PartnersPage extends StatefulWidget {
  final List<String> users;
  final Function(String) onAdd;
  const PartnersPage({super.key, required this.users, required this.onAdd});

  @override
  State<PartnersPage> createState() => _PartnersPageState();
}

class _PartnersPageState extends State<PartnersPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("إدارة الشركاء"),
          backgroundColor: const Color(0xFF006967),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.all(15),
          children: [
            Card(
              child: ExpansionTile(
                leading: const Icon(Icons.manage_accounts, color: Colors.blue),
                title: const Text("إدارة الحسابات", style: TextStyle(fontWeight: FontWeight.bold)),
                children: widget.users.map((u) => ListTile(
                  title: Text(u),
                  leading: const Icon(Icons.person_outline),
                )).toList(),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              child: ExpansionTile(
                leading: const Icon(Icons.person_add, color: Colors.green),
                title: const Text("إضافة مستخدم جديد", style: TextStyle(fontWeight: FontWeight.bold)),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _controller,
                            decoration: const InputDecoration(hintText: "اسم المستخدم الجديد..."),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add_circle, color: Color(0xFF006967), size: 35),
                          onPressed: () {
                            if (_controller.text.isNotEmpty) {
                              widget.onAdd(_controller.text);
                              _controller.clear();
                              FocusScope.of(context).unfocus();
                            }
                          },
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 3. صفحة الإعدادات ---
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 50, bottom: 20, left: 20, right: 20),
            color: const Color(0xFF006967),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.qr_code_2, color: Colors.white, size: 55),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: const [
                    Text("يعقوب الحكيم", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    Text("771477876", style: TextStyle(color: Colors.white70, fontSize: 16)),
                    Text("الوكيل: شركة العامري للصرافة", style: TextStyle(color: Colors.white60, fontSize: 11)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                _buildMenuTile(Icons.lock_reset, "تغيير الرمز السري", Colors.teal),
                _buildMenuTile(Icons.language, "تغيير لغة التطبيق", Colors.teal),
                _buildMenuTile(Icons.person_remove, "حذف الحساب", Colors.red),
                const Divider(),
                _buildMenuTile(Icons.share, "مشاركة التطبيق", Colors.blue),
                _buildMenuTile(Icons.logout, "تسجيل الخروج", Colors.orange),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildMenuTile(IconData icon, String title, Color color) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
    );
  }
}