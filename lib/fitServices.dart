
// ignore_for_file: unused_local_variable, camel_case_types, avoid_print, prefer_is_empty, file_names
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fl_chart/fl_chart.dart';
class Profile {
    String name="",email="",password="",activity="",goal="";
    String? gender="";
    double height=0,weight=0,calLeft=0;
    int age=0,points=0;
  // Constructor - will run when creating an Art object
    Profile (this.name, this.email,  this.password, this.gender,this.activity,this.height,this.weight,this.age,this.calLeft,this.points,this.goal); 
}

class fitservices {

  static CollectionReference profiledata = FirebaseFirestore.instance.collection('profiledata');
  static CollectionReference allLogs = FirebaseFirestore.instance.collection('alllog');
  static double percent=0;
  static List<Profile> a=[];
  static String name="";
  static String email="";
  static String password="";
  static int age=0;
  static double height=0;
  static double weight=0;
  static String? gender="";
  static String activity="";
  static int index=0;
  static double cal=0;
  static int tappedFoodIndex=0;
  static String goal="";
  static List<Map<String,double>> b=[
    {"Rice":130.0,},
    {"Chicken":165.0},
    {"Toast":265},
    {"Pork":242},
    {"Pasta":131},
    {"Apple":52},
    {"Egg":155},
    {"Noodles":138}
  ];
  static List<Map<String,dynamic>> activities=[
    {"name":"Run","cal":11,"link":"https://www.youtube.com/watch?v=T0motoUoUnw"},
    {"name":"Swim","cal":9,"link":"https://www.youtube.com/watch?v=tRa3fOlnN7k"},
    {"name":"BasketBall","cal":9,"link":"https://www.youtube.com/watch?v=bG563p_moiE"},
    {"name":"WeightLifting","cal":4,"link":"https://www.youtube.com/watch?v=hJDqffL1EmQ"},
    {"name":"Stairs","cal":7,"link":"https://www.youtube.com/watch?v=y0zGTCPk3mA"},
    {"name":"Cycle","cal":9,"link":"https://www.youtube.com/watch?v=GyLlw1CgXf8"},
    {"name":"Rowing","cal":9,"link":"https://www.youtube.com/watch?v=YmoqjFRpu8A"},
    
  ];
  static var tappedActivity=0;


  static List <Map<String,dynamic>> c=[];
  static double progpercent=0;
  static int points=0;
  static List<Map<String,dynamic>> leaderboard=[];
  static List<Map<String,dynamic>> filteredLogs=[];
  static List<FlSpot> spots = [];

  static Future<void> getAllProfile()
  async{
    a.clear();
    c.clear();
    QuerySnapshot qs=await profiledata.get();
    for (int i = 0; i < qs.docs.length; i++) {
    DocumentSnapshot doc = qs.docs[i];
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;   
    a.add(Profile(data["name"],data["email"],data["password"],data["gender"],data["activity"],(data["height"] as num ).toDouble(),(data["weight"] as num).toDouble(),data["age"],(data["calLeft"] as num).toDouble(),data["points"],data["goal"]));
    
    }
  }


  static void delProfiled()
  async{
    QuerySnapshot qs=await profiledata.limit(1).where('email',isEqualTo: a[index].email).get();
    DocumentSnapshot doc=qs.docs[0];
    doc.reference.delete();
    deleteAll();
    a.removeAt(index);
  }

static void filterLogs(DateTime? selected) {
  filteredLogs.clear();
  spots.clear();

  DateTime now = selected??DateTime.now();
  DateTime startOfDay = DateTime(now.year, now.month, now.day);
  DateTime endOfDay = startOfDay.add(const Duration(days: 1));

  List<Map<String, dynamic>> todayLogs = [];

  for (var log in c) {
    DateTime time = DateTime.parse(log['time']);
    if (time.isAfter(startOfDay) && time.isBefore(endOfDay)) {
      todayLogs.add({
        "time": time,
        "cal": (log["cal"] as num).toDouble()
      });
    }
  }

  for (int i = 0; i < todayLogs.length - 1; i++) {
    int minIndex = i;
    for (int j = i + 1; j < todayLogs.length; j++) {
      if (todayLogs[j]["time"].isBefore(todayLogs[minIndex]["time"])) {
        minIndex = j;
      }
    }
    if (minIndex != i) {
      var temp = todayLogs[i];
      todayLogs[i] = todayLogs[minIndex];
      todayLogs[minIndex] = temp;
    }
  }


  double total = 0;
  for (var log in todayLogs) {
    total += log["cal"];
    filteredLogs.add({
      "time": log["time"],
      "cal": total
    });

    double x = log["time"].hour * 60 + log["time"].minute + log["time"].second / 60;
    spots.add(FlSpot(x, total));
  }
}
  static int search(String input)
  {
    for(int i=0;i<a.length;i++)
    {
      if(input==a[i].name)
      {
        return i;
      }
    }
    return -1;
  }

  static void percentage()
  {
    if(a[index].gender=="male")
    {
      cal=10*a[index].weight+6.25*a[index].height-5*a[index].age+5;
      if(a[index].activity=="Active")
      {
        cal*=1.725;
      }
      if(a[index].activity=="Moderate")
      {
        cal*=1.55;
      }
      if(a[index].activity=="Light")
      {
        cal*=1.2;
      }
    }
    else{
      cal=10*a[index].weight+6.25*a[index].height-5*a[index].age-161;
      if(a[index].activity=="Active")
      {
        cal*=1.725;
      }
      if(a[index].activity=="Moderate")
      {
        cal*=1.55;
      }
      if(a[index].activity=="Light")
      {
        cal*=1.2;
      }
    }

    percent=1-a[index].calLeft/cal.toDouble();
    if(percent>1)
    {
      percent=1;
    }
    if(percent<0)
    {
      percent=0;
    }
  }
  static void calcPt()
  async{
    points=a[index].points;
    if(a[index].gender=="male")
    {
      cal=10*a[index].weight+6.25*a[index].height-5*a[index].age+5;
      if(a[index].activity=="Active")
      {
        cal*=1.725;
      }
      if(a[index].activity=="Moderate")
      {
        cal*=1.55;
      }
      if(a[index].activity=="Light")
      {
        cal*=1.2;
      }
    }
    else{
      cal=10*a[index].weight+6.25*a[index].height-5*a[index].age-161;
      if(a[index].activity=="Active")
      {
        cal*=1.725;
      }
      if(a[index].activity=="Moderate")
      {
        cal*=1.55;
      }
      if(a[index].activity=="Light")
      {
        cal*=1.2;
      }
    }
    
    if(a[index].goal=="maintain")
    {
      if((a[index].calLeft<(cal*0.05))&&(a[index].calLeft>(cal*-0.05)))
      {
      
        points++;
      } 
    }
    if(a[index].goal=="lose")
    {
      
      if((a[index].calLeft<(cal*0.1))&&(a[index].calLeft>(cal*0)))
      {
     
        points++;
      } 
    }
    if(a[index].goal=="gain")
    {
      
      if((a[index].calLeft<(cal*0))&&(a[index].calLeft>(cal*-0.1)))
      {

        points++;
      } 
    }
    a[index].points=points;
    QuerySnapshot qs = await profiledata.limit(1).where("email", isEqualTo: a[index].email).get();
    DocumentSnapshot doc = qs.docs[0];
    doc.reference.update({
      "points":points
    });
    
  }
  static getlogs()
  async{
    c.clear();
    QuerySnapshot qs2 = await allLogs.where("Id", isEqualTo: a[index].email).get();

    for(int i=0;i<qs2.docs.length;i++)
    {
      DocumentSnapshot doc2 = qs2.docs[i];
      Map<String, dynamic> data2 = doc2.data() as Map<String, dynamic>;   

        c.add({
        "Id":data2["Id"], //This is to match the logs to the respective profile
        "time":data2["time"],  //https://api.flutter.dev/flutter/dart-core/DateTime-class.html
        "food":data2["food"],
        "grams":data2["grams"],
        "cal":data2["cal"],
        });
      
    }
  }
  static addLog(String food,int grams,double cal)
  async{
    print("addlog");
    print("addlog");
    print("addlog");
    print("addlog");
    print("addlog");

    c.add({
      "Id":a[index].email, //This is to match the logs to the respective profile
      "time":DateTime.now().toString(),  //https://api.flutter.dev/flutter/dart-core/DateTime-class.html
      "food":food,
      "grams":grams,
      "cal":cal,
    });
    final DocumentReference dr= await allLogs.add({
      "Id":a[index].email,
      "time":DateTime.now().toString(),  
      "food":food,
      "grams":grams,
      "cal":cal,
    });


  }

  static void newProfile()
  async{
    a.add(Profile(name,email,password,gender,activity,height,weight,age,0,0,"maintain"));
    for (int i=0;i<a.length;i++)
    {
      if(a[i].email==email)
      {
        if(a[i].password==password)
        {
          index=i;
        }
      }
    }
    calcCal();
    final DocumentReference dr = await profiledata.add({
      "name":name,
      "email":email,
      "password":password,
      "gender":gender,
      "activity":activity,
      "height":height,
      "weight":weight,
      "age":age,
      "calLeft":cal,
      "points":points,
      "goal":goal,
    });
    
    dr.id;
    for (int i=0;i<a.length;i++)
    {
      print(a[i].calLeft);
    }
  }
  static void upgradeProfile()
  async{
    a[index].age=age;
    a[index].height=height;
    a[index].activity=activity;
    a[index].weight=weight;
    a[index].goal=goal;
    QuerySnapshot qs = await profiledata.limit(1).where("email", isEqualTo: a[index].email).get();
    DocumentSnapshot doc = qs.docs[0];
    doc.reference.update({
      "age":age,
      "height":height,
      "activity":activity,
      "weight":weight,
      "goal":goal,
    });

  }
  static bool verifypass(String email, String password)
  {
    for (int i=0;i<a.length;i++)
    {
      if(a[i].email==email)
      {
        if(a[i].password==password)
        {
          index=i;
          fitservices.percentage();
          return true;
        }
      }
    }
    return false;
  }

  static void sort()
  {
    List<Profile> unsorted=List.from(a);
    List<Map<String, dynamic>> leaderboardlocal = [];
    int highest=0;
    while(unsorted.length!=0)
    { 
      highest=0;
      for(int i=1;i<unsorted.length;i++)
      {
        //start at 0
        if(unsorted[i].points>unsorted[highest].points) //if term at i is bigger then the current highest make that term highest
        {
          highest=i;
        }
      }
      leaderboardlocal.add(
        {
          "name":unsorted[highest].name,
          "points":unsorted[highest].points,
        }
      );
      unsorted.removeAt(highest);
    }
    leaderboard=leaderboardlocal;
  }
  
  static void deleteAll()
  async{
    for(int i=0;i<c.length;i++)
    {
      QuerySnapshot qs= await allLogs.limit(1).where('Id',isEqualTo: a[index].email).get();
      DocumentSnapshot doc=qs.docs[0];
      doc.reference.delete();
    }
    c.clear();
  }
  
  static Profile getLoggedProf()
  {
    return a[index];
  }

  static void calcCal()
  async{
    if(a[index].gender=="male")
    {
      cal=10*a[index].weight+6.25*a[index].height-5*a[index].age+5;
      if(a[index].activity=="Active")
      {
        cal*=1.725;
      }
      if(a[index].activity=="Moderate")
      {
        cal*=1.55;
      }
      if(a[index].activity=="Light")
      {
        cal*=1.2;
      }
    }
    else{
      cal=10*a[index].weight+6.25*a[index].height-5*a[index].age-161;
      if(a[index].activity=="Active")
      {
        cal*=1.725;
      }
      if(a[index].activity=="Moderate")
      {
        cal*=1.55;
      }
      if(a[index].activity=="Light")
      {
        cal*=1.2;
      }
    }
    a[index].calLeft=cal;
    QuerySnapshot qs = await profiledata.limit(1).where("email", isEqualTo: a[index].email).get();
    DocumentSnapshot doc = qs.docs[0];
    doc.reference.update({
        "calLeft":cal,
    });
  }

  static void updateCalAct(var cal,var mins)
  async{
    cal*=-1;
    a[index].calLeft-=cal;
    print(cal);
    QuerySnapshot qs = await profiledata.limit(1).where("email", isEqualTo: a[index].email).get();
    DocumentSnapshot doc = qs.docs[0];
    doc.reference.update({
      "calLeft":a[index].calLeft
    });
    fitservices.percentage();
    addLog(activities[tappedActivity]["name"], mins.floor(), cal);

  }

  static void updateCal(var grams)
  async{
      double cal=((grams/100)*b[tappedFoodIndex].values.first);
      a[index].calLeft-=cal;
      QuerySnapshot qs = await profiledata.limit(1).where("email", isEqualTo: a[index].email).get();
      DocumentSnapshot doc = qs.docs[0];
      doc.reference.update({
        "calLeft":a[index].calLeft
      });
      fitservices.percentage();
      addLog(b[tappedFoodIndex].keys.first, grams, cal);
      
  }
}