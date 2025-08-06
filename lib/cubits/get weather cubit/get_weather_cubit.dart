import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get%20weather%20cubit/get_weather_states.dart';
import 'package:weather_app/model/weather_model.dart';
import 'package:weather_app/service/weather_service.dart';

class getWeatherCubit extends Cubit<weatherState> {
  getWeatherCubit() : super(noWeatherState());
  weatherModel? WeatherModel;
  getWeather({required String cityName}) async {
    try {
      WeatherModel =
          await weatherService(Dio()).getCurrentWeather(cityName: cityName);
      emit(weatherLoadedState(WeatherModel!));
    } catch (e) {
      emit(weatherFaliurState(e.toString()));
    }
  }
}
