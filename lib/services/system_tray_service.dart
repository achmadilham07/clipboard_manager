import 'dart:io';

import 'package:tray_manager/tray_manager.dart';
import 'package:window_manager/window_manager.dart';

class SystemTrayService with TrayListener {
  static final SystemTrayService _instance = SystemTrayService._internal();

  factory SystemTrayService() {
    return _instance;
  }

  SystemTrayService._internal();

  Future<void> init() async {
    await trayManager.setIcon(
      Platform.isWindows
          ? 'assets/tray_icon.ico'
          : 'assets/tray_icon.png', // Ensure .ico for windows if building for it
    );
    Menu menu = Menu(
      items: [
        MenuItem(key: 'show_window', label: 'Show Clipboard'),
        MenuItem.separator(),
        MenuItem(key: 'exit_app', label: 'Exit'),
      ],
    );
    await trayManager.setContextMenu(menu);
    trayManager.addListener(this);
  }

  @override
  void onTrayIconMouseDown() {
    windowManager.show();
    windowManager.focus();
  }

  @override
  void onTrayIconRightMouseDown() {
    trayManager.popUpContextMenu();
  }

  @override
  void onTrayMenuItemClick(MenuItem menuItem) {
    if (menuItem.key == 'show_window') {
      windowManager.show();
      windowManager.focus();
    } else if (menuItem.key == 'exit_app') {
      windowManager.destroy(); // or exit(0)
      exit(0);
    }
  }
}
