import 'package:flutter/material.dart';
import 'package:mad_project_v1/fitServices.dart';
import 'package:mad_project_v1/homepage.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:math';

class Leaderboard extends StatefulWidget {
  const Leaderboard({super.key});

  @override
  State<Leaderboard> createState() => _LeaderboardState();
}

class _LeaderboardState extends State<Leaderboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("Top Users!!", style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        actions: [
          IconButton(onPressed: (){ 
            //https://api.flutter.dev/flutter/dart-math/Random-class.html
            var randomise=Random().nextInt(5);
            var msg="";
            if(randomise==0)
            {
              msg='I have ${fitservices.a[fitservices.index].points} Points! Get On My level Idiot!';
            }
            else if(randomise==1)
            {
              msg='The best way to predict the future is to create it - Abraham Lincoln \n I just created mine with ${fitservices.a[fitservices.index].points} points - now its your turn';
            }
            else if(randomise==2)
            {
              msg='Success is not final, failure is not fatal: It is the courage to continue that counts -Winston Churchill \n Ive reached ${fitservices.a[fitservices.index].points} points. Care to join me?';
            }
            else if(randomise==3)
            {
              msg='Do not wait to strike till the iron is hot; but make it hot by striking - William Butler Yeats \n Ive reached ${fitservices.a[fitservices.index].points} points, Lets Strike some iron together';
            }
            else if(randomise==4)
            {
              msg='Quality means doing it right when no one is looking - Henry Ford \n Ive reached ${fitservices.a[fitservices.index].points} points, but lets stay resillient, even if we are off the leaderboard!';
            }
            //https://pub.dev/packages/share_plus
            SharePlus.instance.share(
            ShareParams(text: msg)
          );
            
          }, icon: Icon(Icons.share))
        ],
        ) ,
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height:20),
            Expanded(child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: fitservices.a.length,
              itemBuilder: (BuildContext context, int index) { return
              Center(
                child: GestureDetector(
                  onTap: () {
                    //Potential to add functionality here
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),
                      color: index==0?Colors.yellowAccent:index==1? Color.fromARGB(255, 222, 222, 222):index==2?Colors.amber:const Color.fromARGB(99, 75, 211, 211)),
                    width: 500,
                    height: 60, 
                      child: Center(child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("No ${index+1}: ${fitservices.leaderboard[index]["name"]} - ${fitservices.leaderboard[index]["points"]} Points! ",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                          index==0?Icon(Icons.emoji_events,color: Colors.amber,):SizedBox(height: 0,width: 0,)
                        ],
                      )),
                  )
                ),
              ));
              }
            )),
            SizedBox(
              height: 45,width: 115,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: Colors.black),
                onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>homepage()));}, child: Text("Return",style: TextStyle(fontSize:20),)),
            ),
            SizedBox(height: 20,)
          
          ],
        ),
      ),  
    );
  }
}