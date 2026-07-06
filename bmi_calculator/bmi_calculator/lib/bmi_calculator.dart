class BMICalculator {
  final double weight;
  final double height;

  BMICalculator({
    required this.weight,
    required this.height,
  });

  // Calculate BMI
  double calculateBMI() {
    double heightInMeter = height / 100;
    return weight / (heightInMeter * heightInMeter);
  }

  // BMI Category
  String getResult() {
    double bmi = calculateBMI();

    if (bmi < 18.5) {
      return "Underweight";
    } else if (bmi < 25) {
      return "Normal";
    } else if (bmi < 30) {
      return "Overweight";
    } else {
      return "Obese";
    }
  }

  // Health Advice
  String getAdvice() {
    double bmi = calculateBMI();

    if (bmi < 18.5) {
      return "Your body weight is below the healthy range.\nTry eating a balanced diet with more calories and protein.";
    } else if (bmi < 25) {
      return "Excellent! Your BMI is within the healthy range.\nMaintain your healthy lifestyle.";
    } else if (bmi < 30) {
      return "Your BMI is above the healthy range.\nExercise regularly and reduce sugary foods.";
    } else {
      return "Your BMI indicates obesity.\nConsult a doctor and follow a healthy diet and exercise plan.";
    }
  }

  // Healthy BMI Range
  String getHealthyRange() {
    return "Healthy BMI Range: 18.5 - 24.9";
  }

  // BMI Color
  String getStatusEmoji() {
    double bmi = calculateBMI();

    if (bmi < 18.5) {
      return "🔵";
    } else if (bmi < 25) {
      return "🟢";
    } else if (bmi < 30) {
      return "🟠";
    } else {
      return "🔴";
    }
  }
}