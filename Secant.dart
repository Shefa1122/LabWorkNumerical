import 'dart:math';

double f(double x) {
  return pow(x, 3) - x - 2;
}

void secant(double x0, double x1, double tol) {
  double x2;

  while ((x1 - x0).abs() > tol) {
    x2 = x1 - f(x1) * (x1 - x0) / (f(x1) - f(x0));

    x0 = x1;
    x1 = x2;
  }

  print("The root is: ${x1.toStringAsFixed(6)}");
}

void main() {
  secant(1, 2, 0.0001);
}
