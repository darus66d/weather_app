import 'package:flutter/material.dart';
import 'package:weather_app/data/app_text_style.dart';

import '../data/theme.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  String temUnit ="Celsius";
  String windUnit = "km/h";
  String pressureUnit = "hPa";
  bool notifications = true;
  bool sounds = true;
  bool isDark = false;
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: isDark ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(
          title: Text("Setting"),
          backgroundColor: Colors.deepOrangeAccent,
        ),
        body: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          // decoration: BoxDecoration(
          //   gradient: kPrimaryGradient,
          // ),
          child: ListView(
            padding: EdgeInsets.all(16),
            children: [
              Text(
                "Units",
                style: AppTextstyle.textStyle16WhiteW400,
              ),
              SizedBox(height: 8,),
              _buildDropdownTile(
                title:"Temperature unit",
                value: temUnit,
                items: ["Celsius","Fahrenheit"],
                onChanged:(value)=>setState(() => temUnit =value!),
              ),
              _buildDropdownTile(
                  title: "Wind Speed",
                  value: windUnit,
                  items: ["km/h","m/s","mph"],
                onChanged: (value)=> setState(() => windUnit =value!),
              ),
              _buildDropdownTile(
                  title: "Pressure",
                  value: pressureUnit,
                  items: ["hPa","mmHg","atm"],
                onChanged: (v) =>setState(() => pressureUnit =v!),
              ),
              SizedBox(height: 20,),
              Text(
                "Other Settings",
                style: AppTextstyle.textStyle16WhiteW400,
              ),
              SizedBox(height: 8,),
              SwitchListTile(
                title: Text("Notifications"),
                  value: notifications,
                  onChanged: (v) => setState(() => notifications =v),
              ),
              SwitchListTile(
                title: Text("Sounds"),
                  value: sounds,
                  onChanged: (v) => setState(() => sounds =v),
              ),
              SwitchListTile(
                title: Text("Dark Mode"),
                  value: isDark,
                  onChanged: (v) => setState(() => isDark =v),
              ),
              SizedBox(height: 20,),
              Text(
                "About Me",
                style: AppTextstyle.textStyle18whiteW600
              ),
              SizedBox(height: 8,),
              _buildSimpleTitle(
                title: "Privacy Policy",
                onTap:(){},
              ),
              _buildSimpleTitle(
                title: "Terms of Service",
                onTap:(){},
              ),
              _buildSimpleTitle(
                title: "Feedback",
                onTap:(){},
              ),
            ],
          ),
        ),
      ),
    );
  }

  _buildDropdownTile({
    required String title,
    required String value,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return ListTile(
      title: Text(title),
      trailing: DropdownButton<String>(
        value: value,
          underline: SizedBox(),
          items: items
              .map((e) => DropdownMenuItem( value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged
      ),
    );
  }

  _buildSimpleTitle({
    required String title,
    required VoidCallback onTap,
  })
  {
  return ListTile(
    title: Text(title),
    trailing: Icon(Icons.chevron_right),
    onTap: onTap,
  );
  }
}
