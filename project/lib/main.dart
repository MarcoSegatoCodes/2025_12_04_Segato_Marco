import 'package:project/reviewdetail.dart';
import 'package:project/reviews.dart';
import 'package:flutter/material.dart';
import 'package:project/reviewform.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyFork (Banana)',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.yellow),
      ),
      home: const MyHomePage(title: 'MyFork (Banana)'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;

  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: ListView(
          children: [
            if (reviews.isEmpty)
              const Text("No reviews to show, try adding one!"),
            for (var i = 0; i < reviews.length; i++)
              ListTile(
                leading: const Icon(Icons.restaurant),
                title: Text(reviews[i].title),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => _modifyReviewAt(i),
                    ),
                  ],
                ),
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ReviewDetail(ireview: reviews[i]),
                    ),
                  );

                  if (result != null) {
                    setState(() {
                      reviews[i] = result;
                    });
                  }
                },
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _createReview,
        child: Icon(Icons.add),
      ),
    );
  }

  Future<void> _createReview() async {
    final result = await showDialog<Review>(
      context: context,
      builder: (context) {
        return ReviewFormDialog();
      },
    );

    if (result == null) return;

    setState(() {
      reviews.add(result);
    });
  }

  Future<void> _modifyReviewAt(int i) async {
    final result = await showDialog<Review>(
      context: context,
      builder: (context) => ReviewFormDialog(ireview: reviews[i]),
    );

    if (result == null) return;

    setState(() {
      reviews[i] = result;
    });
  }
}
