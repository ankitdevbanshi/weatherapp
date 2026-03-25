

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interviewapp/Data/model/city_weather_model.dart';
import 'package:interviewapp/UI/bloc/weather_bloc.dart';

import '../widgets/app_search_field_widget.dart';

class WeatherListScreen extends StatefulWidget {
   WeatherListScreen ({super.key,});
  // List<CityWeatherModel> cityWeatherModelList;

  @override
  State<WeatherListScreen> createState() => _WeatherListScreenState();
}

class _WeatherListScreenState extends State<WeatherListScreen> {

  TextEditingController searchController = TextEditingController();


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search weather"),
      ),
      body: Column(
        children: [
        BlocBuilder<WeatherBloc,WeatherState>(builder: (context, state) {
          if(state is WeatherLoaded){

             Column(
               children: [

                 mostHabitableCitiesWidget(state.citiesWeatherList),
                 Divider(),
                 Expanded(
                   child: ListView.builder(itemBuilder: (context, index) {
                     CityWeatherModel cityWeather = state.citiesWeatherList[index];
                     return ListTile(
                       title: Text(cityWeather.location.name),
                         subtitle: Text('${cityWeather.current.tempC.toString()} C')
                         ,);
                   },),
                 ),
               ],
             );
          }else if(state is WeatherLoading){
              return Center(child: CircularProgressIndicator(),);
          }
          else if(state is WeatherError){
            return Center(child: Text(state.errorMsg),);
          }
          return SizedBox.shrink();
        },)
        ],
      ),
    );
  }

  Widget addCitiesWidget() {
    return Container(child: Column(
      children: [
        AppSearchFieldWidget(controller: searchController,onSubmitted: (p0) {
        },),
        OutlinedButton(onPressed: () {
          if(searchController.text.isNotEmpty){
            // citiesList.add(searchController.text);
            searchController.text = "";
            setState(() {
            });
          }
        }, child: Text("Add City"))
      ],
    ),);

  }

Widget mostHabitableCitiesWidget(List<CityWeatherModel> citiesWeatherList) {
 // habitable weather is between 20 C to 30 C;
  List<CityWeatherModel> habitableCities = [];
  for(final city in citiesWeatherList ){
     if(city.current.tempC>=20 && city.current.tempC<= 30 ){
       habitableCities.add(city);
     }
  }

    return Container(
      width: double.infinity,
      height: 200,
      child:habitableCities.isEmpty? Center(
        child: Text('No habitable city found!'),
      )  : ListView.builder(
        itemCount: habitableCities.length,
        itemBuilder: (context, index) {
        CityWeatherModel cityWeather = habitableCities[index];
        return ListTile(
          title: Text(cityWeather.location.name),
          subtitle: Text('${cityWeather.current.tempC.toString()} C')
          ,);
      },),
    );
}
}

