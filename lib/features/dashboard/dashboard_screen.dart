import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/widgets/mp_widgets.dart';
import 'dashboard_controller.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(DashboardController());
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              sliver: SliverList(delegate: SliverChildListDelegate([
                Row(children: [
                  Container(width: 46, height: 46,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [MP.purple, MP.purple2]),
                      borderRadius: BorderRadius.circular(16)),
                    child: const Icon(Icons.psychology_alt_rounded, color: Colors.white, size: 27)),
                  const SizedBox(width: 11),
                  const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('MindPal', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
                    Text('Your mindful scrolling companion', style: TextStyle(fontSize: 10, color: MP.muted)),
                  ])),
                  IconButton(
                    tooltip: 'All screens',
                    onPressed: () => Get.toNamed('/all-screens'),
                    icon: const Icon(Icons.grid_view_rounded, color: MP.ink)),
                  IconButton(
                    onPressed: () => Get.toNamed('/notification-settings'),
                    icon: const Icon(Icons.notifications_none_rounded, color: MP.ink)),
                  GestureDetector(
                    onTap: () => Get.toNamed('/user-profile'),
                    child: const CircleAvatar(
                      radius: 19, backgroundColor: MP.lavender,
                      child: Icon(Icons.person_rounded, color: MP.purple)),
                  ),
                ]),
                const SizedBox(height: 24),
                Row(children: [
                  const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Good morning, Aman 👋', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                    SizedBox(height: 3),
                    Text('Make today a little more intentional.', style: TextStyle(fontSize: 12, color: MP.muted)),
                  ])),
                  const Pill('✦ PRO'),
                ]),
                const SizedBox(height: 18),
                Obx(() => c.showDemoNotice.value ? Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(color: const Color(0xFFFFF7E8), borderRadius: BorderRadius.circular(14)),
                  child: Row(children: [
                    const Icon(Icons.info_outline_rounded, color: Color(0xFFB7791F), size: 17),
                    const SizedBox(width: 8),
                    const Expanded(child: Text('Preview mode · Usage values are sample data', style: TextStyle(fontSize: 10, color: Color(0xFF8A5A12)))),
                    InkWell(onTap: c.dismissDemoNotice, child: const Icon(Icons.close, size: 16, color: MP.muted)),
                  ]),
                ) : const SizedBox.shrink()),
                const SizedBox(height: 18),
                _heroCard(),
                const SizedBox(height: 20),
                const SectionTitle('Your daily overview', action: 'See details'),
                Row(children: const [
                  Expanded(child: MetricTile(title: 'Reels watched', value: '48', subtitle: '↓ 12% vs yesterday', icon: Icons.smart_display_rounded)),
                  SizedBox(width: 12),
                  Expanded(child: MetricTile(title: 'Screen time', value: '1h 24m', subtitle: 'Within your goal', icon: Icons.timelapse_rounded, tint: Color(0xFFE8F8F0))),
                ]),
                const SizedBox(height: 20),
                const SectionTitle('Daily reels goal'),
                MPCard(child: Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [
                    Text('48 of 80 reels', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                    Pill('60%'),
                  ]),
                  const SizedBox(height: 13),
                  ClipRRect(borderRadius: BorderRadius.circular(20), child: const LinearProgressIndicator(
                    value: .60, minHeight: 11, backgroundColor: MP.lavender, color: MP.purple)),
                  const SizedBox(height: 10),
                  const Row(children: [
                    Icon(Icons.flag_rounded, size: 15, color: MP.purple),
                    SizedBox(width: 6),
                    Text('32 reels left for today', style: TextStyle(fontSize: 11, color: MP.muted)),
                  ]),
                ])),
                const SizedBox(height: 20),
                const SectionTitle('Your brain check-in', action: 'View insights'),
                MPCard(
                  color: const Color(0xFFF4EEFF),
                  child: Row(children: [
                    Container(width: 82, height: 82,
                      decoration: BoxDecoration(
                        gradient: const RadialGradient(colors: [Color(0xFFD9C7FF), Color(0xFFB18AF8)]),
                        borderRadius: BorderRadius.circular(26)),
                      child: const Center(child: Text('🧠', style: TextStyle(fontSize: 47))),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Looking good!', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                      SizedBox(height: 4),
                      Text('Your scrolling balance is healthy today.', style: TextStyle(fontSize: 11, color: MP.muted)),
                      SizedBox(height: 8),
                      Pill('GOOD · 82/100', color: Color(0xFFDDF8E9)),
                    ])),
                    const Icon(Icons.chevron_right_rounded, color: MP.purple),
                  ]),
                  onTap: () => Get.toNamed('/brain-health'),
                ),
                const SizedBox(height: 20),
                const SectionTitle('App-wise activity'),
                ...[
                  _appRow('Instagram Reels', '24 reels', Icons.camera_alt_rounded, const Color(0xFFFFE8F1), .50),
                  _appRow('YouTube Shorts', '16 reels', Icons.play_circle_fill_rounded, const Color(0xFFFFE8E8), .34),
                  _appRow('Facebook Reels', '6 reels', Icons.facebook_rounded, const Color(0xFFE7F0FF), .13),
                  _appRow('Snapchat Spotlight', '2 reels', Icons.flash_on_rounded, const Color(0xFFFFF8D9), .05),
                ],
                const SizedBox(height: 12),
                const SectionTitle('This week', action: 'Full statistics'),
                MPCard(child: SizedBox(height: 165, child: BarChart(BarChartData(
                  maxY: 100, minY: 0, borderData: FlBorderData(show: false),
                  gridData: FlGridData(show: true, drawVerticalLine: false,
                    getDrawingHorizontalLine: (_) => const FlLine(color: MP.line, strokeWidth: 1)),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true,
                      getTitlesWidget: (v, meta) => Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(['M','T','W','T','F','S','S'][v.toInt().clamp(0,6)],
                          style: const TextStyle(fontSize: 10, color: MP.muted))))),
                  ),
                  barGroups: [42,65,51,78,48,35,22].asMap().entries.map((e) =>
                    BarChartGroupData(x: e.key, barRods: [BarChartRodData(
                      toY: e.value.toDouble(), width: 15, borderRadius: BorderRadius.circular(7),
                      color: e.key == 4 ? MP.purple : MP.purple2.withOpacity(.55))])).toList(),
                )))),
                const SizedBox(height: 20),
                const SectionTitle('Quick actions'),
                GridView.count(
                  crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 2.5,
                  children: [
                    _quick('Statistics', Icons.insights_rounded, '/weekly-statistics'),
                    _quick('Daily limit', Icons.flag_rounded, '/daily-limit-setup'),
                    _quick('Scroll battle', Icons.sports_martial_arts_rounded, '/scroll-battle'),
                    _quick('Block reels', Icons.shield_rounded, '/reels-blocker'),
                  ],
                ),
              ])),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: MP.line))),
        child: SafeArea(child: Obx(() => NavigationBar(
          height: 66, backgroundColor: Colors.white, elevation: 0,
          selectedIndex: c.selectedTab.value,
          onDestinationSelected: c.selectTab,
          indicatorColor: MP.lavender,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.bar_chart_rounded), label: 'Stats'),
            NavigationDestination(icon: Icon(Icons.sports_martial_arts_rounded), label: 'Battle'),
            NavigationDestination(icon: Icon(Icons.person_rounded), label: 'Profile'),
          ],
        ))),
      ),
    );
  }

  Widget _heroCard() => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(26),
      gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
        colors: [Color(0xFF7543E8), Color(0xFF4C20B9)]),
      boxShadow: [BoxShadow(color: MP.purple.withOpacity(.24), blurRadius: 22, offset: const Offset(0, 10))],
    ),
    child: Row(children: [
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
        Text('A mindful day starts here', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
        SizedBox(height: 7),
        Text('Small breaks. Better balance.\\nMore time for what matters.', style: TextStyle(color: Colors.white70, fontSize: 11, height: 1.5)),
        SizedBox(height: 14),
        Text('EXPLORE BRAIN HEALTH  →', style: TextStyle(color: Colors.white, fontSize: 9, letterSpacing: .6, fontWeight: FontWeight.w800)),
      ])),
      const SizedBox(width: 8),
      Container(width: 104, height: 112,
        decoration: BoxDecoration(color: Colors.white.withOpacity(.13), borderRadius: BorderRadius.circular(28)),
        child: const Center(child: Text('🧠', style: TextStyle(fontSize: 68))),
      ),
    ]),
  );

  Widget _appRow(String name, String count, IconData icon, Color bg, double value) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: MPCard(padding: const EdgeInsets.all(13), child: Row(children: [
      Container(width: 38, height: 38, decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, size: 20, color: MP.ink)),
      const SizedBox(width: 11),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        ClipRRect(borderRadius: BorderRadius.circular(10), child: LinearProgressIndicator(
          value: value, minHeight: 5, backgroundColor: MP.lavender, color: MP.purple2)),
      ])),
      const SizedBox(width: 10),
      Text(count, style: const TextStyle(fontSize: 11, color: MP.muted, fontWeight: FontWeight.w600)),
    ])),
  );

  Widget _quick(String title, IconData icon, String route) => InkWell(
    borderRadius: BorderRadius.circular(17),
    onTap: () => Get.toNamed(route),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 13),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17),
        border: Border.all(color: MP.line)),
      child: Row(children: [
        Container(width: 34, height: 34, decoration: BoxDecoration(color: MP.lavender, borderRadius: BorderRadius.circular(11)),
          child: Icon(icon, color: MP.purple, size: 18)),
        const SizedBox(width: 9),
        Expanded(child: Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700))),
        const Icon(Icons.arrow_forward_ios_rounded, size: 12, color: MP.muted),
      ]),
    ),
  );
}
