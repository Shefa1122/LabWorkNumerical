import 'dart:math';

double f(double x) {
  return pow(x, 3) - x - 2;
}

void regulaFalsi(double a, double b, double tol) {
  if (f(a) * f(b) >= 0) {
    print("Regula Falsi method fails.");
    return;
  }

  double c;
  while (true) {
    // false position formula
    c = (a * f(b) - b * f(a)) / (f(b) - f(a));

    if (f(c).abs() < tol) break;

    if (f(c) * f(a) < 0) {
      b = c;
    } else {
      a = c;
    }
  }

  print("The root is: ${c.toStringAsFixed(6)}");
}

void main() {
  regulaFalsi(1, 2, 0.0001);
}
