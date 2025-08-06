import 'package:weather_app/model/weather_model.dart';

class weatherState {}

class noWeatherState extends weatherState {}

class weatherLoadedState extends weatherState {
  final weatherModel WeatherModel;

  weatherLoadedState(this.WeatherModel);
}

class weatherFaliurState extends weatherState {
  final String errorMessage;

  weatherFaliurState(this.errorMessage);
}
