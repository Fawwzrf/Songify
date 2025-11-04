part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const splash = _Paths.splash;
  static const dashboard = _Paths.dashboard;
  static const playlistDetail = _Paths.playlistDetail;
  static const nowPlaying = _Paths.nowPlaying;
}

abstract class _Paths {
  _Paths._();

  static const splash = '/splash';
  static const dashboard = '/dashboard';
  static const playlistDetail = '/playlist-detail';
  static const nowPlaying = '/now-playing';
}
