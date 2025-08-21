import 'dart:math';

double f(double x) {
  return pow(x, 3) - x - 2;
}

void bisection(double a, double b, double tol) {
  if (f(a) * f(b) >= 0) {
    print("Bisection Method fails");
    return;
  }

  double c = a;
  while ((b - a).abs() > tol) {
    c = (a + b) / 2;

    if (f(c) == 0.0) break;

    if (f(c) * f(a) < 0) {
      b = c;
    } else {
      a = c;
    }
  }

  print("The root is: ${c.toStringAsFixed(6)}");
}

void main() {
  bisection(1, 2, 0.0001);
}
