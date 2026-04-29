import 'package:flutter/material.dart';
import 'package:page_indicator/page_indicator.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Flutter Demo',
    theme: ThemeData(primarySwatch: Colors.blue),
    home: const MyHomePage(title: 'Flutter Demo Home Page'),
  );
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({required this.title, super.key});
  final String title;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late PageController controller;

  GlobalKey<PageContainerState> key = GlobalKey();

  @override
  void initState() {
    super.initState();
    controller = PageController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  int counter = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.title)),
    body: Container(
      color: Colors.pink,
      child: SizedBox(
        height: 120.0,
        child: PageIndicatorContainer(
          key: key,
          align: IndicatorAlign.bottom,
          length: 4,
          indicatorSpace: 10.0,
          child: PageView(
            controller: controller,
            reverse: true,
            children: const <Widget>[
              Text('1'),
              Text('2'),
              Text('3'),
              Text('4'),
            ],
          ),
        ),
      ),
    ),
    floatingActionButton: FloatingActionButton(
      tooltip: 'force refresh indicator',
      onPressed: () {
        key.currentState?.forceRefreshState();
      },
      child: const Icon(Icons.refresh),
    ),
  );
}
