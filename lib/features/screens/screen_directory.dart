import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import 'screen_catalog.dart';

class ScreenDirectoryScreen extends StatelessWidget {
  const ScreenDirectoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final groups = <String, List<ScreenItem>>{};
    for (final item in ScreenCatalog.items) {
      groups.putIfAbsent(item.group, () => []).add(item);
    }
    return Scaffold(
      appBar: AppBar(title: const Text('All MindPal screens')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
        children: [
          const Text('Explore all 45 UI screens', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 5),
          const Text('Open any screen to preview its layout and interactions.', style: TextStyle(fontSize: 11, color: MP.muted)),
          const SizedBox(height: 18),
          for (final entry in groups.entries) ...[
            Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 10),
              child: Text(entry.key, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: MP.purple)),
            ),
            ...entry.value.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                child: ListTile(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15), side: const BorderSide(color: MP.line)),
                  leading: Container(
                    width: 38, height: 38,
                    decoration: BoxDecoration(color: MP.lavender, borderRadius: BorderRadius.circular(12)),
                    child: Icon(item.icon, color: MP.purple, size: 20),
                  ),
                  title: Text(item.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                  subtitle: Text(item.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 10, color: MP.muted)),
                  trailing: const Icon(Icons.chevron_right_rounded, color: MP.muted),
                  onTap: () => Get.toNamed(item.route),
                ),
              ),
            )),
          ],
        ],
      ),
    );
  }
}
