import 'package:flutter/material.dart';

import '../../../details/presentation/screens/details_screen.dart';

class TopRatedWidget extends StatelessWidget {
  const TopRatedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Top Rated",
            style: TextStyle(
              fontSize: 20.92,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 3),
          SizedBox(
            height: 171,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 10,
              itemBuilder: (context, index){
                return  InkWell(
                    onTap: (){
                     // Navigator.push(context, MaterialPageRoute(builder: (context)=>DetailsScreen()));

                    },
                    child: Image.asset("assets/images/poster_test.png"));
              },

            ),
          ),
        ],
      ),
    );
  }
}
