// ignore_for_file: camel_case_types, unnecessary_import, sized_box_for_whitespace, file_names

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mad_project_v1/fitServices.dart';
import 'package:mad_project_v1/homepage.dart';

class searchUser extends StatefulWidget {
  const searchUser({super.key});

  @override
  State<searchUser> createState() => _searchUserState();
}

class _searchUserState extends State<searchUser> {
  final TextEditingController namecontrol=TextEditingController();
  final missing = SnackBar(content: Text("Error Missing Inputs"),duration: Duration(seconds: 5),backgroundColor: Colors.red,);
  int id=-1;
  void enterChecks()
  {
    if(namecontrol.text.trim().isEmpty)
    {
      ScaffoldMessenger.of(context).showSnackBar(missing);
    }
    else{
      id=fitservices.search(namecontrol.text);
      setState(() {
        
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        iconTheme: IconThemeData(color:Colors.white),
        title: Text("Enter Target", style: TextStyle(fontWeight: FontWeight.bold,color:Colors.white)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        ) ,
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height:100),
            SizedBox( 
              height: 50, width:500,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(15,0 , 15, 0),
                child: TextField(
                  
                  controller: namecontrol,
                  decoration: InputDecoration(
                    suffixIcon:IconButton(onPressed: (){enterChecks();}, icon: Icon(Icons.search)),
                    labelText: "Enter UserName",border: OutlineInputBorder()),
                  ),
              ),
            ),
            SizedBox(height: 30,),
            Container(
              alignment: Alignment.center,
              height: 65,
              width: 200,
              child: Text("${id==-1? '':fitservices.a[id].name} ",style: TextStyle(fontSize: 60,fontWeight: FontWeight.bold,),),
            ),
            SizedBox(height:20),
            Container(
              alignment: Alignment.center,
              height: 70,
              width: 200,
              child: Text("${id==-1? '':fitservices.a[id].calLeft.floor()}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 50),),
            ),
            Text("Cals left",style: TextStyle(fontSize: 25),),
            SizedBox(height:5),
            Container(
              alignment: Alignment.center,
              height: 55,
              width: 200,
              child: Text("${id==-1? '':fitservices.a[id].points}",style: TextStyle(fontSize:50,fontWeight: FontWeight.bold),),
            ),
            Text("Points",style: TextStyle(fontSize: 25),),
            SizedBox(height: 70),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 115,height: 45,
                  child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: Colors.black),
                    onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>homepage()));
                  }, child: Text("Return",style: TextStyle(fontSize: 20),)),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
