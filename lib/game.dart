// ignore_for_file: prefer_interpolation_to_compose_strings, unnecessary_string_interpolations

import 'package:flutter/material.dart';
import 'homepage.dart';
import 'dart:math';

class Game extends StatefulWidget {
  const Game({super.key});

  @override
  State<Game> createState() => _GameState();
}

class _GameState extends State<Game> {
    int no1=0,no2=0,no3=0,no4=0,no5=0,on=0,streak=0,seed=0,answer=0,x=0;
    String field="";
    final TextEditingController answerControl=TextEditingController();
    final missing = SnackBar(content: Text("Error Missing Inputs"),duration: Duration(seconds: 5),backgroundColor: Colors.red,);
    final correct = SnackBar(content: Text("Your Answer is Correct!"),duration: Duration(seconds: 3),backgroundColor: Colors.green,);
    
    void start()
    {
        on=1;
        no1=Random().nextInt(50);
        no2=Random().nextInt(50);
        no3=Random().nextInt(50);
        no4=Random().nextInt(50);
        no5=Random().nextInt(50);
        setState(() {
          
        });
        //https://api.flutter.dev/flutter/dart-async/Future/Future.delayed.html
        Future.delayed(const Duration(seconds: 5), () {
            on=0;
            seed=Random().nextInt(5);
            if(seed==0)
            {
                field="1st num + 3rd num = ?";
            }
            else if(seed==1)
            {
                field="What is the 4th number ?";
            }
            else if(seed==2)
            {
                field="3rd num - 5th num = ?";
            }
            else if(seed==3)
            {
                field="2x + 5 = ? if the 2nd number is x";
            }
            else if(seed==4)
            {
                field="Is the 5th number even or odd? 1 for odd 0 for even";
            }
            setState(() {
              
            });
        });
    }
    void enter()
    {
        if(answerControl.text.isEmpty)
        {
            ScaffoldMessenger.of(context).showSnackBar(missing);
        }
        else{
            if(seed==0)
            {
                answer=no1+no3;
            }
            else if(seed==1)
            {
                answer=no4;
            }
            else if(seed==2)
            {
                answer=no3-no5;
            }
            else if(seed==3)
            {
                answer=2*no2+5;
            }
            else if(seed==4)
            {
                answer=no5%2;
            }
            
            if(answer==int.parse(answerControl.text))
            {
                streak++;
                ScaffoldMessenger.of(context).showSnackBar(correct);

            }
            else{
                var wrong = SnackBar(content: Text("Your Answer is wrong! Perform $x Push-Ups!"),duration: Duration(seconds: 3),backgroundColor: Colors.red,);
                x=Random().nextInt(10)+1; //random number from 1-10
                streak=0;
                ScaffoldMessenger.of(context).showSnackBar(wrong);
            }
            if(streak==10)
            {
                streak=0;

            }
            setState(() {
              answerControl.clear();
            });
            Future.delayed(const Duration(seconds: 5), () {start();});
        }
    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            iconTheme: IconThemeData(color: Colors.white),
            title: Text("Gaming!",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
            backgroundColor: Colors.black,
            ),
        body: Center(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20,),
                  Container(
                    decoration: BoxDecoration(color: Colors.grey,borderRadius: BorderRadius.circular(10)),
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Text("You are on a $streak Streak",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
                    ),),
                  SizedBox(height: 20,),
                  on==1?Text("$no1 , $no2 , $no3 , $no4 , $no5",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),):Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text("$field", style: TextStyle(fontSize: 23,fontWeight: FontWeight.bold),),
                  ),
                  SizedBox(height: 10,),
                 
                  SizedBox(
                    height: 70,width: 350,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextField(controller: answerControl,decoration: InputDecoration(labelText: "Enter Answer",suffixIcon: IconButton(onPressed: (){enter();}, icon: Icon(Icons.send_sharp))),),
                    )),
                      SizedBox(height: 200,),
                  SizedBox(
                    height: 45, width: 150,
                    child: FilledButton(onPressed: (){start();},style: FilledButton.styleFrom(backgroundColor: Colors.black) ,child: Text("Start",style: TextStyle(color:Colors.white,fontSize: 20,fontWeight: FontWeight.bold),)))
              ],
          ),
        ),
        bottomNavigationBar: Container(
          color: const Color.fromARGB(255, 0, 0, 0),
          child: IconButton(onPressed: (){
            Navigator.push(context,MaterialPageRoute(builder: (context)=>homepage()));
          }, 
          color: Colors.white,
          icon: Icon(Icons.home)),
        ),
    );
  }
}

