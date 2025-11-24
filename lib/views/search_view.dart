import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';

class SearchView extends StatelessWidget {
  const SearchView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search a City'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: TextField(
            onSubmitted: (value) {
              //هنا مفروض نحط الكود اللي هيتنفذ لما اليوزر يدوس صح او submit بعد ما يكتب اسم المكان اللي عايز يجبله الطقس بتاعه
              var getweathercubit = BlocProvider.of<GetWeatherCubit>(context);
              getweathercubit.getWeather(cityName: value);
              //كدا هنا انا عملت trigger بتاعي عن طريق اني جبت ال
              Navigator.pop(context);
            },
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 32,
              ),
              labelText: 'Search',
              suffixIcon: Icon(
                Icons.search,
              ),
              hintText: 'Enter city name',
              border: OutlineInputBorder(
                borderSide: BorderSide(
                    // color: Colors.yellow,
                    ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
