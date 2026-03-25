class CitiesWeatherRes {
  List<Bulk> bulk;

  CitiesWeatherRes({
    required this.bulk,
  });

}

class Bulk {
  Query query;

  Bulk({
    required this.query,
  });

}

class Query {
  String customId;
  String q;
  Location location;
  Current current;

  Query({
    required this.customId,
    required this.q,
    required this.location,
    required this.current,
  });

}

class Current {
  int lastUpdatedEpoch;
  String lastUpdated;
  double tempC;
  double tempF;
  int isDay;
  Condition condition;
  double windMph;
  double windKph;
  int windDegree;
  String windDir;
  int pressureMb;
  double pressureIn;
  int precipMm;
  int precipIn;
  int humidity;
  int cloud;
  double feelslikeC;
  double feelslikeF;
  int visKm;
  int visMiles;
  int uv;
  double gustMph;
  double gustKph;

  Current({
    required this.lastUpdatedEpoch,
    required this.lastUpdated,
    required this.tempC,
    required this.tempF,
    required this.isDay,
    required this.condition,
    required this.windMph,
    required this.windKph,
    required this.windDegree,
    required this.windDir,
    required this.pressureMb,
    required this.pressureIn,
    required this.precipMm,
    required this.precipIn,
    required this.humidity,
    required this.cloud,
    required this.feelslikeC,
    required this.feelslikeF,
    required this.visKm,
    required this.visMiles,
    required this.uv,
    required this.gustMph,
    required this.gustKph,
  });

  Map<String, dynamic> toMap() {
    return {
      'lastUpdatedEpoch': this.lastUpdatedEpoch,
      'lastUpdated': this.lastUpdated,
      'tempC': this.tempC,
      'tempF': this.tempF,
      'isDay': this.isDay,
      'condition': this.condition,
      'windMph': this.windMph,
      'windKph': this.windKph,
      'windDegree': this.windDegree,
      'windDir': this.windDir,
      'pressureMb': this.pressureMb,
      'pressureIn': this.pressureIn,
      'precipMm': this.precipMm,
      'precipIn': this.precipIn,
      'humidity': this.humidity,
      'cloud': this.cloud,
      'feelslikeC': this.feelslikeC,
      'feelslikeF': this.feelslikeF,
      'visKm': this.visKm,
      'visMiles': this.visMiles,
      'uv': this.uv,
      'gustMph': this.gustMph,
      'gustKph': this.gustKph,
    };
  }

  factory Current.fromMap(Map<String, dynamic> map) {
    return Current(
      lastUpdatedEpoch: map['lastUpdatedEpoch'] as int,
      lastUpdated: map['lastUpdated'] as String,
      tempC: map['tempC'] as double,
      tempF: map['tempF'] as double,
      isDay: map['isDay'] as int,
      condition: map['condition'] as Condition,
      windMph: map['windMph'] as double,
      windKph: map['windKph'] as double,
      windDegree: map['windDegree'] as int,
      windDir: map['windDir'] as String,
      pressureMb: map['pressureMb'] as int,
      pressureIn: map['pressureIn'] as double,
      precipMm: map['precipMm'] as int,
      precipIn: map['precipIn'] as int,
      humidity: map['humidity'] as int,
      cloud: map['cloud'] as int,
      feelslikeC: map['feelslikeC'] as double,
      feelslikeF: map['feelslikeF'] as double,
      visKm: map['visKm'] as int,
      visMiles: map['visMiles'] as int,
      uv: map['uv'] as int,
      gustMph: map['gustMph'] as double,
      gustKph: map['gustKph'] as double,
    );
  }

}

class Condition {
  String text;
  String icon;
  int code;

  Condition({
    required this.text,
    required this.icon,
    required this.code,
  });

}

class Location {
  String name;
  String region;
  String country;
  double lat;
  double lon;
  String tzId;
  int localtimeEpoch;
  String localtime;

  Location({
    required this.name,
    required this.region,
    required this.country,
    required this.lat,
    required this.lon,
    required this.tzId,
    required this.localtimeEpoch,
    required this.localtime,
  });

}
