import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int clicCounter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Elizabeth'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {}, 
          icon: const Icon(Icons.menu)),
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  clicCounter = 0;
                });
              }, 
              icon: const Icon(Icons.refresh)
            ),
            IconButton(
              onPressed: () {}, 
              icon: const Icon(Icons.more_vert_rounded)
            ),
          ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              setState(() {
                clicCounter = 0;
              });
            },
            child: const Icon(Icons.refresh),
            ),
            const SizedBox(height: 12,),
          FloatingActionButton(
            onPressed: (){
              setState(() {
                clicCounter++;
              });
            },
            child: const Icon(Icons.plus_one_rounded),
            ),
            const SizedBox(height: 12,),
          FloatingActionButton(
            onPressed: () {
              setState(() {
                if (clicCounter > 0) clicCounter--;
              });
            },
            child: const Icon(Icons.exposure_minus_1_rounded),
            ),
            
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$clicCounter', style: const TextStyle(fontSize: 160, fontWeight: FontWeight.w100),),
            Text('Clic${ clicCounter == 1 ? '':'s'}', style: const TextStyle(fontSize: 25),)
          ],
        )
        ),
    );
  }
}
