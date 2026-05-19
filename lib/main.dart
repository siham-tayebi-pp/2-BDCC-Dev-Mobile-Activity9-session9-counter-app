import 'package:flutter/material.dart';
void main()=>runApp(MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.pink,
        useMaterial3: false
      ),
      title: "App counter du session 9",
      home:HomePage() ,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int counter=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Countter App",
          style: TextStyle(
              fontSize: 40,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Text(
            "La valeur du counter => $counter",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold , color: Colors.indigo)),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            child: Icon(Icons.remove),
            onPressed: (){
              setState((){
                --counter;
                print(counter);
              });
            }
            ,
          ), SizedBox(width: 320,)
          ,
          FloatingActionButton(
            child: Icon(Icons.add),
            onPressed: ()=>setState((){
              ++counter;
              print(counter);
            }),
          )
        ],
      ),
    );
  }
}

