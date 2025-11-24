import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/views/home_view.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      //هنا لما استخدمنا blockprovider وفرنا ال cubit لكل حاجه طالعه من MaterialApp اللي عرفناها من devtools
      create: (context) => GetWeatherCubit(),
      child: Builder(
        //عملنا ال blocbuilder هنا عشان اخليه يعيد بناء ال state ويعرضلي ال theme بتاع ال
        //ui بعد ما جاب ال condition بتاع الطقس خلاص
        builder: (context) => BlocBuilder<GetWeatherCubit, WeatherStates>(
          builder: (context, state) {
            return MaterialApp(
              theme: ThemeData(
                colorScheme: ColorScheme.fromSwatch(
                    primarySwatch: getThemeColor(
                        BlocProvider.of<GetWeatherCubit>(context)
                            .weatherModel
                            ?.weatherCondition)),
                appBarTheme: AppBarTheme(
                  backgroundColor: getThemeColor(
                      BlocProvider.of<GetWeatherCubit>(context)
                          .weatherModel
                          ?.weatherCondition),
                ),
              ),
              debugShowCheckedModeBanner: false,
              home: const HomeView(),
            );
          },
        ),
      ),
    );
  }
}

MaterialColor getThemeColor(String? condition) {
  if (condition == null) {
    return Colors.blue;
  }
  switch (condition) {
    case 'Sunny':
      return Colors.yellow; // Sunny
    case 'Clear':
      return Colors.blue; // Clear sky
    case 'Partly cloudy':
      return Colors.lightBlue; // Partly cloudy
    case 'Cloudy':
      return Colors.grey; // Cloudy
    case 'Overcast':
      return Colors.blueGrey; // Overcast
    case 'Mist':
    case 'Fog':
      return Colors.pink; // Mist or fog
    case 'Patchy rain possible':
    case 'Light rain':
    case 'Moderate rain at times':
    case 'Moderate rain':
    case 'Heavy rain':
    case 'Heavy rain at times':
      return Colors.pink; // Rain
    case 'Thundery outbreaks possible':
    case 'Patchy light rain with thunder':
    case 'Moderate or heavy rain with thunder':
      return Colors.deepPurple; // Thunderstorms
    case 'Patchy snow possible':
    case 'Light snow':
    case 'Moderate snow':
    case 'Heavy snow':
      return Colors.pink; // Snow
    case 'Ice pellets':
      return Colors.brown; // Ice pellets
    case 'Light drizzle':
    case 'Moderate or heavy drizzle':
      return Colors.blueGrey; // Drizzle
    case 'Patchy freezing drizzle possible':
    case 'Freezing drizzle':
    case 'Heavy freezing drizzle':
    case 'Light freezing rain':
    case 'Moderate or heavy freezing rain':
      return Colors.pink; // Freezing rain
    case 'Heavy freezing rain':
    case 'Patchy sleet possible':
    case 'Moderate or heavy sleet':
    case 'Light sleet':
      return Colors.orange; // Sleet
    case 'Blowing snow':
    case 'Blizzard':
      return Colors.pink; // Snow storms
    case 'Torrential rain shower':
      return Colors.red; // Heavy rain
    case 'Light rain shower':
    case 'Moderate or heavy rain shower':
      return Colors.cyan; // Rain showers
    default:
      return Colors.blue; // Default color for unrecognized conditions
  }
}
