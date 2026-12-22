import 'package:classwork_3/pages/area_of_circle_page.dart';
import 'package:classwork_3/pages/arithmetic_page.dart';
import 'package:classwork_3/pages/simple_interest_page.dart';
import 'package:classwork_3/pages/student_detail_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  List<Widget> lstBottomScreen = [
    const AreaOfCirclePage(),
    const ArithmeticPage(),
    const SimpleInterestPage(),
    const StudentDetailPage()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      backgroundColor: Colors.blueAccent,
      foregroundColor: Colors.white,
        title: const Text("Dashboard Page"),
        centerTitle: true,
      ),

      body: lstBottomScreen[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.circle_outlined
              ),
              label: 'Area'
              ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.calculate
              ),
              label: 'Arithmetic'
              ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.percent
              ),
              label: 'Interest'
              ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person
              ),
              label: 'Student'
              ),
        ],
        backgroundColor: Colors.blueAccent,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}