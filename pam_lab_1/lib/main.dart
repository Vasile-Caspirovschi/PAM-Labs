import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Conversie temperatură',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const TemperatureConverter(),
    );
  }
}

class TemperatureConverter extends StatefulWidget {
  const TemperatureConverter({super.key});

  @override
  State<TemperatureConverter> createState() => _TemperatureConverterState();
}

class _TemperatureConverterState extends State<TemperatureConverter> {
  double input = 0.0;
  String result = "";

  String? sourceUnit;
  String? targetUnit;

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Conversie temperatură")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Introduceți temperatura",
              ),
              onChanged: (value) {
                setState(() {
                  input = double.tryParse(value) ?? 0.0;
                });
              },
            ),
            const SizedBox(height: 20),

            const Text("Unitate sursă"),
            Row(
              children: [
                Radio<String>(
                  value: "Celsius",
                  groupValue: sourceUnit,
                  onChanged: (val) {
                    setState(() => sourceUnit = val);
                  },
                ),
                GestureDetector(
                  onTap: () {
                    setState(() => sourceUnit = "Celsius");
                  },
                  child: const Text("Celsius"),
                ),
                const SizedBox(width: 20),

                Radio<String>(
                  value: "Fahrenheit",
                  groupValue: sourceUnit,
                  onChanged: (val) {
                    setState(() => sourceUnit = val);
                  },
                ),
                GestureDetector(
                  onTap: () {
                    setState(() => sourceUnit = "Fahrenheit");
                  },
                  child: const Text("Fahrenheit"),
                ),
                const SizedBox(width: 20),

                Radio<String>(
                  value: "Kelvin",
                  groupValue: sourceUnit,
                  onChanged: (val) {
                    setState(() => sourceUnit = val);
                  },
                ),
                GestureDetector(
                  onTap: () {
                    setState(() => sourceUnit = "Kelvin");
                  },
                  child: const Text("Kelvin"),
                ),
                const SizedBox(width: 20),
              ],
            ),
            const SizedBox(height: 10),

            const Text("Unitate destinație"),
            Row(
              children: [
                Radio<String>(
                  value: "Celsius",
                  groupValue: targetUnit,
                  onChanged: (val) {
                    setState(() => targetUnit = val);
                  },
                ),
                GestureDetector(
                  onTap: () {
                    setState(() => targetUnit = "Celsius");
                  },
                  child: const Text("Celsius"),
                ),
                const SizedBox(width: 20),

                Radio<String>(
                  value: "Fahrenheit",
                  groupValue: targetUnit,
                  onChanged: (val) {
                    setState(() => targetUnit = val);
                  },
                ),
                GestureDetector(
                  onTap: () {
                    setState(() => targetUnit = "Fahrenheit");
                  },
                  child: const Text("Fahrenheit"),
                ),
                const SizedBox(width: 20),

                Radio<String>(
                  value: "Kelvin",
                  groupValue: targetUnit,
                  onChanged: (val) {
                    setState(() => targetUnit = val);
                  },
                ),
                GestureDetector(
                  onTap: () {
                    setState(() => targetUnit = "Kelvin");
                  },
                  child: const Text("Kelvin"),
                ),
                const SizedBox(width: 20),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  result = _convertTemperature(input, sourceUnit, targetUnit);
                });
              },
              child: const Text("Convertește"),
            ),
            const SizedBox(height: 20),
            Text(
              "Rezultat: $result",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  String _convertTemperature(double value, String? source, String? target) {
    if (source == null || target == null) {
      return "Selectați unități!";
    }

    double celsius;

    switch (source) {
      case "Celsius":
        celsius = value;
        break;
      case "Fahrenheit":
        celsius = (value - 32) * 5 / 9;
        break;
      case "Kelvin":
        celsius = value - 273.15;
        break;
      default:
        return "Eroare";
    }

    // switch (target) {
    //   case "Celsius":
    //     return "${celsius.toStringAsFixed(2)} °C";
    //   case "Fahrenheit":
    //     return "${((celsius * 9 / 5) + 32).toStringAsFixed(2)} °F";
    //   case "Kelvin":
    //     return "${(celsius + 273.15).toStringAsFixed(2)} K";
    //   default:
    //     return "Eroare";
    // }

    return "${celsius.toStringAsFixed(2)} °C , ${((celsius * 9 / 5) + 32).toStringAsFixed(2)} °F, ${(celsius + 273.15).toStringAsFixed(2)} K";
  }
}
