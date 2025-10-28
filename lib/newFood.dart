// ignore_for_file: camel_case_types, file_names, non_constant_identifier_names, annotate_overrides

import 'package:flutter/material.dart';
import 'package:mad_project_v1/calcCal.dart';
import 'package:mad_project_v1/fitServices.dart';
import 'package:mad_project_v1/homepage.dart';

class newfood extends StatefulWidget {
  const newfood({super.key});

  @override
  State<newfood> createState() => _newfoodState();
}

class _newfoodState extends State<newfood> {
  List<Map<String,double>> filter=[];
  final TextEditingController Searchcontrol=TextEditingController();
  void filterfunc() {
  String query = Searchcontrol.text.toLowerCase();

  setState(() {
    if (query.isEmpty) {
      filter = List.from(fitservices.b); // copy to avoid changing list from changing original
    } else {
      filter = fitservices.b.where((item) {
        return item.keys.first.toLowerCase().contains(query);
      }).toList();
    }
  });
}

  @override

  //https://www.geeksforgeeks.org/flutter/flutter-initstate/
  initState() {
    super.initState();
    filter = List.from(fitservices.b);
  }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("Please input your food", style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        ) ,
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: Searchcontrol,
                decoration: InputDecoration(
                  suffixIcon: IconButton(onPressed: (){filterfunc();}, icon: Icon(Icons.search)),
                  labelText: "Enter Term",border: OutlineInputBorder()),),
            ),
            SizedBox(height:20),
            Expanded(child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: filter.length,
              itemBuilder: (BuildContext context, int index) { return
              Center(
                child: GestureDetector(
                  onTap: () {
                    fitservices.tappedFoodIndex = fitservices.b.indexOf(filter[index]);
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>calcCal()));
                  },
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(10,8,10,0),
                    child: 
                        Container(
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color:const Color.fromARGB(184, 91, 94, 93)),
                          width: 500,
                          height: 120, 
                          child: Center(child:
                           Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                             children: [
                              Container(decoration: BoxDecoration(image:DecorationImage(image: AssetImage("assets/img/${filter[index].keys.first}.png"),fit:BoxFit.cover)),height:100,width:100,),
                               SizedBox(width: 10,),
                               Text(filter[index].keys.first,style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color:Colors.white),),
                               SizedBox(width:25)
                             ],
                           )),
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
          ],
        ),
      ),  
    );
  }
}