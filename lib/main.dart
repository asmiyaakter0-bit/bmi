import 'package:flutter/material.dart';

void main() {
  runApp(const BMICalculatorApp());
}

class BMICalculatorApp extends StatelessWidget {
  const BMICalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const BMIHomePage(),
    );
  }
}

class BMIHomePage extends StatefulWidget {
  const BMIHomePage({super.key});

  @override
  State<BMIHomePage> createState() => _BMIHomePageState();
}

class _BMIHomePageState extends State<BMIHomePage> {
  final TextEditingController ageController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  String bmiResult = "";
  String category = "";
  String idealWeight = "";
  String fat = "";

  void calculateBMI() {
    double height = double.parse(heightController.text);
    double weight = double.parse(weightController.text);

    double bmi = weight / (height * height);

    // BMI Category
    if (bmi < 18.5) {
      category = "Underweight";
    } else if (bmi < 25) {
      category = "Normal";
    } else if (bmi < 30) {
      category = "Overweight";
    } else {
      category = "Obese";
    }

    // Ideal Weight
    double ideal = 22 * (height * height);

    // Body Fat Estimate
    int age = int.parse(ageController.text);
    double bodyFat = (1.20 * bmi) + (0.23 * age) - 16.2;

    setState(() {
      bmiResult = bmi.toStringAsFixed(2);
      idealWeight = ideal.toStringAsFixed(2);
      fat = bodyFat.toStringAsFixed(2);
    });
  }

  Widget buildTextField(
      String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget resultCard(String title, String value) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        trailing: Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BMI Calculator"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            buildTextField("Age", ageController),

            buildTextField("Height (meter)", heightController),

            buildTextField("Weight (kg)", weightController),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: calculateBMI,
                child: const Text(
                  "Calculate",
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),

            const SizedBox(height: 25),

            if (bmiResult.isNotEmpty) ...[
              resultCard("BMI", bmiResult),

              resultCard("Category", category),

              resultCard("Ideal Weight", "$idealWeight kg"),

              resultCard("Body Fat", "$fat %"),
            ]
          ],
        ),
      ),
    );
  }
}