import 'package:flutter/material.dart';
import 'package:todowithsqlflite/DatabaseHelper.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ToDo List',
      debugShowCheckedModeBanner: false,
      home: const MyToDoList(),
    );
  }
}

class MyToDoList extends StatefulWidget {
  const MyToDoList({super.key});

  @override
  State<MyToDoList> createState() => _MyToDoListState();
}

class _MyToDoListState extends State<MyToDoList> {
  final TextEditingController _controller = TextEditingController();

  //List<String> items = [];
  var value = true;

  final DatabaseHelper _databaseHelper = DatabaseHelper();
  List<Map> items = [];

  @override
  void initState() {
    // TODO: implement initState
    fetchRecords();
    setState(() {});
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'ToDoList with SqFlite',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.pink, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.black12,
        actions: [
          Tooltip(
            message: 'Clear all',
            child: InkWell(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(child: Icon(Icons.clear_all)),
              ),
              onTap: () async {
                await _databaseHelper.deleteAll();
                fetchRecords();
                setState(() {});
              },
            ),
          ),
          Tooltip(
            message: 'Update',
            child: InkWell(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  child: Icon(
                   Icons.update
                  ),
                ),
              ),
              onTap: () {

                //_databaseHelper.updateRecord(items, txtValue)
                // items.sort((a, b) {
                //   if (value) {
                //     return b.(a);
                //   } else {
                //     return a.compareTo(b);
                //   }
                // });
                // value = !value;
                //
                // setState(() {});
              },
            ),
          ),
          //   Padding(
          //   padding: const EdgeInsets.all(8.0),
          //   child: CircleAvatar(child:Icon(Icons.arrow_upward_outlined),),
          // )
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsetsGeometry.all(20),
            child: Row(
              textDirection: TextDirection.ltr,
              spacing: 10,
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      label: Text('Please enter the text here!'),
                      hint: Text('Type here!'),
                      border: OutlineInputBorder(),
                    ),

                    onSubmitted: (value) async {
                      await _databaseHelper.insertRecord(value);

                      _controller.text = '';
                      fetchRecords();
                      setState(() {});
                    },
                  ),
                ),
                Tooltip(
                  message: 'Add',
                  child: ElevatedButton(
                    onPressed: () async {
                      await _databaseHelper.insertRecord(_controller.text);
                      //Navigator.pop(context);
                      FocusScope.of(context).unfocus();
                      fetchRecords();
                      // items.add(_controller.text);
                      // _controller.text = '';
                      // ScaffoldMessenger.of(context).showSnackBar(
                      //   SnackBar(
                      //     content: Text(
                      //       "You should Type something in TextField!",
                      //     ),
                      //   ),
                      // );
                    },
                    child: Text('Add'),
                  ),
                ),
              ],
            ),
          ),
          // Container(
          //   padding: EdgeInsetsGeometry.all(10),
          //   child:
          Expanded(
            child: items.isEmpty ? Center(child: Text('no todo found!'),) :  ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                return InkWell(
                  // onTap: () {
                  //   ScaffoldMessenger.of(context).showSnackBar(
                  //     SnackBar(
                  //       content: Text('You have Selected : ${items[index]}'),
                  //     ),
                  //   );
                  // },
                  child: Dismissible(
                    key: Key(items[index]['txtValue']),
                    // unique key
                    direction: DismissDirection.endToStart,
                    // right to left
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: EdgeInsets.only(right: 20),
                      child: Icon(Icons.delete, color: Colors.white, size: 30),
                    ),
                    onDismissed: (direction) async {
                      print("==============");

                      await _databaseHelper.deleteData(items[index]['id']);

                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text("Deleted")));
                    },
                    child: Container(
                      alignment: AlignmentGeometry.center,
                      height: 100,
                      margin: EdgeInsetsGeometry.all(10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.deepOrange, width: 3),
                        color: Colors.orange,
                      ),
                      child: Text(
                        items[index]['txtValue'],
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          // ),
        ],
      ),
    );
  }

  Future<void> fetchRecords() async {
    items = await _databaseHelper.fetchData();
    setState(() {});
  }
}
