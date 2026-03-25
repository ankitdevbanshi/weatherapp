import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interviewapp/UI/bloc/weather_bloc.dart';
import 'package:interviewapp/UI/screens/waether_list_screen.dart';
import 'package:interviewapp/UI/screens/weather_screen.dart';
import 'package:interviewapp/core/Api_client/dio_client.dart';
import 'package:interviewapp/domain/repo/weather_repo.dart';

import 'Data/remote_data_source.dart';

void main() {
  runApp(
    MaterialApp(
home: Homepage(),
    )
    // BlocProvider(
    //     create: (context) => WeatherBloc(WeatherRepoImpl(WaetherRemotDataSourceImpl(DioClient.init()))),
    //     child: MyApp()
  );
}


class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return  BlocProvider(
      create: (context) => WeatherBloc(WeatherRepoImpl(WaetherRemotDataSourceImpl(DioClient.init()))),
      child: MaterialApp(
         home: WeatherScreen(),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext contextt) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      onGenerateRoute: (settings) {
        print('${settings.name}');
        switch(settings.name){
          case '/weatherListScreen':
            return MaterialPageRoute(builder: (context) => Builder(
              builder: (inside) {
                return BlocProvider.value(
                    value: BlocProvider.of<WeatherBloc>(inside),
                    child: WeatherListScreen());
              }
            ),);
        }
      },
      home:WeatherScreen(),
    );
  }
}
