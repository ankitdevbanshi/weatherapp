

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interviewapp/Data/remote_data_source.dart';
import 'package:interviewapp/UI/bloc/weather_bloc.dart';
import 'package:interviewapp/UI/screens/waether_list_screen.dart';
import 'package:interviewapp/core/Api_client/dio_client.dart';

import '../widgets/app_search_field_widget.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen ({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {

  TextEditingController searchController = TextEditingController();
  List<String> citiesList = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<WeatherBloc>().state;

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search weather"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            addCitiesWidget(),
            Container(
              height: 70,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Chip(
                    color: WidgetStatePropertyAll(Colors.purple.shade100),
                    label: Text(citiesList[index]),deleteIcon: Icon(Icons.close),
                  onDeleted: () {
                    setState(() {
                      citiesList.removeAt(index);
                    });
                  },
                  ),
                );
              }, itemCount: citiesList.length,),
            )
          ],
        ),
      ),
    );
  }

  Widget addCitiesWidget() {
    return Container(

      child: Column(
        spacing: 8,
      children: [
        AppSearchFieldWidget(controller: searchController,onSubmitted: (p0) {
        },),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            OutlinedButton(onPressed: () {
              if(searchController.text.isNotEmpty){
                citiesList.add(searchController.text);
                searchController.text = "";
                setState(() {
                });
              }
            }, child: Text("Add City")),

            OutlinedButton(onPressed: () {
              print('-----onPressed------');
              context.read<WeatherBloc>().add(SearchWeatherEvent(citiesName: citiesList));
              // Navigator.pushNamed(context, '/weatherListScreen');
              Navigator.push(context, MaterialPageRoute(builder: (context) => WeatherListScreen(),));
            }, child: Text("See Weather")),
          ],
        )
      ],
    ),);

  }
}

