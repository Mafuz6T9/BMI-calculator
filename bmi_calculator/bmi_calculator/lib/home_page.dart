import 'package:flutter/material.dart';
import 'bmi_calculator.dart';
import 'result_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();

  double bmi = 0;
  String result = "";
  String advice = "";

  void calculateBMI() {
    if (weightController.text.isEmpty || heightController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter weight and height"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    double weight = double.tryParse(weightController.text) ?? 0;
    double height = double.tryParse(heightController.text) ?? 0;

    if (weight <= 0 || height <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Enter valid values"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final calculator = BMICalculator(
      weight: weight,
      height: height,
    );

    setState(() {
      bmi = calculator.calculateBMI();
      result = calculator.getResult();
      advice = calculator.getAdvice();
    });
  }

  void resetFields() {
    setState(() {
      weightController.clear();
      heightController.clear();
      bmi = 0;
      result = "";
      advice = "";
    });
  }

  Color getResultColor() {
    if (bmi < 18.5) {
      return Colors.blue;
    } else if (bmi < 25) {
      return Colors.green;
    } else if (bmi < 30) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "BMI Calculator",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.deepPurple,
                Colors.purple,
              ],
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            const SizedBox(height: 10),

            const Text(
              "Enter Your Details",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Weight (kg)",
                prefixIcon: Icon(Icons.monitor_weight),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Height (cm)",
                prefixIcon: Icon(Icons.height),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: calculateBMI,
              icon: const Icon(Icons.calculate),
              label: const Text(
                "Calculate BMI",
                style: TextStyle(fontSize: 18),
              ),
            ),

            const SizedBox(height: 15),

            OutlinedButton.icon(
              onPressed: resetFields,
              icon: const Icon(Icons.refresh),
              label: const Text(
                "Reset",
                style: TextStyle(fontSize: 18),
              ),
            ),

            const SizedBox(height: 30),

            if (bmi > 0)
              ResultCard(
                bmi: bmi,
                result: result,
                advice: advice,
                color: getResultColor(),
              ),
          ],
        ),
      ),
    );
  }
}