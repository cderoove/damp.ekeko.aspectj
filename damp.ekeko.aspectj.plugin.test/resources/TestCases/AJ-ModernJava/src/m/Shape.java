package m;
public sealed interface Shape permits Circle, Square { }
record Circle(double r) implements Shape { }
record Square(double side) implements Shape { }
class Main {
  static double area(Shape s) { return switch (s) { case Circle(double r) -> Math.PI*r*r; case Square q -> q.side()*q.side(); }; }
  public static void main(String[] a) { var t = """
    text"""; System.out.println(t + area(new Circle(2))); }
}
