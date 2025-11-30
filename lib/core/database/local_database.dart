import 'package:hive/hive.dart';

abstract class LocalDatabase {
  Future<void> init();
  Future<T?> get<T>(String key);
  Future<void> put<T>(String key, T value);
  Future<void> delete(String key);
  Future<void> clear();
  Future<List<T>> getAll<T>();
  Box<T> getBox<T>(String boxName);
}

class LocalDatabaseImpl implements LocalDatabase {
  static const String defaultBoxName = 'default_box';

  late Box<dynamic> _defaultBox;

  @override
  Future<void> init() async {
    _defaultBox = await Hive.openBox(defaultBoxName);
  }

  @override
  Future<T?> get<T>(String key) async {
    try {
      return _defaultBox.get(key) as T?;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> put<T>(String key, T value) async {
    await _defaultBox.put(key, value);
  }

  @override
  Future<void> delete(String key) async {
    await _defaultBox.delete(key);
  }

  @override
  Future<void> clear() async {
    await _defaultBox.clear();
  }

  @override
  Future<List<T>> getAll<T>() async {
    try {
      return _defaultBox.values.cast<T>().toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Box<T> getBox<T>(String boxName) {
    return Hive.box<T>(boxName);
  }
}
