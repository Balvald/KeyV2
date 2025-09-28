include <../includes.scad>

/* here's how to use the legends() command.
   The first argument is the legend itself, which can also be a whole string.
   The second argument is the "position" of the legend relative to center.
   Legends currently have to all be inset or outset at the same time, but you
   can have as many of them as you want.
   The numbers used are some magic constant, so just fudge them until it looks good.
*/

/* $outset_legends = true; */
legends_nplastrow = [
  ["1", "ENDE", " ", " ", " "],
  ["2", "⇩", " ", " ", " "],
  ["3", "BILD  ", " ", " ", " "],
  [",", "ENTF", " ", " ", " "],
  ["⇦", " ", " ", " ", " "],
  ["⇧", " ", " ", " ", " "],
  ["⇨", " ", " ", " ", " "],
  ["⇩", " ", " ", " ", " "]
];

legends_npmiddlerow = [
  ["4", "⇦", " ", " ", " "],
  ["5", " ", " ", " ", " "],
  ["6", "⇨", " ", " ", " "],
  ["7", "POS 1", " ", " ", " "],
  ["8", "⇧", " ", " ", " "],
  ["9", "BILD ⇧", " ", " ", " "],
  ["ENTF", " ", " ", " ", " "],
  ["ENDE", " ", " ", " ", " "],
  ["BILD ⇩", " ", " ", " ", " "]
];

legends_npfirstrow = [
  ["NUM", " ", " ", " ", " "],
  ["/", " ", " ", " ", " "],
  ["*", " ", " ", " ", " "],
  ["-", " ", " ", " ", " "],
  ["DRUCK", "S-ABF", " ", " ", " "],
  ["ROLLEN", "⇩", " ", " ", " "],
  ["PAUSE", "UNTERBR.", " ", " ", " "],
  ["EINFG", " ", " ", " ", " "],
  ["POS 1", " ", " ", " ", " "],
  ["BILD ⇧", " ", " ", " ", " "]

];

legends_firstrow = [
  ["ESC", " ", " ", " ", " "],
  ["F1", " ", " ", " ", " "],
  ["F2", " ", " ", " ", " "],
  ["F3", " ", " ", " ", " "],
  ["F4", " ", " ", " ", " "],
  ["F5", " ", " ", " ", " "],
  ["F6", " ", " ", " ", " "],
  ["F7", " ", " ", " ", " "],
  ["F8", " ", " ", " ", " "],
  ["F9", " ", " ", " ", " "],
  ["F10", " ", " ", " ", " "],
  ["F11", " ", " ", " ", " "],
  ["F12", " ", " ", " ", " "]
];

legends = [
  ["Q", " ", " ", "@"],
  ["W", " ", " ", "ˇ"],
  ["E", " ", "Œ", "€"],
  ["R", " ", " ", "¨"],
  ["T", " ", " ", "¯"],
  ["Z", " ", " ", "˝"],
  ["U", " ", " ", "˘"],
  ["I", " ", "ı", "~"],
  ["O", " ", "Ø", "˚"],
  ["P", " ", "Þ", "ʿ"],
  ["Ü", " ", "ſ", "ʾ"],
  ["*", "+", " ", "~"],
  ["A", " ", "Æ", "≤"],
  ["S", " ", " ", "≥"],
  ["D", " ", "Ð", "⌀"],
  ["F", " ", " ", "′"],
  ["G", " ", " ", "″"],
  ["H", " ", " ", "ß"],
  ["J", " ", " ", "¸"],
  ["K", " ", " ", "ʹ"],
  ["L", " ", "Ł", "˛"],
  ["Ö", " ", " ", "ˎ"],
  ["Ä", " ", " ", "˗"],
  ["'", "#", "Ə", "®"],
];

legends_low = [
  [">", "<", " ", "|"],
  ["Y", " ", " ", "›"],
  ["X", " ", "‚", "»"],
  ["C", " ", " ", "©"],
  ["V", " ", "‘", "«"],
  ["B", " ", "’", "‹"],
  ["N", " ", " ", "–"],
  ["M", " ", " ", "µ"],
  [";", ",", "…", "ʻ"],
  [":", ".", "·", "|"],
  ["_", "-", " ", "-"]
];

legends_high = [
  ["°", "^", " ", "×"],
  ["!", "1", " ", "’"],
  ["\"", "2", " ", "²"],
  ["§", "3", " ", "³"],
  ["$", "4", " ", "—"],
  ["%", "5", " ", "¡"],
  ["&", "6", " ", "¿"],
  ["/", "7", " ", "{"],
  ["(", "8", " ", "["],
  [")", "9", " ", "]"],
  ["=", "0", " ", "}"],
  ["?", "ß", " ", "\\"],
  ["`", "´", " ", "˙"]
];

$font_size = 4;

for (x=[0:len(legends)-1]) {
  translate_u(x,0) {
    legend(legends[x][0], [-1,-1]) {
      legend(legends[x][1], [-1,1]) {
        legend(legends[x][2], [1,-1]) {
          legend(legends[x][3], [1,1]){
           dsa_row(2) cherry(0.5) 1u() key();
          }
        }
      }
    }
  }
}

translate_u(0, -1)

for (x=[0:len(legends_low)-1]) {
  translate_u(x,0) {
    legend(legends_low[x][0], [-1,-1]) {
      legend(legends_low[x][1], [-1,1]) {
        legend(legends_low[x][2], [1,-1]) {
          legend(legends_low[x][3], [1,1]){
          dsa_row(3) cherry(0.5) 1u() key();
          }
        }
      }
    }
  }
}

translate_u(0, 1)

for (x=[0:len(legends_high)-1]) {
  translate_u(x,0) {
    legend(legends_high[x][0], [-1,-1]) {
      legend(legends_high[x][1], [-1,1]) {
        legend(legends_high[x][2], [1,-1]) {
          legend(legends_high[x][3], [1,1]){
          dsa_row(1) cherry(0.5) 1u() key();
          }
        }
      }
    }
  }
}


translate_u(0, 2)

for (x=[0:len(legends_firstrow)-1]) {
  translate_u(x,0) {
  legend(legends_firstrow[x][0], [0,0]) {
    legend(legends_firstrow[x][1], [-1,-1]) {
      legend(legends_firstrow[x][2], [-1,1]) {
        legend(legends_firstrow[x][3], [1,-1]) {
          legend(legends_firstrow[x][4], [1,1]){
          dsa_row(1) cherry(0.5) 1u() key();
          }
        }
      }
    }
  }
  }
}

/*
translate_u(0, -3)

for (x=[0:len(legends_nplastrow)-1]) {
  translate_u(x,0)
  {

}
*/