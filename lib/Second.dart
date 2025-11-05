
import 'package:flutter/material.dart';

class Second extends StatelessWidget
{
  var data1;
  Second(this.data1);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Second"),
      ),
      body: Text(data1,style: TextStyle(fontSize:20, color:Colors.red),),
      );
    }
}
