// ignore_for_file: camel_case_types, avoid_unnecessary_containers, file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:mad_project_v1/homepage.dart';
import 'fitServices.dart';

class logs extends StatefulWidget {
  const logs({super.key});

  @override
  State<logs> createState() => _logsState();
}

class _logsState extends State<logs> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        title: Text("Please input your food", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 141, 255, 110),
        ) ,
      body: Center(
        child: Container(
          decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF00C852),Color(0xFF64DD17),Color(0xFFB9F6CA)]
                  ,begin: Alignment.topCenter,
                  end:Alignment.bottomCenter,
                  )
              ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height:20),
              Expanded(child: Container(
                child: ListView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: fitservices.c.length,
                  itemBuilder: (BuildContext context, int index) { 
                  return
                  Center(
                    child: 
                       Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Container(
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: Color.fromARGB(138, 0, 255, 234), 
                          
                          boxShadow: [
                            BoxShadow(
                              color: const Color.fromARGB(255, 0, 172, 240).withOpacity(0.7),
                              spreadRadius: 3,
                              blurRadius: 8,
                              offset: Offset(3, 3), // changes position of shadow
                            ),
                          ],
                          
                          ),
                        width: 500,
                        height: 60, 
                          child: Center(child: Column(
                            children: [
                              Text("${fitservices.c[index]["time"]}",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color:Colors.black),),
                              Text( "${fitservices.c[index]["food"]} ${fitservices.c[index]["grams"]}g ${fitservices.c[index]["cal"].floor()} Cals",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color:Colors.black),),
                            ],
                          )),
                      )
                    ));
                  }
                ),
              )),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), 
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.7),
                            spreadRadius: 3,
                            blurRadius: 8,
                            offset: Offset(3, 3), // changes position of shadow
                          ),],),
                    child: FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: const Color.fromARGB(255, 0, 118, 71),),
                      onPressed: (){showDialog(context: context, builder: (context){
                      return AlertDialog(
                        backgroundColor: Colors.lightBlue,
                        title: Text("Confirm"),
                        content: Text("Please confirm if you want to delete",),
                        actions: [
                          Container(
                            child: FilledButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>logs()));}, child: Text("Cancel"))),
                          SizedBox(width: 20,),
                          FilledButton(onPressed: ()
                          {
                            fitservices.deleteAll();
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>homepage()));
                          }, child: Text("Confirm"))
                        ]
                      );
                    });}, child: Text("Clear all logs")),
                  ),
                  SizedBox(width: 20,),
                  Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), 
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.7),
                            spreadRadius: 3,
                            blurRadius: 8,
                            offset: Offset(3, 3), // changes position of shadow
                          ),],),
                    child: FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: const Color.fromARGB(255, 0, 118, 71),),
                      onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>homepage()));}, child: Text("Return to home"))),
                ],
              ),
              SizedBox(height: 20,)
            ],
          ),
        ),
      ),  
    );
  }
} 
