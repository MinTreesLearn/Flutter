import 'package:flutter/material.dart';

class ResponsiveScreen extends StatelessWidget {
  const ResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    Widget content;
    if( width < 600){
        content = Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
                Text("Mobile Layout", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
            ],
        );
    }
    else if(width < 840 ){
        content = Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
                Text("Tablet Layout", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
            ]
        );
    }
    else if(width < 1200){
        content = Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
                Text("Landscape Layout", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
            ]
        );
    }
    else{
        content = Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
                Text("Desktop Layout", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
            ]
        );
    }

    return Scaffold(
    appBar: AppBar(title: const Text("Responsive")),
    body: content,
  );
  }
}