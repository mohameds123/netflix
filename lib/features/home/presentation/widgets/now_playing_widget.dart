import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recordednetfixapp/features/details/presentation/screens/details_screen.dart';
import 'package:recordednetfixapp/features/home/logic/now_playing_cubit.dart';
import 'package:recordednetfixapp/features/home/logic/now_playing_state.dart';

class NowPlayingWidget extends StatelessWidget {
  const NowPlayingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Now Playing",
          style: TextStyle(
            fontSize: 20.92,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        SizedBox(
          height: 16,
        ),
        BlocBuilder<NowPlayingCubit, NowPlayingStates>(
          builder: (context, state) {
            if (state is NowPlayingLoadingState){
              return Center(child: CircularProgressIndicator());
            }else if (state is NowPlayingSuccessState){
              return SizedBox(
                height: 151,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: state.data.results!.length,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (
                            context) => DetailsScreen(results: state.data.results![index],)));
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: Image.network("https://image.tmdb.org/t/p/w500${state.data.results![index].posterPath}"),
                      ),
                    );
                  },
                ),
              );
            }else if (state is NowPlayingErrorState){
              return Center(child: Text(state.errorMessage,style: TextStyle(color: Colors.white),));
            }
            return SizedBox();

          },
        ),
      ],
    );
  }
}
