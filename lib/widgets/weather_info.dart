import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get%20weather%20cubit/get_weather_cubit.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/model/weather_model.dart';

class weatherInfo extends StatelessWidget {
  const weatherInfo({super.key});
  @override
  Widget build(BuildContext context) {
    weatherModel WeatherModel =
        BlocProvider.of<getWeatherCubit>(context).WeatherModel!;
    return Container(
      decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
        getThemeColor(WeatherModel.weatherCondition),
        getThemeColor(WeatherModel.weatherCondition)[300]!,
        getThemeColor(WeatherModel.weatherCondition)[100]!,
        getThemeColor(WeatherModel.weatherCondition)[50]!
      ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              WeatherModel.cityName,
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            Text(
                'updated at ${WeatherModel.date.hour}:${WeatherModel.date.minute}'),
            SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.all(40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.network(
                    "https:${WeatherModel.image}",
                  ),
                  Text(
                    WeatherModel.temp.toString(),
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  Column(
                    children: [
                      Text('Maxtemp :${WeatherModel.maxTemp.round()}'),
                      Text('Mintemp :${WeatherModel.minTemp.round()}'),
                    ],
                  )
                ],
              ),
            ),
            Text(
              WeatherModel.weatherCondition,
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
