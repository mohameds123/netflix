import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recordednetfixapp/features/home/logic/popular_cubit.dart';
import 'package:recordednetfixapp/features/home/logic/popular_state.dart';

import '../../../details/presentation/screens/details_screen.dart';

class PopularWidget extends StatelessWidget {
  const PopularWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Popular",
            style: TextStyle(
              fontSize: 20.92,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          BlocBuilder<PopularCubit, PopularStates>(
            builder: (context, state) {
              if(state is PopularLoadingState){
                return Center(child: CircularProgressIndicator());
              } else if (state is PopularSuccessState){
                return SizedBox(
                  height: 171,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.data.results!.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(
                                builder: (context) => DetailsScreen(results: state.data.results![index],)));
                          },
                          child: Image.network("https://image.tmdb.org/t/p/w500${state.data.results![index].posterPath}"));
                    },

                  ),
                );
              }else if (state is PopularErrorState){
                return Center(child: Text(state.errorMessage));
              }
              return SizedBox();

            },
          ),
        ],
      ),
    );
  }
}
