PImage smiley;
boolean smileyOn; // true or false

void setup() {
  size(600, 600);
  background(255);
  smiley = loadImage("Smiley.png");
  smileyOn = false;
}
void draw() {
  fill(255);
  //toolbar
  stroke(0);
  strokeWeight(1);
  fill(100);
  rect(0, 0, 600, 125);
  // smiley button
  tactile(0, 0, 140, 100);
  smileyOnOff();
  rect(20, 0, 100, 100);
  image(smiley, 0, 0, 140, 100);
}

void mouseDragged() {
  if (smileyOn == false) {

    //squiggly line
    strokeWeight(5);
    line(pmouseX, pmouseY, mouseX, mouseY);
  } else {
    //smiley drawing
    image(smiley, mouseX-65, mouseY-45, 140, 100);
  }
}
void mouseReleased() {
  if (mouseX > 0 && mouseX < 140 && mouseY > 0 && mouseY < 100) {
    smileyOn = !smileyOn;
  } 
  if (smileyOn == false) {

    //squiggly line
     strokeWeight(5);
     line(pmouseX, pmouseY, mouseX, mouseY);
   } else {
    //smiley drawing
     image(smiley, mouseX-65, mouseY-45, 140, 100);
  }
  }
void tactile(int x, int y, int w, int h) {
  if (mouseX > x && mouseX < x+w && mouseY > y && mouseY < y+h) {
    fill(255, 255, 0);
  } else {
    fill(255);
  }
}

void smileyOnOff() {
  if (smileyOn == true) {
    stroke(255, 0, 0);
    strokeWeight(5);
  } else {
    stroke(0);
    strokeWeight(1);
  }
}
