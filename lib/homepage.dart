// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:mad_project_v1/fitServices.dart';
import 'package:mad_project_v1/game.dart';
import 'package:mad_project_v1/leaderboard.dart';
import 'package:mad_project_v1/logchart.dart';
import 'package:mad_project_v1/updateprofile.dart';
import 'package:mad_project_v1/userSearch.dart';
import 'package:mad_project_v1/workout.dart';
import 'signIn.dart';
import 'newFood.dart';
import 'map.dart';

class homepage extends StatefulWidget {
  const homepage({super.key});

  @override
  State<homepage> createState() => _homepageState();
}

class _homepageState extends State<homepage> {
  void refreshday()
  {
    fitservices.calcPt();
    fitservices.calcCal();
    fitservices.percentage();  
    setState(() {
      
    });
  }
  final morePt=SnackBar(content: Text("Get to 30 points to unlock Mind Excercises"),duration: Duration(seconds:3 ),backgroundColor: Colors.red,);
  
  void pushFunc(int input)
  {
    if(input==0)
    {
      fitservices.filterLogs(DateTime.now());
      Navigator.push(context, MaterialPageRoute(builder: (context)=>logchart()));
    }
    if(input==1)
    {
      fitservices.sort();
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Leaderboard()));
    }
    if(input==2)
    {
      Navigator.push(context, MaterialPageRoute(builder: (context)=>newfood()));
    }
    if(input==3)
    {
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Updateprofile()));
    }
    if(input==4)
    {
      Navigator.push(context,MaterialPageRoute(builder: (context)=>searchUser()));
    }
  }
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          Padding(
            padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
            child: IconButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>map()));}, icon: Icon(Icons.map)),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
            child: IconButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>SignIn()));}, icon: Icon(Icons.exit_to_app)),
          ),
        ],
        title: Text("Welcome to BitFit", style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white)),
        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 0, 0, 0),
        ) ,
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            //image: DecorationImage(image: AssetImage("assets/img/mainpage.jpg"),fit: BoxFit.cover),
          ),
          child: Container(
            decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color.fromARGB(255, 255, 255, 255),Color.fromARGB(255, 255, 255, 255),Color.fromARGB(255, 255, 255, 253)]
                  ,begin: Alignment.topCenter,
                  end:Alignment.bottomCenter,
                  )
              ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20,width: 300,),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10,0,10,0),
                  child: 
                    GestureDetector(
                      onTap: (){
                        if(fitservices.a[fitservices.index].points>=30)
                        {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Game()));
                        }
                        else{
                          ScaffoldMessenger.of(context).showSnackBar(morePt);
                        }
                      },
                      child: Container(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(5, 5, 0, 0),
                          child: Text("Welcome,\n${fitservices.a[fitservices.index].name}",textAlign: TextAlign.start,style: TextStyle(fontSize: 50,fontWeight: FontWeight.bold),), 
                        ),
                      ),
                    ),
                ),

                SizedBox(height: 30,),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color:Color.fromARGB(255,200, 200, 200) ,),
                  height:200,width:320,child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Stack(
                            alignment: Alignment.center,
                            children:[ 
                              SizedBox(height:150,width:150,child: CircularProgressIndicator(
                              backgroundColor: const Color.fromARGB(200, 135, 135, 135),  
                              value:fitservices.percent,color: const Color.fromARGB(255, 33, 33, 33),strokeWidth: 20.0,)),
                              Center(child: Text("${(fitservices.percent*100).floor()}%", style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),))
                          ]),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            SizedBox(height: 45,),
                            Padding(
                              padding: EdgeInsets.fromLTRB(10, 0, 5, 0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text("${fitservices.a[fitservices.index].calLeft.floor()}",style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                                  SizedBox(width: 8,),
                                  Text("Cals",style: TextStyle(fontSize:20,fontWeight: FontWeight.bold),textAlign: TextAlign.center,)
                                ],
                              ),
                            ),
                            SizedBox(height: 0,),
                            Padding(
                              padding: EdgeInsets.fromLTRB(10, 0, 5, 0),
                              child: Row(
                                children: [
                                  Text("${fitservices.a[fitservices.index].points}",style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                                  SizedBox(width: 8,),
                                  Text("Pts",style: TextStyle(fontSize:20,fontWeight: FontWeight.bold),textAlign: TextAlign.center,)
                                ],
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  )),
                ),
                SizedBox(height:15),
                Transform.rotate(angle:-0.78539,child: IconButton(
                  iconSize: 75,
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>WorkOut()));
                  }, 
                  icon: Icon(Icons.fitness_center_rounded),)),
                SizedBox(height:15),
                SizedBox(
                  height: 45, width: 150,
                  child: ElevatedButton(onPressed: (){refreshday();},
                  style: ElevatedButton.styleFrom(  
                    backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                    shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),)
                  ), 
                  child: SizedBox(height:40,width:200,child: Center(child: Text("New Day",
                  style: TextStyle(fontWeight: FontWeight.w700,fontSize: 20,color:Colors.white)),))),
                )
              ],
            ),
          ),
        ),
      ),  
        bottomNavigationBar: BottomNavigationBar(
          selectedItemColor: Colors.grey,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          onTap: (value){pushFunc(value);},
          backgroundColor: Color.fromARGB(255, 0, 0, 0),
          items: [
            BottomNavigationBarItem(icon: Icon(
                Icons.person,
                size: 20.0,
                color: Colors.white,
              ),
            label: "Check History"
            ),
            BottomNavigationBarItem(icon: Icon(
                Icons.list,
                size: 20.0,
                color: Colors.white,
              ),
            label: "Check Leaderboard",
            
            ),
            BottomNavigationBarItem(icon: Icon(
                Icons.add,
                size: 20.0,
                color: Colors.white,
              ),
            label: "Add Item",
            
            ),
            BottomNavigationBarItem(icon: Icon(
                Icons.settings,
                size: 20.0,
                color: Colors.white,
              ),
            label: "Settings"
            ),
            BottomNavigationBarItem(icon: Icon(
                Icons.search,
                size: 20.0,
                color: Colors.white,
              ),
            
            label: "Search User",
            ),

          ],
        ),
    );
  }
}