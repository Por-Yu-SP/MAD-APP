// ignore_for_file: prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:mad_project_v1/homepage.dart';
import 'fitServices.dart';
import 'package:flutter/services.dart';
import 'signIn.dart';

class Updateprofile extends StatefulWidget {
  const Updateprofile({super.key});

  @override
  State<Updateprofile> createState() => _UpdateprofileState();
}

class _UpdateprofileState extends State<Updateprofile> {
  final List<String> activitylvl=["Light (Rarely/Never)","Moderate (3-5 days/week)","Active (Daily Exercise)"];
  var selectedActivity;
  var selectedGoal;
  final List<String> goal=[" Lose Wieght"," Maintain Weight"," Gain Weight"];
  final TextEditingController agecontrol=TextEditingController();
  final TextEditingController weightcontrol=TextEditingController();
  final TextEditingController heightcontrol=TextEditingController();
  final missing = SnackBar(content: Text("Error Missing Inputs"),duration: Duration(seconds: 5),backgroundColor: Colors.red,);
  final parsefail = SnackBar(content: Text("Error Value not interger"),duration: Duration(seconds: 5),backgroundColor: Colors.red,);
  

  
  void enterChecks()
  {
    if(agecontrol.text.trim().isEmpty||weightcontrol.text.trim().isEmpty||heightcontrol.text.trim().isEmpty)
    {
      ScaffoldMessenger.of(context).showSnackBar(missing);
    }
    else
    {
      fitservices.age=int.parse(agecontrol.text);
      fitservices.weight=double.parse(weightcontrol.text);
      fitservices.height=double.parse(heightcontrol.text);
   
      if(selectedActivity==activitylvl[0]) {
        fitservices.activity='Light';
      }
      if(selectedActivity==activitylvl[1]) {
        fitservices.activity="Moderate";
      }
      if(selectedActivity==activitylvl[2]) {
        fitservices.activity="Active";
      }
      if(selectedGoal==goal[0]){
        fitservices.goal="lose";
      }
      if(selectedGoal==goal[1]){
        fitservices.goal="maintain";
      }
      if(selectedGoal==goal[2]){
        fitservices.goal="gain";
      }
      fitservices.upgradeProfile();
      
      Navigator.push(context,MaterialPageRoute(builder: (context)=> SignIn()));
      
    
    }
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        iconTheme: IconThemeData(color: Colors.red),//To make the back button on appbar white cuz the background is black so cannot see
        title: Text("Enter Fitness infomation", style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),textAlign: TextAlign.center,),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        actions: [
          IconButton(
            onPressed: (){
            showDialog(context: context, builder: (context){
                      return AlertDialog(
                        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                        title: Text("Confirm"),
                        content: Text("Please confirm DELETE PROFILE, \nthis action CANNOT be reversed",),
                        actions: [
                          FilledButton(
                            style: FilledButton.styleFrom(backgroundColor: Colors.black),
                            onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>Updateprofile()));}, child: Text("Cancel")),
                          SizedBox(width: 20,),
                          FilledButton(
                          style: FilledButton.styleFrom(backgroundColor: Colors.red),  
                          onPressed: ()
                          {
                            fitservices.delProfiled();
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>SignIn()));
                          }, child: Text("Confirm"))
                        ]
                      );
            });
          }, icon: Icon(Icons.delete_forever))
        ],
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
            SizedBox(height:20),
            Container(
              alignment: Alignment.center,
              width: 225,
              decoration: BoxDecoration(color: const Color.fromARGB(255, 204, 204, 204),borderRadius:BorderRadius.circular(10)),
              child: DropdownButton(             //https://stackoverflow.com/questions/49273157/how-to-implement-drop-down-list-in-flutter
              hint: Text(' Select activity level'), 
              value: selectedActivity,
              onChanged: (newValue) {
                setState(() {
                  selectedActivity = newValue;
                });
              },
              items: activitylvl.map((location) {
                return DropdownMenuItem(
                  value: location,
                  child: Text(location),
                );
              }).toList(),
                        ),
            ),
            SizedBox(height: 20,),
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
                  child: Text(location2),
                );
              }).toList(),
                        ),
            ),
            SizedBox(height: 100,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: SizedBox(
                    height: 45, width: 150,
                    child: FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: Colors.black),
                      onPressed: (){enterChecks();},
                      child: Text("Enter",style: TextStyle(fontSize: 20)),),
                  ),
                ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: SizedBox(height: 45, width: 150,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: Colors.black),
                onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>homepage()));},
                child: Text("Return",style: TextStyle(fontSize: 20),),)
                  ),
            )
              ],
            ),
          ],
        ),
      ),
    );
  }
}