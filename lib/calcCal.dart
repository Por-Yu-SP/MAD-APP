// ignore_for_file: camel_case_types, file_names, unnecessary_string_interpolations

import 'package:flutter/material.dart';
import 'package:mad_project_v1/newFood.dart';
import 'fitServices.dart';
import 'package:flutter/services.dart';

class calcCal extends StatefulWidget {
  const calcCal({super.key});

  @override
  State<calcCal> createState() => calcCalState();
}

class calcCalState extends State<calcCal> {
  final TextEditingController gramscontrol=TextEditingController();
  final added = SnackBar(content: Text("Successfully added food",style: TextStyle(color:Colors.black),),duration: Duration(seconds: 5),backgroundColor: const Color.fromARGB(255, 0, 227, 252),);
  void calc()
  {
    var grams=int.parse(gramscontrol.text);
    fitservices.updateCal(grams);

    ScaffoldMessenger.of(context).showSnackBar(added);
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        iconTheme: IconThemeData(color:Colors.white),
        title: Text("${fitservices.b[fitservices.tappedFoodIndex].keys.first}", style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        ) ,
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height:50),
            Center(child: Text("${fitservices.b[fitservices.tappedFoodIndex].values.first} Calories/100g",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),)),
            SizedBox(height: 20,),
            Container(decoration: BoxDecoration(
              borderRadius:BorderRadius.circular(20) ,
              image:DecorationImage(image: AssetImage("assets/img/${fitservices.b[fitservices.tappedFoodIndex].keys.first}.png"),fit:BoxFit.cover)),height:300,width:300,),
            SizedBox(height:30),
            SizedBox(
              height:70,width:500,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  keyboardType: const TextInputType.numberWithOptions(decimal: false),
                  inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],                
                  controller: gramscontrol,
                  decoration: InputDecoration(labelText: "Enter Serving Size (grams)",border: OutlineInputBorder()),
                  ),
              ),
            ),
            SizedBox(height:20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 45,width: 115,
                  child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor:Colors.black),
                    onPressed: (){calc();
                    Navigator.push(context,MaterialPageRoute(builder: (context)=>newfood()));},
                    child: Text("Add",style: TextStyle(fontSize: 20),)),
                ),
                  SizedBox(width: 20,),
                SizedBox(
                  height: 45,width: 115,
                  child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor:Colors.black),
                    onPressed: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>newfood()));}, child: Text("Return",style: TextStyle(fontSize: 20))),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}