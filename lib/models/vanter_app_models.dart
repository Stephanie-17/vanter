class Vent {
  final String id;
  final DateTime createdAt;
  final String title;
  final String rawTranscript;
  final Note? note;
  final List<Todo>? todos;
  final List<Reminder>? reminders;

  Vent({
    required this.id,
    required this.createdAt,
    required this.title,
    required this.rawTranscript,
    this.note,
    this.todos,
    this.reminders,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "createdAt": createdAt,
      "title": title,
      "rawTranscript": rawTranscript,
      "note": note?.toMap(),
      "todos": todos?.map((t) => t.toMap()).toList(),
      "reminders": reminders?.map((rem) => rem.toMap()).toList(),
    };
  }

  factory Vent.fromMap(Map<String, dynamic> map) {
    return Vent(
      id: map["id"],
      createdAt: map["createdAt"],
      title: map["title"],
      rawTranscript: map["rawTranscript"],
      reminders: (map["reminders"] as List?)?.map((rem) => Reminder.fromMap(Map<String, dynamic>.from(rem))).toList(),
      todos: (map["todos"] as List?)?.map((todo) => Todo.fromMap(Map<String, dynamic>.from(todo))).toList(),
      note: map["note"] == null ? null : Note.fromMap(Map<String, dynamic>.from(map["note"]))
    );
  }

  factory Vent.create({
    required String title,
    required String rawTranscript,
    required Note note,
    required List<Todo>? todos,
    required List<Reminder>? reminders,
  }) {
    return Vent(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      createdAt: DateTime.now(),
      title: title,
      rawTranscript: rawTranscript,
      note: note,
      todos: todos,
      reminders: reminders,
    );
  }
}

class Note {
  final String id;
  final String title;
  final String body;

  Note({required this.id, required this.title, required this.body});

  Map<String, dynamic> toMap() {
    return {"id": id, "title": title, "body": body};
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(id: map["id"], title: map["title"], body: map["body"]);
  }

  factory Note.create({required String title, required String body}) {
    return Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      body: body,
    );
  }
}

class Todo {
  final String id;
  final DateTime createdAt;
  final String task;
  bool isChecked;

  Todo({
    required this.id,
    required this.createdAt,
    required this.task,
    required this.isChecked,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "createdAt": createdAt,
      "task": task,
      "isChecked": isChecked,
    };
  }

  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      id: map["id"],
      createdAt: map["createdAt"],
      task: map["task"],
      isChecked: map["isChecked"],
    );
  }

  factory Todo.create({required String task}) {
    return Todo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      createdAt: DateTime.now(),
      task: task,
      isChecked: false,
    );
  }
}

class Reminder {
  final String id;
  final DateTime createdAt;
  final String event;
  final DateTime dateToRemind;

  Reminder({
    required this.id,
    required this.createdAt,
    required this.event,
    required this.dateToRemind,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "createdAt": createdAt,
      "event": event,
      "dateToRemind": dateToRemind,
    };
  }

  factory Reminder.fromMap(Map<String, dynamic> map) {
    return Reminder(
      id: map["id"],
      createdAt: map["createdAt"],
      event: map["event"],
      dateToRemind: map["dateToRemind"],
    );
  }

  factory Reminder.create({
    required String event,
    required DateTime dateToRemind,
  }) {
    return Reminder(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      createdAt: DateTime.now(),
      event: event,
      dateToRemind: dateToRemind,
    );
  }
}
