// ignore_for_file: camel_case_types, avoid_print, prefer_typing_uninitialized_variables, unnecessary_new

import 'package:flutter/material.dart';
import 'package:mad_project_v1/fitServices.dart';
import 'package:mad_project_v1/signIn.dart';
import 'package:flutter/services.dart';

class stats extends StatefulWidget {
  const stats({super.key});

  @override
  State<stats> createState() => _statsState();
}

class _statsState extends State<stats> {
  final List<String> activitylvl=[" Light (Rarely/Never)"," Moderate (3-5 days/week)"," Active (Daily Exercise)"];
  final List<String> goal=[" Lose Wieght"," Maintain Weight"," Gain Weight"];
  var selectedActivity;
  var selectedGoal;
  String? gender;
  final TextEditingController agecontrol=TextEditingController();
  final TextEditingController weightcontrol=TextEditingController();
  final TextEditingController heightcontrol=TextEditingController();
  final missing = SnackBar(content: Text("Error Missing Inputs"),duration: Duration(seconds: 5),backgroundColor: Colors.red,);
  final parsefail = SnackBar(content: Text("Error Value not interger"),duration: Duration(seconds: 5),backgroundColor: Colors.red,);
  void enterChecks()
  async{
    if((gender == null ? true : false)||agecontrol.text.trim().isEmpty||weightcontrol.text.trim().isEmpty||heightcontrol.text.trim().isEmpty)
    {
      ScaffoldMessenger.of(context).showSnackBar(missing);
    }
    else
    {
      fitservices.age=int.parse(agecontrol.text);
      fitservices.weight=double.parse(weightcontrol.text);
      fitservices.height=double.parse(heightcontrol.text);
      fitservices.gender=gender;
      if(selectedActivity==activitylvl[0]) {
        fitservices.activity='Light';
      }
      if(selectedActivity==activitylvl[1]) {
        fitservices.activity="Moderate";
      }
      if(selectedActivity==activitylvl[2]) {
        fitservices.activity="Active";
      }
      print(selectedGoal);
      print(goal[0]);
      if(selectedGoal==goal[0]){
        fitservices.goal="lose";
      }
      if(selectedGoal==goal[1]){
        fitservices.goal="maintain";
      }
      if(selectedGoal==goal[2]){
        fitservices.goal="gain";
      }
      fitservices.newProfile();
      Navigator.push(context,MaterialPageRoute(builder: (context)=> SignIn()));
      
    
    }
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("Enter Fitness infomation", style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.black,
        ) ,
      body: Center(
        child: Column(
          
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height:50),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox( 
                height: 50, width:500,
                child: TextField(
                  keyboardType: const TextInputType.numberWithOptions(decimal: false),
                  inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
                  controller: agecontrol,
                  decoration: InputDecoration(labelText: "Enter age",border: OutlineInputBorder()),
                  ),
              ),
            ),
            SizedBox(height:30),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height:50,width:500,
                child: TextField(
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.allow(RegExp(r'^\d+(\.\d*)?'))],
                  controller: heightcontrol,
                  decoration: InputDecoration(labelText: "Enter Height",border: OutlineInputBorder()),
                  ),
              ),
            ),
            SizedBox(height:30),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height:50,width:500,
                child: TextField(
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.allow(RegExp(r'^\d+(\.\d*)?'))],
                  controller: weightcontrol,
                  decoration: InputDecoration(labelText: "Enter Weight",border: OutlineInputBorder()),
                  ),
              ),
            ),            
            SizedBox(height:30),
            Row(mainAxisAlignment: MainAxisAlignment.center,children: [
              ElevatedButton(onPressed: () {gender="male"; setState((){});},
              style:ElevatedButton.styleFrom(backgroundColor: gender=='male'?Colors.grey:Colors.black), child: Text(" Male ",style: TextStyle(fontSize: 20,color: Colors.white),),
              ),
              SizedBox(width: 30,),
              ElevatedButton(onPressed: () {gender="Female"; setState((){});},
              style:ElevatedButton.styleFrom(backgroundColor: gender=='Female'?Colors.grey:Colors.black), child: Text("Female",style: TextStyle(fontSize: 20,color: Colors.white)),
              ),
            ],),
            SizedBox(height:20),
            Container(
              width: 225,
              decoration: BoxDecoration(color: const Color.fromARGB(255, 204, 204, 204),borderRadius:BorderRadius.circular(10)),
              child: DropdownButton(             //https://stackoverflow.com/questions/49273157/how-to-implement-drop-down-list-in-flutter
              hint: Text(' Select your activity level'), 
              value: selectedActivity,
              onChanged: (newValue) {
                setState(() {
                  selectedActivity = newValue;
                  print(selectedActivity);
                });
              },
              items: activitylvl.map((location) {
                return DropdownMenuItem(
                  value: location,
                  child: new Text(location),
                );
              }).toList(),
                        ),
            ),
            SizedBox(height:20),
            Container(
              width: 225,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: const Color.fromARGB(255, 204, 204, 204),borderRadius:BorderRadius.circular(10)),
              child: DropdownButton(             //https://stackoverflow.com/questions/49273157/how-to-implement-drop-down-list-in-flutter
              hint: Text(' Select your goal'), 
              value: selectedGoal,
              onChanged: (newValue2) {
                setState(() {
                  selectedGoal = newValue2;
                });
              },
              items: goal.map((location2) {
                return DropdownMenuItem(
                  value: location2,
                  child: new Text(location2),
                );
              }).toList(),
                        ),
            ),
            SizedBox(height: 20,),
            SizedBox(
              height: 45, width: 150,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: Colors.black),
                onPressed: (){enterChecks();},
                child: Text("Enter",style: TextStyle(fontSize:20,color: Colors.white)),),
            )
          ],
        ),
      ),
    );
  }
}