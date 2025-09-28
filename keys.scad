// the point of this file is to be a sort of DSL for constructing keycaps.
// when you create a method chain you are just changing the parameters
// key.scad uses, it doesn't generate anything itself until the end. This
// lets it remain easy to use key.scad like before (except without key profiles)
// without having to rely on this file. Unfortunately that means setting tons of
// special variables, but that's a limitation of SCAD we have to work around

include <./includes.scad>

// example key
//dcs_row(2) legend("⏎", size=13) cherry(0.5) iso_enter() key();

//translate_u(0, -2)

dcs_row(2) legend("↹", size=9) cherry(0.5) 1_5u() key();

//dcs_row(3) legend("————————————", size=9) cherry(0.5) spacebar() key();

// example row
/* for (x = [0:1:4]) {
  translate_u(0,-x) dcs_row(x) key();
} */

// example layout
/* preonic_default("dcs") key(); */

/*
legends = ["———————————————————————————————————————", "ALT GR", "FN", "⇪", "TAB", "ALT"];
for (x = [0:1:0]) {
  translate_u(0,-x) legend(legends[x], size = 3) dcs_row(3, 0) {
      box_cherry(0.3)
      spacebar()
      key(true);
  }
}
*/