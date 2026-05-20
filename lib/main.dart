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
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  PeriodicElement? _selectedElement;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Builder(
        builder: (context) {
          void selectElement(PeriodicElement element) {
            setState(() => _selectedElement = element);
            DefaultTabController.of(context).animateTo(1);
          }

          return Scaffold(
            appBar: AppBar(
              title: const TabBar(
                tabs: [
                  Tab(icon: Icon(Icons.grid_view)),
                  Tab(icon: Icon(Icons.info_outline)),
                ],
              ),
            ),
            body: TabBarView(
              children: [
                PeriodicTablePage(onElementTap: selectElement),
                _selectedElement == null
                    ? const Center(
                        child: Text(
                          'Unfortunately real life isn\'t Mass Effect\n and there is no element zero (╥﹏╥)',
                        ),
                      )
                    : ElementPage(element: _selectedElement!),
              ],
            ),
          );
        },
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(element.name, style: Theme.of(context).textTheme.titleLarge),
          Text('Atomic Number: ${element.atomicNumber}'),
          Text('Atomic Mass: ${element.atomicMass.toStringAsFixed(4)}'),
        ],
      ),
    );
  }
}

class PeriodicTablePage extends StatelessWidget {
  const PeriodicTablePage({required this.onElementTap, super.key});

  final ValueChanged<PeriodicElement> onElementTap;

  static const tileSize = 70.0;

  @override
  Widget build(BuildContext context) {
    final elementMap = {
      for (final element in periodicElements)
        (element.period, element.group): element,
    };

    const lanthaideStartColumn = 1;
    const actinideStartColumn = 1;

    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsetsGeometry.all(20),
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
                          onTap: () => onElementTap(element),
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
            // for (int i = 0; i < lanthaideStartColumn; i++)
            //   const SizedBox(width: tileSize, height: tileSize),
            const SizedBox(height: 20),
            Row(
              children: [
                for (int i = 0; i < lanthaideStartColumn; i++)
                  SizedBox(width: tileSize, height: tileSize),

                for (final element in periodicElements.where(
                  (e) => e.category == ElementCategory.lanthanide,
                ))
                  GestureDetector(
                    onTap: () => onElementTap(element),
                    child: ElementTile(
                      element: element,
                      width: tileSize,
                      height: tileSize,
                    ),
                  ),
              ],
            ),
            Row(
              children: [
                for (int i = 0; i < actinideStartColumn; i++)
                  SizedBox(width: tileSize, height: tileSize),

                for (final element in periodicElements.where(
                  (e) => e.category == ElementCategory.actinide,
                ))
                  GestureDetector(
                    onTap: () => onElementTap(element),
                    child: ElementTile(
                      element: element,
                      width: tileSize,
                      height: tileSize,
                    ),
                  ),
              ],
            ),
            // for (final element in periodicElements.where(
            //   (e) => e.category == ElementCategory.lanthanide,
            // ))
            //   ElementTile(element: element, width: tileSize, height: tileSize),
          ],
        ),
      ),
    );
  }
}
