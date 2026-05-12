import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:agenda_nusantara/database_helper.dart';
import 'package:agenda_nusantara/models/task.dart';
import 'package:agenda_nusantara/models/user.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _completedTasks = 0;
  int _pendingTasks = 0;
  List<Task> _tasks = [];
  User? _user;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final tasks = await DatabaseHelper().getTasks();
    final user = await DatabaseHelper().getUser();
    int completed = 0;
    int pending = 0;
    for (var task in tasks) {
      if (task.isCompleted) {
        completed++;
      } else {
        pending++;
      }
    }
    setState(() {
      _tasks = tasks;
      _completedTasks = completed;
      _pendingTasks = pending;
      _user = user;
    });
  }

  String _getFormattedDate() {
    final now = DateTime.now();
    // Use basic Indonesian date format approach since proper locale might need initialization
    List<String> days = ['Minggu', 'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu'];
    List<String> months = ['Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];
    
    String dayName = days[now.weekday % 7];
    String monthName = months[now.month - 1];
    
    return '$dayName, ${now.day} $monthName ${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Beranda', style: TextStyle(fontWeight: FontWeight.w600)),
        backgroundColor: const Color(0xFF43937C),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Halo, ${_user?.username ?? "User"}! 👋',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
            ),
            const SizedBox(height: 4),
            Text(
              _getFormattedDate(),
              style: const TextStyle(fontSize: 14, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 24),

            // Statistics Cards
            Row(
              children: [
                Expanded(
                  child: _buildStatCard('TUGAS SELESAI', '$_completedTasks', const Color(0xFF43937C)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard('BELUM SELESAI', '$_pendingTasks', const Color(0xFFE53935)),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Chart Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'TUGAS SELESAI / HARI [BONUS]',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF64748B)),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 150,
                    child: _buildBarChart(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Navigation Buttons
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.2,
              children: [
                _buildNavButton(
                  context,
                  title: 'Tambah Tugas Penting',
                  icon: Icons.add,
                  color: const Color(0xFFE53935),
                  route: '/add_task_penting',
                ),
                _buildNavButton(
                  context,
                  title: 'Tambah Tugas Biasa',
                  icon: Icons.add,
                  color: const Color(0xFF43937C),
                  route: '/add_task_biasa',
                ),
                _buildNavButton(
                  context,
                  title: 'Daftar Tugas',
                  icon: Icons.list,
                  color: const Color(0xFF3B82F6),
                  route: '/task_list',
                ),
                _buildNavButton(
                  context,
                  title: 'Pengaturan',
                  icon: Icons.settings,
                  color: const Color(0xFF64748B),
                  route: '/settings',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF64748B))),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: valueColor)),
        ],
      ),
    );
  }

  Widget _buildBarChart() {
    // A simplified bar chart to match the UI mockup
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: 10,
        barTouchData: BarTouchData(enabled: false),
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                const style = TextStyle(color: Color(0xFF94A3B8), fontSize: 10);
                String text;
                switch (value.toInt()) {
                  case 0: text = 'Sen'; break;
                  case 1: text = 'Sel'; break;
                  case 2: text = 'Rab'; break;
                  case 3: text = 'Kam'; break;
                  case 4: text = 'Jum'; break;
                  case 5: text = 'Sab'; break;
                  case 6: text = 'Min'; break;
                  default: text = ''; break;
                }
                return SideTitleWidget(meta: meta, child: Text(text, style: style));
              },
            ),
          ),
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        barGroups: [
          BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 3, color: const Color(0xFF43937C), width: 24, borderRadius: const BorderRadius.vertical(top: Radius.circular(4)))]),
          BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 6, color: const Color(0xFF43937C), width: 24, borderRadius: const BorderRadius.vertical(top: Radius.circular(4)))]),
          BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 5, color: const Color(0xFF43937C), width: 24, borderRadius: const BorderRadius.vertical(top: Radius.circular(4)))]),
          BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 8, color: const Color(0xFF43937C), width: 24, borderRadius: const BorderRadius.vertical(top: Radius.circular(4)))]),
          BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 5, color: const Color(0xFF43937C), width: 24, borderRadius: const BorderRadius.vertical(top: Radius.circular(4)))]),
          BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 9, color: const Color(0xFF43937C), width: 24, borderRadius: const BorderRadius.vertical(top: Radius.circular(4)))]),
          BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 6, color: const Color(0xFF43937C), width: 24, borderRadius: const BorderRadius.vertical(top: Radius.circular(4)))]),
        ],
      ),
    );
  }

  Widget _buildNavButton(BuildContext context, {required String title, required IconData icon, required Color color, required String route}) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, route).then((_) {
          _loadData();
        });
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
            ),
          ],
        ),
      ),
    );
  }
}
