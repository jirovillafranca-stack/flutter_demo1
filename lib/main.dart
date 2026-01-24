import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: Home()
  ));
}
class Home extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CS315: Flutter and Dart Tutorial 1'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text('This is row widget1'),
              Text('Row Widget2'),
            ],
          ),
          Container(
          color: Colors.red,
            padding: EdgeInsets.all(20),
            child: Text('first Container'),
          ),
          Container(
            color: Colors.lightBlue,
            padding: EdgeInsets.all(30),
            child: Text('Inside Container'),
          ),
          Text('third Element'),
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed:(){
        print('You Clicked Me');
      },
        child: Text('Click Me'),
        backgroundColor: Colors.amber,
      ),

    );
  }
}
