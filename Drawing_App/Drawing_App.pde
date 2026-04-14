PImage smiley;

void setup() {
  size(600, 600);
  background(255);
  smiley = loadImage("Smiley.jpg");
}
void draw() {
}

void mouseDragged() {
  strokeWeight(5);
  line(pmouseX, pmouseY, mouseX, mouseY);
}
