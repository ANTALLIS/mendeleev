import 'package:flutter/material.dart';
import 'package:mendeleev/elements.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mendeleev',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      // home: const MyHomePage(title: 'Flutter Demo Home Page'),
      // home: ElementPage(element: periodicElements[5]),
      // home: Scaffold(
      //   body: Center(child: ElementTile(element: periodicElements[17])),
      // ),
      home: const PeriodicTablePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  PeriodicElement _element = periodicElements[0];

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _element = periodicElements[_counter];
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    String elementInfo = "None";
    if (_element != null) {
      elementInfo = _element!.name;
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text(elementInfo),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}

enum ElementCategory {
  alkaliMetal,
  alkalineEarthMetal,
  transitionMetal,
  otherMetal,
  metalloid,
  nonMetal,
  nobleGas,
  halogen,
  lanthanide,
  actinide,
}

class PeriodicElement {
  const PeriodicElement({
    required this.name,
    required this.symbol,
    required this.atomicNumber,
    required this.atomicMass,
    required this.category,
    required this.group,
    required this.period,
  });

  final String name;
  final String symbol;
  final int atomicNumber;
  final double atomicMass;
  final ElementCategory category;
  final int group;
  final int period;
}

class ElementTile extends StatelessWidget {
  const ElementTile({
    required this.element,
    required this.width,
    required this.height,
    super.key,
  });

  final PeriodicElement element;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        color: switch (element.category) {
          ElementCategory.alkaliMetal => Colors.red,
          ElementCategory.alkalineEarthMetal => Colors.yellow,
          ElementCategory.transitionMetal => Colors.green,
          ElementCategory.otherMetal => Colors.blue,
          ElementCategory.metalloid => Colors.purple,
          ElementCategory.nonMetal => Colors.orange,
          ElementCategory.nobleGas => Colors.teal,
          ElementCategory.halogen => Colors.lime,
          ElementCategory.lanthanide => Colors.brown,
          ElementCategory.actinide => Colors.amber,
        },
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              element.atomicNumber.toString(),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),

          Center(
            child: Text(
              element.symbol,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Text(
              element.atomicMass.toStringAsFixed(2),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

class ElementPage extends StatelessWidget {
  const ElementPage({required this.element, super.key});

  final PeriodicElement element;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(element.name),
          Text('Atomic Number: ${element.atomicNumber}'),
        ],
      ),
    );
  }
}

class PeriodicTablePage extends StatelessWidget {
  const PeriodicTablePage({super.key});

  static const tileSize = 70.0;

  @override
  Widget build(BuildContext context) {
    final elementMap = {
      for (final element in periodicElements)
        (element.period, element.group): element,
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Mendeleev')),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Column(
          children: [
            for (int period = 1; period <= 7; period++)
              Row(
                children: [
                  for (int group = 1; group <= 18; group++)
                    SizedBox(
                      width: tileSize,
                      height: tileSize,
                      child: switch (elementMap[(period, group)]) {
                        final element? => GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ElementPage(element: element),
                              ),
                            );
                          },
                          child: ElementTile(
                            element: element,
                            width: tileSize,
                            height: tileSize,
                          ),
                        ),
                        null => const SizedBox(),
                      },
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
