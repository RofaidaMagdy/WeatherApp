import 'package:weather_app/models/weather_model.dart';

class WeatherStates {}

//المتعارف عليه ان اول state عندي بيسموها initial state فممكن بعد كدا بدل NoWeatherState نعمل كلمه initial state
class NoWeatherState extends WeatherStates {}

class WeatherLoadedSuccesState extends WeatherStates {
  final WeatherModel weatherModel;

  WeatherLoadedSuccesState(this.weatherModel);
}

class WeatherFailureState extends WeatherStates {
  final String errorMessage;

  WeatherFailureState(this.errorMessage);
}
