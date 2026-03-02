import 'dart:io';// Importing the 'dart:io' library to use the 'stdout' and 'sleep' functions.

void main() {

  int s = 0;
  int m = 0;
  int h = 0;
// Initializing the seconds, minutes, and hours variables to 0.
   
  while (true) {
    
    s++;
    if (s == 60) {
      m++;
      s = 0;
    }
    if (m == 60) {
      h++;
      m = 0;
    }
    if (h == 12) {
      h = 0;
    }
    String hh = h.toString().padLeft(2, '0');
    String mm = m.toString().padLeft(2, '0');
    String ss = s.toString().padLeft(2, '0');
    stdout.write('\r$hh:$mm:$ss');
    
    sleep(Duration(seconds: 1));// Delay for 1 second
  }
}
