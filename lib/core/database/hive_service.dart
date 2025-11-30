import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String todoBoxName = 'todos';
  static const String syncQueueBoxName = 'sync_queue';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(todoBoxName);
    await Hive.openBox(syncQueueBoxName);
  }

  static Box getTodoBox() => Hive.box(todoBoxName);
  static Box getSyncQueueBox() => Hive.box(syncQueueBoxName);

  static Future<void> close() async {
    await Hive.close();
  }
}
