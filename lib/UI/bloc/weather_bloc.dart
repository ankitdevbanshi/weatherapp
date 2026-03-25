

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interviewapp/Data/model/city_weather_model.dart';
import 'package:interviewapp/domain/repo/weather_repo.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState>{
    WeatherRepo weatherRepo;
  WeatherBloc(this.weatherRepo):super(WeatherInitial()){

    on((event, emit) async{
      print('-----event------');
        if(event is SearchWeatherEvent){
          emit(WeatherLoading());
         final citiesWeather =  await weatherRepo.getCitiesWeather(event.citiesName);
         emit(WeatherLoaded(citiesWeatherList: citiesWeather));
        }
    },);

  }




}

sealed class WeatherState {
}
class WeatherInitial extends WeatherState {

}

class WeatherLoading extends WeatherState {

}

class WeatherLoaded extends WeatherState {
       List<CityWeatherModel> citiesWeatherList;
       WeatherLoaded({required this.citiesWeatherList});
}

class WeatherError extends WeatherState {
  WeatherError({required this.errorMsg});
    String errorMsg;
}

sealed class WeatherEvent {
}

 class SearchWeatherEvent extends WeatherEvent{
    List<String> citiesName;
    SearchWeatherEvent({required this.citiesName});
}