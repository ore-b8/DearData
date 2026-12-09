
// blueprint example for any bag objects 
class Bag {

  float x;
  float y;

// spores each bags speed and direction 
  float vx;
  float vy;


  float bagSize;
  float pulse;
  float currentBagSize;


  String bagType;
  String bagColour ;
  String bagSizeCategory;
  
// Constructor
// runs when a new Bag object is created 
  Bag (String type, String colour, String sizeCategory) {
    
    // assigns the information to tje object's variable
    bagType = type;
    bagColour = colour;
    bagSizeCategory = sizeCategory;

// gives each bag a random starting position
    x = random(50, width-50);
    y = random(50, height-50);

// gives each bag a random speed and direction
    vx = random(-1, 1);
    vy = random(-1, 1);
  }

  void update() {
    x += vx;
    y += vy;

    // Bounce off the screen boundaries
    if (x > width-20 || x < 20) {
      vx = -vx;
    }

    if (y > height-20 || y < 50) {
      vy = -vy;
    }
  }

  void display() {

    currentBagSize = 20;

// pulsing animation 
    pulse = sin(frameCount * 0.05);
    float pulseSize = pulse * 5;



// assigns a different size depending on the bag's size category 
    if (bagSizeCategory.equalsIgnoreCase("Small")) {
      currentBagSize = 25;
    } else if (bagSizeCategory.equalsIgnoreCase("Medium")) {
      currentBagSize = 40;
    } else if (bagSizeCategory.equalsIgnoreCase("Large")) {
      currentBagSize = 50;
    }
    currentBagSize = currentBagSize + pulseSize;

    color fillColour = color(255);

    // different coloured shaped for each bag
    // IgnoreCase; this makes it not case sensitive
    if (bagColour.equalsIgnoreCase("Blue")) {
      fillColour = color(178, 199, 255);
    } else if (bagColour.equalsIgnoreCase("Black")) {
      fillColour = color(57, 57, 57);
    } else if (bagColour.equalsIgnoreCase("Brown")) {
      fillColour = color(188, 147, 103);
    } else if (bagColour.equalsIgnoreCase("Beige")) {
      fillColour = color(252, 241, 217);
    } else if (bagColour.equalsIgnoreCase("Green")) {
      fillColour = color(139, 219, 164);
    } else if (bagColour.equalsIgnoreCase("Grey")) {
      fillColour = color(224, 224, 224);
    } else if (bagColour.equalsIgnoreCase("Purple")) {
      fillColour = color(231, 191, 237);
    } else if (bagColour.equalsIgnoreCase("Yellow")) {
      fillColour = color(250, 241, 144);
    } else if (bagColour.equalsIgnoreCase("Pink")) {
      fillColour = color(250, 192, 237);
    } else if (bagColour.equalsIgnoreCase("Navy")) {
      fillColour = color(91, 106, 180);
    } else if (bagColour.equalsIgnoreCase("Red")) {
      fillColour = color(237, 115, 117);
    } else if (bagColour.equalsIgnoreCase("Orange")) {
      fillColour = color(242, 200, 115);
    } else if (bagColour.equalsIgnoreCase("N/A")) {
      fillColour = color(255, 255, 255);
    }


    if (bagType.equalsIgnoreCase("Other")) {

      stroke(227, 244, 245);
      line(x-currentBagSize/2, y,
        x+currentBagSize/2, y);
    } else {
      stroke(245, 252, 252, 20);
      fill(fillColour);

      if (bagType.equalsIgnoreCase("Tote bag")) {

        ellipse(x, y, currentBagSize, currentBagSize);
      } else if (bagType.equalsIgnoreCase("Backpack")) {

        rect(x, y, currentBagSize, currentBagSize);
      } else if (bagType.equalsIgnoreCase("Shoulder bag")) {

        triangle(
          x, y-currentBagSize/2,
          x-currentBagSize/2, y+currentBagSize/2,
          x+currentBagSize/2, y+currentBagSize/2
          );
      } else if (bagType.equalsIgnoreCase("Shopping bag")) {

        quad(
          x, y-currentBagSize/2,
          x+currentBagSize/2, y,
          x, y+currentBagSize/2,
          x-currentBagSize/2, y
          );
      } else if (bagType.equalsIgnoreCase("Crossbody bag")) {

        beginShape();

        vertex(x-currentBagSize/2, y-currentBagSize/4);
        vertex(x-currentBagSize/4, y-currentBagSize/2);
        vertex(x+currentBagSize/4, y-currentBagSize/2);
        vertex(x+currentBagSize/2, y-currentBagSize/4);
        vertex(x+currentBagSize/2, y+currentBagSize/4);
        vertex(x-currentBagSize/2, y+currentBagSize/4);

        endShape(CLOSE);
      }
    }
  }
}
