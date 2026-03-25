

import 'package:interviewapp/Data/remote_data_source.dart';

import '../../Data/model/city_weather_model.dart';

abstract class WeatherRepo{

  Future<List<CityWeatherModel>> getCitiesWeather(List<String> cities);
}

class WeatherRepoImpl implements WeatherRepo{
  WaetherRemotDataSource remote;
  WeatherRepoImpl(this.remote);
  @override
  Future<List<CityWeatherModel>> getCitiesWeather(List<String> cities) async{
        return await remote.getCitiesWeather(cities);
  }

}