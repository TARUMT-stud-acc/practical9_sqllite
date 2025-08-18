import 'package:flutter/material.dart';
import 'package:practical9_sqllite/database_service.dart';
import 'package:practical9_sqllite/mood_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final dbService = DatabaseService();

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final dbService = DatabaseService();
  final descriptionCtrl = TextEditingController();
  int _scale = 3;

  void showBottomSheet(String functionTitle, Function()? onPressed) {
    showModalBottomSheet(
      context: context,
      elevation: 5,
      isScrollControlled: true,
      builder: (_) => Container(
        padding: EdgeInsets.only(
          top: 15,
          right: 15,
          left: 15,
          bottom: MediaQuery.of(context).viewInsets.bottom + 120,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text('Select an emoji that represent your feeling'),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: Icon(Icons.sentiment_very_dissatisfied),
                  iconSize: 40,
                  color: Colors.red,

                  onPressed: () {
                    _scale = 1;
                  },
                ),
                IconButton(
                  icon: Icon(Icons.sentiment_very_dissatisfied),
                  iconSize: 40,
                  color: Colors.orange,

                  onPressed: () {
                    _scale = 2;
                  },
                ),
                IconButton(
                  icon: Icon(Icons.sentiment_very_dissatisfied),
                  iconSize: 40,
                  color: Colors.blue,

                  onPressed: () {
                    _scale = 3;
                  },
                ),
                IconButton(
                  icon: Icon(Icons.sentiment_very_dissatisfied),
                  iconSize: 40,
                  color: Colors.purple,

                  onPressed: () {
                    _scale = 4;
                  },
                ),

                IconButton(
                  icon: Icon(Icons.sentiment_very_dissatisfied),
                  iconSize: 40,
                  color: Colors.green,

                  onPressed: () {
                    _scale = 5;
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              controller: descriptionCtrl,
              keyboardType: TextInputType.text,
              decoration: const InputDecoration(hintText: 'Description'),
            ),
            const SizedBox(height: 10),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: onPressed, child: Text(functionTitle)),
          ],
        ),
      ),
    );
  }

  void addMood() {
    showBottomSheet('Add Mood', () async {
      //pass the whole function to bottom sheet
      var mood = MoodModel(
        id: 0,
        scale: _scale,
        description: descriptionCtrl.text,
        createdOn: '',
      );

      dbService.insertMood(mood);
      setState(() {
        //clear input
        descriptionCtrl.clear();
        //close bottom sheet
        Navigator.of(context).pop();
      });
    });
  }

  void editMood(MoodModel mood) {
    descriptionCtrl.text = mood.description;

    showBottomSheet('Update Mood', () async {
      var updateMood = MoodModel(
        id: mood.id,
        scale: _scale,
        description: descriptionCtrl.text,
        createdOn: mood.createdOn,
      );
      dbService.editMood(updateMood);
      descriptionCtrl.clear();
      setState(() {

      });
      Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,


      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[],
        ),
      ),
    );
  }
}
