import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:weather_app/weather_detail_screen.dart';

class FavoriteCityScreen extends StatefulWidget {
  const FavoriteCityScreen({super.key});

  @override
  State<FavoriteCityScreen> createState() => _FavoriteCityScreenState();
}

class _FavoriteCityScreenState extends State<FavoriteCityScreen> {
  final Box favoritesBox = Hive.box("favoriteBox");
  final TextEditingController cityController = TextEditingController();


  void addFavoriteAndOpen(String city){
    favoritesBox.put(city,city);
    cityController.clear();

    Navigator.push(
        context,
        MaterialPageRoute(builder: (_)=>WeatherDetailScreen(city:city)),
    );
    setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    List<String> favoriteCities = favoritesBox.keys.cast<String>().toList();
    return Scaffold(
      appBar: AppBar(
        title: Text("Favorite Cities"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
          padding: EdgeInsets.all(16),
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter ,
              colors: [Color(0x8a2a604b),Color(0xffccc5da),Color(0xff9d52ac)],),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: TextField(
                    controller: cityController,
                    decoration: InputDecoration(
                      hintText: "Enter Favorite city name",
                      hintStyle: TextStyle(color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      suffixIcon: IconButton(
                       onPressed: () { 
                         if(cityController.text.isNotEmpty){
                           addFavoriteAndOpen(cityController.text.trim());
                         }
                       },
                        icon: Icon(Icons.search),
                      )
                    ),
                  ))
                ],
              ),
              SizedBox(height: 20,),
              Text(
                "Favorite Cities",
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold
                ),
              ),
              SizedBox(height: 10,),
              Expanded(
                  child: ListView.builder(
                    itemCount: favoriteCities.length,
                      itemBuilder: (context,index){
                      String city = favoriteCities[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          title: Text(city),
                          trailing: IconButton(
                              onPressed: (){
                                favoritesBox.delete(city);
                                setState(() {

                                });
                              },
                              icon: Icon(Icons.delete,
                              color: Colors.red,
                              )),
                          onTap: (){
                            Navigator.push(context,
                            MaterialPageRoute(builder: (context)=>WeatherDetailScreen(city: city)),
                            );
                          },
                        ),
                      );
                      }
                  )
              )
            ],
          ),
        ),
      ),
    );
  }
}
