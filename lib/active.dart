import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mad_project_v1/workout.dart';
import 'fitServices.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class Active extends StatefulWidget {
  const Active({super.key});

  @override
  State<Active> createState() => _ActiveState();
}

class _ActiveState extends State<Active> {

  final TextEditingController activeControl=TextEditingController();
  
  void calc()
  {
    var burned=fitservices.activities[fitservices.tappedActivity]["cal"]*double.parse(activeControl.text);
    fitservices.updateCalAct(burned, double.parse(activeControl.text));
  }
  //fitservices.activities[fitservices.tappedActivity]["link"]
  
  //https://pub.dev/packages/youtube_player_flutter
  final _controller = YoutubePlayerController.fromVideoId(
  videoId: (Uri.parse(fitservices.activities[fitservices.tappedActivity]["link"])).queryParameters['v']!,
  autoPlay: false,
  params: const YoutubePlayerParams(showFullscreenButton: true),
);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        iconTheme: IconThemeData(color:Colors.white),
        title: Text("${fitservices.activities[fitservices.tappedActivity]["name"]}", style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        ) ,
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height:50),
            Center(child: Text("${fitservices.activities[fitservices.tappedActivity]["cal"]} Calories/min",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),)),
            SizedBox(height: 20,),

            SizedBox(
              height: 300,
              width: 450,
              child: YoutubePlayerScaffold(
                controller: _controller,
                aspectRatio: 16 / 9,
                builder: (context, player) {
                  return Column(
                    children: [
                      player,
                      Text('Youtube Player'),
                    ],
                  );
                },
              )
            ),

            SizedBox(height:30),
            SizedBox(
              height:70,width:500,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  keyboardType: const TextInputType.numberWithOptions(decimal: false),
                  inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],                
                  controller: activeControl,
                  decoration: InputDecoration(labelText: "Enter Active Time",border: OutlineInputBorder()),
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
                    Navigator.push(context,MaterialPageRoute(builder: (context)=>WorkOut()));},
                    child: Text("Add",style: TextStyle(fontSize: 20),)),
                ),
                  SizedBox(width: 20,),
                SizedBox(
                  height: 45,width: 115,
                  child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor:Colors.black),
                    onPressed: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>WorkOut()));}, child: Text("Return",style: TextStyle(fontSize: 20))),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
