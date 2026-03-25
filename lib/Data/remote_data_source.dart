

import 'package:interviewapp/Data/model/cities_weather_res.dart' as weatherResModel;
import 'package:interviewapp/Data/model/city_weather_model.dart';
import 'package:interviewapp/core/Api_client/dio_client.dart';

abstract class  WaetherRemotDataSource{

  Future<List<CityWeatherModel>> getCitiesWeather(List<String> cities);


}

class WaetherRemotDataSourceImpl implements WaetherRemotDataSource{
  DioClient client;
  WaetherRemotDataSourceImpl(this.client);
  @override
  Future<List<CityWeatherModel>> getCitiesWeather(List<String> cities) async{
    // try{
    List<CityWeatherModel> cityWeatherModel = [];

    final citiesPayload =  cities.map((e) => {'q':e},).toList();
            final res = await client.dio.post('current.json',queryParameters: {'q':'bulk' },
            data: {
              "locations": citiesPayload
            }
            );
             if(res.statusCode == 200 ){
               (res.data['bulk'] as List).map((e) {
                  final location  = Location.fromMap(e['location']);
                  final current  = Current.fromMap(e['current']);
                 cityWeatherModel.add(CityWeatherModel(location: location, current: current));
               },);
               return cityWeatherModel;
             }
             return [];
            print(res.data);
    // }catch(er,st){
    //
    // }
  }

}