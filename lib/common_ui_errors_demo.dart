import 'package:flutter/material.dart';

class CommonUiErrorsDemo extends StatefulWidget {
  const CommonUiErrorsDemo({super.key});

  @override
  State<CommonUiErrorsDemo> createState() => _CommonUiErrorsDemoState();
}

class _CommonUiErrorsDemoState extends State<CommonUiErrorsDemo> {
  final movies = ["Movie A", "Movie B", "Movie C", "Movie D"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercise 5 - Common UI Errors"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            height: 300,
            child: Column(
              children: [
                const Text(
                  "Correct ListView inside Column using Expanded",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                Expanded(
                  child: ListView.builder(
                    itemCount: movies.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: const Icon(Icons.movie),
                        title: Text(movies[index]),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}