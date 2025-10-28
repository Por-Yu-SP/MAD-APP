import 'package:flutter/material.dart';
import 'package:mad_project_v1/active.dart';
import 'fitServices.dart';
import 'homepage.dart';



class WorkOut extends StatefulWidget {
  const WorkOut({super.key});

  @override
  State<WorkOut> createState() => _WorkOutState();
}

class _WorkOutState extends State<WorkOut> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("Enter your Activity", style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.black,
        ) ,
      body: Column(
        children: [
          Expanded(child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: fitservices.activities.length,
              itemBuilder: (BuildContext context, int index) { return
              Center(
                child: GestureDetector(
                  onTap: () 
                  {
                    fitservices.tappedActivity=index;
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Active()));
                  },
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(10,8,10,0),
                    child: Container(
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color:const Color.fromARGB(184, 91, 94, 93)),
                        width: 400,
                        height: 120, 
                        child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Container(decoration: BoxDecoration(image:DecorationImage(image: AssetImage("assets/img/${fitservices.activities[index]["name"]}.png"),fit:BoxFit.cover)),height:100,width:100,),
                            SizedBox(width: 10,),
                            Text(fitservices.activities[index]["name"],style: TextStyle(color:Colors.white,fontSize: 30,fontWeight: FontWeight.bold),),
                            SizedBox(width: 25,),
                          ],
                        ),
                      ),
                    )
                ),
              );
              }
            )),
            SizedBox(height: 10,),
            SizedBox(
              width: 115,height: 45,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: Colors.black),
                onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>homepage()));}, child: Text("Return",style: TextStyle(fontSize: 20),)),
            ),
            SizedBox(height: 10,),
      ],),
    );
  }
}