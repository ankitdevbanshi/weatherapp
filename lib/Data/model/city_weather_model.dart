
class CityWeatherModel {
  Location location;
  Current current;

  CityWeatherModel({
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
  int windMph;
  double windKph;
  int windDegree;
  String windDir;
  int pressureMb;
  double pressureIn;
  double precipMm;
  double precipIn;
  int humidity;
  int cloud;
  double feelslikeC;
  double feelslikeF;
  double windchillC;
  double windchillF;
  double heatindexC;
  double heatindexF;
  double dewpointC;
  int dewpointF;
  int visKm;
  int visMiles;
  double uv;
  double gustMph;
  double gustKph;
  double shortRad;
  double diffRad;
  double dni;
  double gti;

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
    required this.windchillC,
    required this.windchillF,
    required this.heatindexC,
    required this.heatindexF,
    required this.dewpointC,
    required this.dewpointF,
    required this.visKm,
    required this.visMiles,
    required this.uv,
    required this.gustMph,
    required this.gustKph,
    required this.shortRad,
    required this.diffRad,
    required this.dni,
    required this.gti,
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
      'windchillC': this.windchillC,
      'windchillF': this.windchillF,
      'heatindexC': this.heatindexC,
      'heatindexF': this.heatindexF,
      'dewpointC': this.dewpointC,
      'dewpointF': this.dewpointF,
      'visKm': this.visKm,
      'visMiles': this.visMiles,
      'uv': this.uv,
      'gustMph': this.gustMph,
      'gustKph': this.gustKph,
      'shortRad': this.shortRad,
      'diffRad': this.diffRad,
      'dni': this.dni,
      'gti': this.gti,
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
      windMph: map['windMph'] as int,
      windKph: map['windKph'] as double,
      windDegree: map['windDegree'] as int,
      windDir: map['windDir'] as String,
      pressureMb: map['pressureMb'] as int,
      pressureIn: map['pressureIn'] as double,
      precipMm: map['precipMm'] as double,
      precipIn: map['precipIn'] as double,
      humidity: map['humidity'] as int,
      cloud: map['cloud'] as int,
      feelslikeC: map['feelslikeC'] as double,
      feelslikeF: map['feelslikeF'] as double,
      windchillC: map['windchillC'] as double,
      windchillF: map['windchillF'] as double,
      heatindexC: map['heatindexC'] as double,
      heatindexF: map['heatindexF'] as double,
      dewpointC: map['dewpointC'] as double,
      dewpointF: map['dewpointF'] as int,
      visKm: map['visKm'] as int,
      visMiles: map['visMiles'] as int,
      uv: map['uv'] as double,
      gustMph: map['gustMph'] as double,
      gustKph: map['gustKph'] as double,
      shortRad: map['shortRad'] as double,
      diffRad: map['diffRad'] as double,
      dni: map['dni'] as double,
      gti: map['gti'] as double,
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

  Map<String, dynamic> toMap() {
    return {
      'text': this.text,
      'icon': this.icon,
      'code': this.code,
    };
  }

  factory Condition.fromMap(Map<String, dynamic> map) {
    return Condition(
      text: map['text'] as String,
      icon: map['icon'] as String,
      code: map['code'] as int,
    );
  }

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

  Map<String, dynamic> toMap() {
    return {
      'name': this.name,
      'region': this.region,
      'country': this.country,
      'lat': this.lat,
      'lon': this.lon,
      'tzId': this.tzId,
      'localtimeEpoch': this.localtimeEpoch,
      'localtime': this.localtime,
    };
  }

  factory Location.fromMap(Map<String, dynamic> map) {
    return Location(
      name: map['name'] as String,
      region: map['region'] as String,
      country: map['country'] as String,
      lat: map['lat'] as double,
      lon: map['lon'] as double,
      tzId: map['tzId'] as String,
      localtimeEpoch: map['localtimeEpoch'] as int,
      localtime: map['localtime'] as String,
    );
  }

}
