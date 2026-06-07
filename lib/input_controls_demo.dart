import 'package:flutter/material.dart';

class InputControlsDemo extends StatefulWidget {
  const InputControlsDemo({super.key});

  @override
  State<InputControlsDemo> createState() => _InputControlsDemoState();
}

class _InputControlsDemoState extends State<InputControlsDemo> {
  double rating = 50;
  bool isActive = false;
  String genre = "Action";

  DateTime? selectedDate;

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      initialDate: DateTime.now(),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercise 2 - Input Controls"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Rating: ${rating.toInt()}"),

            Slider(
              value: rating,
              min: 0,
              max: 100,
              onChanged: (value) {
                setState(() {
                  rating = value;
                });
              },
            ),

            SwitchListTile(
              title: const Text("Active"),
              value: isActive,
              onChanged: (value) {
                setState(() {
                  isActive = value;
                });
              },
            ),

            RadioListTile(
              title: const Text("Action"),
              value: "Action",
              groupValue: genre,
              onChanged: (value) {
                setState(() {
                  genre = value!;
                });
              },
            ),

            RadioListTile(
              title: const Text("Comedy"),
              value: "Comedy",
              groupValue: genre,
              onChanged: (value) {
                setState(() {
                  genre = value!;
                });
              },
            ),

            ElevatedButton(
              onPressed: pickDate,
              child: const Text("Open Date Picker"),
            ),

            const SizedBox(height: 20),

            Text(
              selectedDate == null
                  ? "No date selected"
                  : selectedDate.toString(),
            ),
          ],
        ),
      ),
    );
  }
}