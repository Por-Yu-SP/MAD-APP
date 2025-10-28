// ignore_for_file: camel_case_types, deprecated_member_use

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'fitServices.dart';
import 'homepage.dart';
class logchart extends StatefulWidget {
  const logchart({super.key});

  @override
  State<logchart> createState() => _logchartState();
}

class _logchartState extends State<logchart> {

  DateTime? selectedDate;

  // https://api.flutter.dev/flutter/material/showDatePicker.html
  Future<void> _selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day),
      firstDate: DateTime(2025),
      lastDate: DateTime(2027),
    );
    fitservices.filterLogs(pickedDate);
    setState(() {
      
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("History", style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        actions: [IconButton(icon: Icon(Icons.calendar_month),onPressed: () {
            _selectDate();
          },),],
        ) ,
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(10,50 , 20, 0),
              //BELOW ARE SOURECS FOR FLCHARTS
              // /https://blog.logrocket.com/build-beautiful-charts-flutter-fl-chart/

              child: LineChart(
                LineChartData(
                  minY:0,

                  titlesData: FlTitlesData(
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false), //block the axis from showing
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false), //block the axis from showing
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        
                        interval: 120,
                        showTitles: true,
                        reservedSize: 55,
                        getTitlesWidget: (value, _){
                          final int hour=((value/60).floor()); //convert min to hrs
                          final int min = (value % 60).toInt();
                          return Text('${hour.toString().padLeft(2, '0')}:${min.toString().padLeft(2, '0')}');
                        }
                      )
                    )
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: fitservices.spots,                  //Date here
                      isCurved: false,                // Disable this cuz its stupid and causes weird glitches
                      dotData: FlDotData(show: true), // show coords dots
                      color: Colors.black,            // line color 
                    ),
                  ],
                )
              ),
            ),
          ),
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
                      style: FilledButton.styleFrom(backgroundColor: const Color.fromARGB(255, 0, 0, 0),),
                      onPressed: (){showDialog(context: context, builder: (context){
                      return AlertDialog(
                        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                        title: Text("Confirm"),
                        content: Text("Please confirm if you want to delete",),
                        actions: [
                          FilledButton(
                            style: FilledButton.styleFrom(backgroundColor: Colors.black),
                            onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>logchart()));}, child: Text("Cancel")),
                          SizedBox(width: 20,),
                          FilledButton(
                          style: FilledButton.styleFrom(backgroundColor: Colors.black),  
                          onPressed: ()
                          {
                            fitservices.deleteAll();
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>homepage()));
                          }, child: Text("Confirm"))
                        ]
                      );
                    });}, child: Text("Clear all logs",style:TextStyle(color: Colors.white))),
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

                      style: FilledButton.styleFrom(backgroundColor: const Color.fromARGB(255, 0, 0, 0),),
                      onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>homepage()));}, child: Text("Return to home"))),
                ],
              ),
              SizedBox(height: 20,)
        ],
      )
      );
  }
}