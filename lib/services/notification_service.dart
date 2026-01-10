import 'package:local_notifier/local_notifier.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();

  factory NotificationService() {
    return _instance;
  }

  NotificationService._internal();

  Future<void> init() async {
    await localNotifier.setup(
      appName: 'Clipboard App',
      // The parameter shortcutPolicy only works on Windows
      shortcutPolicy: ShortcutPolicy.requireCreate,
    );
  }

  void showNotification({required String title, required String body}) {
    LocalNotification notification = LocalNotification(
      title: title,
      body: body,
    );
    notification.onShow = () {
      print('onShow ${notification.identifier}');
    };
    notification.onClose = (closeReason) {
      // switch (closeReason) {
      //   case LocalNotificationCloseReason.userCanceled:
      //     // do something
      //     break;
      //   case LocalNotificationCloseReason.timedOut:
      //     // do something
      //     break;
      //   case LocalNotificationCloseReason.unknown:
      //     // do something
      //     break;
      // }
      print('onClose ${notification.identifier} - $closeReason');
    };
    notification.onClick = () {
      print('onClick ${notification.identifier}');
    };
    notification.onClickAction = (actionIndex) {
      print('onClickAction ${notification.identifier} - $actionIndex');
    };

    notification.show();
  }
}
