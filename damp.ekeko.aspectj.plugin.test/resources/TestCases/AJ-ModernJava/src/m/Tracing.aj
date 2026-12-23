package m;
import java.util.List;
public aspect Tracing {
  declare precedence: Tracing, *;
  private int count = 0;
  pointcut areas(Shape s): execution(* *.area(Shape)) && args(s);
  before(Shape s): areas(s) { Runnable r = () -> System.out.println("area " + s); r.run(); count++; }
  double around(Shape s): areas(s) { var l = List.of(1,2); return switch (l.size()) { case 2 -> proceed(s); default -> 0; }; }
  public String Shape.label() { return "shape"; }
  declare warning: call(* java.io.PrintStream.println(..)) && within(Main): "no printing";
  declare error: call(* java.lang.System.exit(..)): "no exit";
}
