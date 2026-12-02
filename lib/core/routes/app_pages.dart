import 'package:get/get.dart';
import '../../features/dashboard/dashboard_screen.dart';
import '../../features/screens/screen_catalog.dart';
import '../../features/screens/screen_directory.dart';

class AppPages {
  static const initial = '/';
  static final pages = <GetPage>[
    GetPage(name: '/', page: () => const DashboardScreen()),
    GetPage(name: '/all-screens', page: () => const ScreenDirectoryScreen()),
    ...ScreenCatalog.items.map(
      (item) => GetPage(
        name: item.route,
        page: () => CatalogScreen(item: item),
      ),
    ),
  ];
}
