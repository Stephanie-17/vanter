import 'package:hive_flutter/hive_flutter.dart';
import 'package:vanter/models/vanter_app_models.dart';

class VanterVentService {
  final Box _box = Hive.box("vents");

  Future<void> saveVent(Vent vent) {
    var convertedVent = vent.toMap();

    return _box.put(vent.id, convertedVent);
  }

  Vent? getVent(String id) {
    final raw = _box.get(id);
    if (raw == null) {
      return null;
    }
    final map = Map<String, dynamic>.from(
      raw,
    ); //converts a raw Map<dynamic, dynamic> to a Map<String, dynamic>
    final convertedVent = Vent.fromMap(map); //this converts a map to a Note

    return convertedVent;
  }

  List<Vent> getAllVents() {
    var vents = _box.values.map((vent) {
      final map = Map<String, dynamic>.from(vent);
      return Vent.fromMap(map);
    });

    return vents.toList();
  }

  Future<void> deleteVent(String id) {
    return _box.delete(id);
  }

  int? getTodoCount() {
    var vents = getAllVents();
    int todoCount = 0;
    for (var vent in vents) {
      todoCount += vent.todos?.length ?? 0;
    }

    return todoCount;
  }
}
