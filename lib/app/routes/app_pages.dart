import 'package:get/get.dart';

import '../modules/dashboard/bindings/dashboard_binding.dart';
import '../modules/dashboard/views/dashboard_view.dart';
import '../modules/now_playing/views/now_playing_view.dart';
import '../modules/playlist_detail/views/playlist_detail_view.dart';
import '../modules/splash/views/splash_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.splash;

  static final routes = [
    GetPage(name: _Paths.splash, page: () => const SplashView()),
    GetPage(
      name: _Paths.dashboard,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: _Paths.playlistDetail,
      page: () => const PlaylistDetailView(),
      transition: Transition.rightToLeft, // Contoh transisi kustom
    ),
    GetPage(
      name: _Paths.nowPlaying,
      page: () => const NowPlayingView(),
      transition: Transition.downToUp,
      fullscreenDialog: true,
    ),
  ];
}
