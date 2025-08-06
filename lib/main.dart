import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get%20weather%20cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get%20weather%20cubit/get_weather_states.dart';
import 'package:weather_app/views/homeView.dart';

void main() {
  runApp(const weatherApp());
}

class weatherApp extends StatelessWidget {
  const weatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getWeatherCubit(),
      child: Builder(
        builder: (context) => BlocBuilder<getWeatherCubit, weatherState>(
          builder: (context, state) {
            return MaterialApp(
              theme: ThemeData(
                primarySwatch: getThemeColor(
                    BlocProvider.of<getWeatherCubit>(context)
                        .WeatherModel
                        ?.weatherCondition),
              ),
              home: homeView(),
            );
          },
        ),
      ),
    );
  }
}

MaterialColor getThemeColor(String? weatherCondition) {
  if (weatherCondition == null) {
    return Colors.blue;
  }
  weatherCondition = weatherCondition!.toLowerCase();

  if (weatherCondition.contains('sunny') ||
      weatherCondition.contains('clear')) {
    return Colors.orange; // طقس مشمس
  } else if (weatherCondition.contains('cloudy') ||
      weatherCondition.contains('overcast')) {
    return Colors.blueGrey; // غائم
  } else if (weatherCondition.contains('mist') ||
      weatherCondition.contains('fog') ||
      weatherCondition.contains('freezing fog')) {
    return Colors.grey; // ضباب
  } else if (weatherCondition.contains('rain') ||
      weatherCondition.contains('drizzle') ||
      weatherCondition.contains('shower')) {
    return Colors.indigo; // ممطر
  } else if (weatherCondition.contains('snow') ||
      weatherCondition.contains('blizzard') ||
      weatherCondition.contains('sleet') ||
      weatherCondition.contains('ice pellets')) {
    return Colors.lightBlue; // ثلج
  } else if (weatherCondition.contains('thunder')) {
    return Colors.deepPurple; // عاصفة رعدية
  } else {
    return Colors.blue; // حالة افتراضية
  }
}
