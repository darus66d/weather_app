import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;

class WeatherDetailScreen extends StatefulWidget {
  final String city;
  const WeatherDetailScreen({super.key, required this.city});

  @override
  State<WeatherDetailScreen> createState() => _WeatherDetailScreenState();
}

class _WeatherDetailScreenState extends State<WeatherDetailScreen> {

  final Box weatherBox = Hive.box("weatherBox");
  String? temperature;
  String? humidity;
  String? precipitation;
  bool isCelsius = true;
  List<String> history = [];
  bool loading = true;


  final String apiKey = "a8590b5f50206eb6ea2e472e69d2eb4f";
  @override
  void initState(){
    super.initState();
    fetchWeather();
  }

  Future<void> fetchWeather()async{
    try{
      final url = "https://api.openweathermap.org/data/2.5/weather?q=${widget.city}&appid=$apiKey&units=metric";
      final response = await http.get(Uri.parse(url));

      if(response.statusCode ==200){
        final data = jsonDecode(response.body);

        String temp = data["main"]["temp"].toString();
        String hum = data["main"]["humidity"].toString();
        String precip = data["rain"] != null ? data ["rain"]["1h"]?.toString() ?? "0" : "0";

        weatherBox.put(widget.city, temp);
        history.add(temp);
        history.add(hum);
        history.add(precip);
        weatherBox.put("${widget.city}_history", history);

        setState(() {
          temperature= temp;
          humidity = hum;
          precipitation = precip;
          loading = false;
        });
      }else{
        throw Exception("Failed to load Weather");
      }

    }catch(e){
      setState(() {
        loading = false;
      });
    }
  }


  String toggleUnit(String temp){
    if(temp.contains("°C") && !isCelsius){
      double c = double.parse(temp.replaceAll("°C", ""));
      return "${(c * 9 / 5 +32).toStringAsFixed(1)}°F";
    }else if( temp.contains("°F") &&  isCelsius){
      double f = double.parse(temp.replaceAll("°F", ""));
      return "${((f - 32 ) * 5 / 9).toStringAsFixed(1)}°C";
    }
    return temp;
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        title: Text(widget.city),
      ),
      body: loading
      ? Center(child: CircularProgressIndicator(),)
          : Padding(
          padding:EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(60),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter ,
                  colors: [Color(0x8a2a604b),Color(0xffccc5da),Color(0xff9d52ac),],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Icon(Icons.cloud,
                    size: 60,
                    color: Colors.white,
                  ),
                  SizedBox(height: 16,),
                  Text(
                    isCelsius ? "$temperature°C" :" ${(double.parse(temperature!)*9/5+32).toStringAsFixed(1)}°F",
                    style: TextStyle(
                      fontSize: 36,
                      color: Colors.white,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  SizedBox(height: 8,),
                  ElevatedButton(
                      onPressed: (){
                        setState(() {
                          isCelsius = !isCelsius;
                        });
                      },
                      child: Text("Toggle °C/°F"),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)
                      )
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Text(
              "History: ",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Expanded(
                child: ListView.builder(
                  itemCount: history.length,
                    itemBuilder: (context,index){
                    return ListTile(
                      leading: Icon(Icons.history),
                      title: Text(history[index]),
                    );
                    }
                ))
          ],
        ),
      )
    );
  }
}
