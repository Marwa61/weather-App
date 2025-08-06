import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get%20weather%20cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get%20weather%20cubit/get_weather_states.dart';
import 'package:weather_app/views/searchview.dart';
import 'package:weather_app/widgets/no_weather.dart';
import 'package:weather_app/widgets/weather_info.dart';

class homeView extends StatelessWidget {
  const homeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Weather App'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) {
                  return searchView();
                }),
              );
            },
            icon: Icon(Icons.search),
          )
        ],
      ),
      body: BlocBuilder<getWeatherCubit, weatherState>(
        builder: (context, state) {
          if (state is noWeatherState) {
            return noWeather();
          } else if (state is weatherLoadedState) {
            return weatherInfo();
          } else {
            return Text('opps there was an error ');
          }
        },
      ),
    );
  }
}
