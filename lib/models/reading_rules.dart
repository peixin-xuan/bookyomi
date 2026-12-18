import 'dart:convert';

class ReadingRules {
  late bool bionicReading;

  ReadingRules({required this.bionicReading});

  ReadingRules.fromJson(String json) {
    Map<String, dynamic> data = jsonDecode(json);
    bionicReading = data['bionicReading'] ?? false;
  }

  String toJson() {
    return '''
    {
      "bionicReading": $bionicReading
    }
    ''';
  }

  ReadingRules copyWith({bool? bionicReading}) {
    return ReadingRules(
      bionicReading: bionicReading ?? this.bionicReading,
    );
  }
}
