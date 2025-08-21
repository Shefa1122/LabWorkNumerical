import 'dart:math';

double f(double x) {
  return pow(x, 3) - x - 2;
}

double df(double x) {
  return 3 * pow(x, 2) - 1;
}

void newtonRaphson(double x0, double tol) {
  double x1 = x0;

  while (true) {
    double xNew = x1 - f(x1) / df(x1);

    if ((xNew - x1).abs() < tol) {
      x1 = xNew;
      break;
    }

    x1 = xNew;
  }

  print("The root is: ${x1.toStringAsFixed(6)}");
}

void main() {
  newtonRaphson(1.5, 0.0001); // initial guess near the root
}
