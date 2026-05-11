PImage smiley;
PImage save;
PImage ThumbsUp;
float sliderX;
float thickness;
boolean smileyOn; // true or false
boolean thumbOn; // true or false
boolean colorOn;
color red = #FF0000;
color green = #00FF00;
color blue = #0000FF;
color yellow = #FFFF00;
color black = #000000;
color white = #FFFFFF;
color selectedColor;
void setup() {
  size(600, 600);
  background(255);
  smiley = loadImage("Smiley.png");
  colorOn = false;  
  smileyOn = false;
  thumbOn = false;
  save = loadImage("saveFile.png");
  sliderX = 450;
  ThumbsUp = loadImage("ThumbsUp.png");
  selectedColor = black;
}
void draw() {
  fill(255);
  //toolbar
  stroke(0);
  strokeWeight(1);
  fill(100);
  rect(0, 0, 600, 125);
  //colour buttons
  //red
  circleButton(350, 30, 30, red);
  //green
  circleButton(390, 30, 30, green);
  //blue
  circleButton(430, 30, 30, blue);
  //yellow
  circleButton(350, 70, 30, yellow);
  //black
  circleButton(390, 70, 30, black);
  //white
  circleButton(430, 70, 30, white);
  // thumbs up sticker
  thumbOnOff();
  tactile(200, 0, 100, 100);
  rect(200, 0, 100, 100);
  image(ThumbsUp, 200, 0, 100, 100);
  // clear button
  fill(255);
  stroke(0);
  strokeWeight(1);
  tactile(500, 0, 100, 50);
  rect(500, 0, 100, 50);
  fill(0);
  textSize(40);
  text("Clear", 505, 40);
  //file save button
  strokeWeight(1);
  tactile(0, 0, 50, 50);
  rect(0, 0, 50, 50);
  image(save, 0, 0, 50, 50);
  //slider
  fill(255);
  strokeWeight(5);
  line(450, 90, 570, 90);
  fill(selectedColor);
  circle(sliderX, 90, 20);
  // smiley button
  tactile(70, 0, 110, 100);
  smileyOnOff();
  rect(70, 0, 100, 100);
  image(smiley, 50, 0, 140, 100);
}

void mouseDragged() {
    controlSlider();
  if (dist(mouseX, mouseY, 350, 30) < 15) {
    selectedColor = red;
  }
    if (dist(mouseX, mouseY, 390, 30) < 15) {
    selectedColor = green;
  }
  if (dist(mouseX, mouseY, 430, 30) < 15) {
    selectedColor = blue;
  }
  if (dist(mouseX, mouseY, 350, 70) < 15) {
    selectedColor = yellow;
  }
  if (dist(mouseX, mouseY, 390, 70) < 15) {
    selectedColor = black;
  }
  if (dist(mouseX, mouseY, 430, 70) < 15) {
    selectedColor = white;
  }
  if (mouseY > 125) {
    if (smileyOn == false && thumbOn == false) {
  
      //squiggly line
      stroke(selectedColor);
      strokeWeight(thickness);
      thickness = map(sliderX, 440, 570, 1, 30);
      line(pmouseX, pmouseY, mouseX, mouseY);
    } else if (smileyOn == true){
      //smiley drawing
      image(smiley, mouseX-65, mouseY-45, 140, 100);
    }
        if (thumbOn == false && smileyOn == false) {
  
      //squiggly line
       strokeWeight(5);
       line(pmouseX, pmouseY, mouseX, mouseY);
     } else if (thumbOn == true){
      //thumbs up drawing
       image(ThumbsUp, mouseX-50, mouseY-45, 100, 100);
      }
   }
   }
void mouseReleased() {
  controlSlider();
  if (dist(mouseX, mouseY, 350, 30) < 15) {
    thumbOn = false;
    smileyOn = false;
    selectedColor = red;
  }
  if (dist(mouseX, mouseY, 390, 30) < 15) {
    thumbOn = false;
    smileyOn = false;
    selectedColor = green;
  }
  if (dist(mouseX, mouseY, 430, 30) < 15) {
    thumbOn = false;
    smileyOn = false;
    selectedColor = blue;
  }
  if (dist(mouseX, mouseY, 350, 70) < 15) {
    thumbOn = false;
    smileyOn = false;
    selectedColor = yellow;

  }
  if (dist(mouseX, mouseY, 390, 70) < 15) {
    selectedColor = black;
    thumbOn = false;
    smileyOn = false;
  }
  if (dist(mouseX, mouseY, 430, 70) < 15) {
    selectedColor = white;
    thumbOn = false;
    smileyOn = false;
  }
  if (mouseX > 0 && mouseX < 50 && mouseY > 0 && mouseY < 50) {
    selectInput("Pick an image to load", "openImage");
  }
  if (mouseX > 500 && mouseX < 600 && mouseY > 0 && mouseY < 50) {
    background(white);
  }
  if (mouseX > 70 && mouseX < 190 && mouseY > 0 && mouseY < 100) {
    smileyOn = !smileyOn;
  }
  if (mouseX > 200 && mouseX < 300 && mouseY > 0 && mouseY < 100) {
    thumbOn = !thumbOn;
  } 
  if (mouseY > 125) {
    if (smileyOn == false && thumbOn == false) {
  
      //squiggly line
       strokeWeight(5);
       line(pmouseX, pmouseY, mouseX, mouseY);
     } else if (smileyOn == true){
      //smiley drawing
       image(smiley, mouseX-65, mouseY-45, 140, 100);
       }
    if (thumbOn == false && smileyOn == false) {
      
      //squiggly line
       strokeWeight(5);
       line(pmouseX, pmouseY, mouseX, mouseY);
     } else if (thumbOn == true){
      //thumbs up drawing
       image(ThumbsUp, mouseX-50, mouseY-45, 100, 100);
      }
   
  }
}
void tactile(int x, int y, int w, int h) {
  if (mouseX > x && mouseX < x+w && mouseY > y && mouseY < y+h) {
    fill(255, 255, 0);
  } else {
    fill(255);
  }
}
void tactileCircle(float x, float y, float r) {
  if (dist(mouseX, mouseY, x, y) < r) {
    strokeWeight(3);
  } else {
    strokeWeight(1);
  }
}

void circleButton(float x, float y, float d, color c) {
   stroke(0);
   fill(c);
   tactileCircle(x, y, d/2);
   circle(x, y, d);
  }
void colorOnOff(float x, float y, float r) {
    if (colorOn = true) {
      strokeWeight(3);
    } else {
      strokeWeight(1);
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
void thumbOnOff() {
  if (thumbOn == true) {
    stroke(255, 0, 0);
    strokeWeight(5);
  } else {
    stroke(0);
    strokeWeight(1);
  }
}

void saveImage(File f) {
  if (f != null) {
    PImage canvas = get(  71, 1, width-71, height-1);
    canvas.save(f.getAbsolutePath());
  }
}
void controlSlider() {
  if (mouseX > 450 && mouseX < 570 && mouseY > 80 && mouseY < 100) {
    sliderX = mouseX;
  }
}
