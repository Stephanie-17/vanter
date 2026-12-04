final Map<String, dynamic> geminiSchema = {
      "type": "object",
      "properties": {
        "title": {
          "type": "string",
          "description": "A short summary title for the whole vent",
        },
        "note": {
          "type": "object",
          "description": "A journal-style note about feelings or thoughts. Leave this out if the vent has none.",
          "properties": {
            "title": {"type": "string"},
            "body": {"type": "string"},
          },
          "propertyOrdering": ["title", "body"],
        },
        "todos": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "task": {"type": "string"},
            },
            "required": ["task"],
            "propertyOrdering": ["task"],
          },
        },
        "reminders": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "event": {"type": "string"},
              "dateToRemind": {
                "type": "string",
                "description": "ISO 8601 date and time with timezone offset, for example 2026-12-02T17:00:00+01:00",
              },
            },
            "required": ["event", "dateToRemind"],
            "propertyOrdering": ["event", "dateToRemind"],
          },
        },
      },
      "required": ["title", "todos", "reminders"],
      "propertyOrdering": ["title", "note", "todos", "reminders"],
    };
