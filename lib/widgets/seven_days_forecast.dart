import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SevenDaysForecast extends StatefulWidget {
  final List<dynamic>? data;
  const SevenDaysForecast({super.key, this.data});

  @override
  State<SevenDaysForecast> createState() => _SevenDaysForecastState();
}

class _SevenDaysForecastState extends State<SevenDaysForecast> {
  final PageController _pageController = PageController(viewportFraction: 1/4);
  int currentPage =0;
  List<Color> getRandomGradient(){
    final gradients =[
      [Color(0xff3d2c8e),Color(0xff533595)],
      [Color(0xff533595),Color(0xff3d2c8e)],
      [Color(0xff9d52ac),Color(0xff3d2c8e)],
    ];
    return gradients[Random().nextInt(gradients.length)];
  }
      String getWeekDay(int timestamp){
      DateTime date =
          DateTime.fromMillisecondsSinceEpoch(timestamp*1000);
      return ["Sun","Mon","Tue","Wed","Thu","Fri","Sat"][date.weekday%7];
      }
      String getWeatherIcon(String iconCode) {
        if (iconCode.contains("d")) {
          return "assets/images/sun_rain.png";
        } else {
          return "assets/images/Moon_cloud_mid_rain.png";
        }
      }

      void _previous(){
    if(currentPage >0){
      currentPage--;
      _pageController.animateToPage(
          currentPage,
          duration: Duration(milliseconds: 280),
          curve: Curves.easeOut
      );
    }
      }



      void _next(){
    if(currentPage< widget.data!.length -1){
      currentPage++;
      _pageController.animateToPage(
          currentPage,
          duration: Duration(milliseconds: 280),
          curve: Curves.easeOut,
      );
    }
      }


  @override
  Widget build(BuildContext context) {
    if(widget.data == null){
      return Center(
        child: Text(
          "Loading....",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      );
    }
    return Row(
      children: [
        SizedBox(width: 17,),
        GestureDetector(
          onTap: _previous,
        ),
        SizedBox(width: 17,),
        SizedBox(
          width: 300,
          height: 172,
          child: PageView.builder(
            controller: _pageController,
              padEnds: false,
              clipBehavior: Clip.none,
              itemCount: widget.data!.length,
              onPageChanged: (i)=>setState(() => currentPage=1),
              itemBuilder: (_,i){
              final  item = widget.data![i];


              String day = getWeekDay(item["dt"]);
              String temp = "${item["temp"]["day"].round()}°C";
              String iconCode = item["weather"][0]["icon"];
              String icon = getWeatherIcon(iconCode);


              List<Color> gradient = getRandomGradient();

              return FractionallySizedBox(
                widthFactor: 0.92,
                child: bottle(
                  gradient[0].value,
                  gradient[1].value,
                  null,
                  icon,
                  day,
                  temp,
                ),
              );

          }),
        ),
        GestureDetector(
          onTap: _next,
          child: Icon(Icons.arrow_forward_ios,
            color: Colors.white,
            size: 20,
          ),
        ),
        SizedBox(width: 17,)
      ],
    );
  }

  Widget bottle (int? clr1,int? clr2,int?clr3,
      String img,String text1, String text2){
    final List<Color> gradientColors = [];
    if(clr1!=null)gradientColors.add(Color(clr1));
    if(clr2!=null)gradientColors.add(Color(clr2));
    if(clr3!=null)gradientColors.add(Color(clr3));

    return Container(
      width: 82,
      height: 172,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: gradientColors,
        )
      ),

      child: Column(
        children: [
          SizedBox(height: 26,),
          Text(
            text1,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          Image.asset(img,width: 66,height: 66,),
          Text(
            text2,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.white
            ),
          )
        ],
      ),
    );
  }
}




