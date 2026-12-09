String[] rawData;
String[][] data;

//stores the x and y coordinates 
float x;
float y;

String selectedShape = "All";

Bag[] bags;




void setup() {
  size(1000, 1000);

  background(252, 250, 247);

  frameRate(60);

//loads the csv file from the data folder 
  rawData = loadStrings("myData1.csv");
  
//creates a 2d array with the same no. of rows as the table
  data = new String[rawData.length][];
//goes through every row in the file
  for (int i = 0; i < rawData.length; i++) {
//splits each row into seperate values using a comma 
    String[] dataItems = split(rawData[i], ",");

    data[i] = new String[dataItems.length];

    for (int d = 0; d < dataItems.length; d++) {
      
      data[i][d] = trim(dataItems[d]);
    }
  }

  bags = new Bag[data.length];

  for (int i = 0; i < data.length; i++) {


    String bagType = trim(data[i][1]);
    String bagColour = trim(data[i][2]);
    String bagSizeCategory = trim(data[i][3]);

//creates a new Bag object using the table information
    bags[i] = new Bag(bagType, bagColour, bagSizeCategory);
  }

//draws rectangles from the centre 
  rectMode(CENTER);
}



void draw() {

  //horizontal line near the top of the creen 
  stroke(180, 180, 180);
  line(0, 25, width, 25);


  // updates the movement of each bag
  for (int i = 0; i < bags.length; i++) {

    if (bags[i] != null) {
      bags[i].update();
    }
  }


  // connect bags of the same type with a line 
  for (int i = 0; i < bags.length; i++) {

    // skips empty arrays 
    if (bags[i] == null) continue;

//compares the bag chosen with the bag after it 
    for (int j = i + 1; j < bags.length; j++) {

      if (bags[j] == null) continue;

// calculates the distance between two bags 
      float distance = dist(
        bags[i].x, bags[i].y,
        bags[j].x, bags[j].y
        );

// checks how close they are and whether they are the same type 
      if (bags[i].bagType.equalsIgnoreCase(bags[j].bagType)
        && distance < 150) {

        stroke(227, 244, 255, 80);
        strokeWeight(1);

//draws a line connecting the two bags 
        line(
          bags[i].x, bags[i].y,
          bags[j].x, bags[j].y
          );
      }
    }
  }


  // displays each bag
  for (int i = 0; i < bags.length; i++) {

    if (bags[i] == null) continue;

// checks whether 'al' or a specific shape is selected 
    if (selectedShape.equals("All") ||
      bags[i].bagType.equalsIgnoreCase(selectedShape)) {

        // draws the selected bag 
      bags[i].display();
    }


    // checks whether the mouse is hovering over a bag 
    if (dist(mouseX, mouseY,
      bags[i].x, bags[i].y) < bags[i].currentBagSize/2) {

      fill(250, 235, 245);
      stroke(247, 172, 222);

      rectMode(CORNER);
      rect(5, 5, 400, 18);

      fill(2);
      textSize(13);
      
      // dsiplays the bag type, colour and size 
      text("Bag: " + bags[i].bagType, 40, 20);
      text("Colour: " + bags[i].bagColour, 160, 20);
      text("Size: " + bags[i].bagSizeCategory, 250, 20);

      rectMode(CENTER);
    }
  }
}


void keyPressed() {

  if (key == '1') {
    selectedShape = "Tote bag";
  }
  if (key == '2') {
    selectedShape = "Backpack";
  }
  if (key == '3') {
    selectedShape = "Shoulder Bag";
  }
  if (key == '4') {
    selectedShape = "Shopping Bag";
  }
  if (key == '6'){
    selectedShape = "Other";
  }
  if (key == '5'){
    selectedShape = "Crossbody bag";
  }
  if (key == '0'){
    selectedShape = "All";
  }

  // resets the screen
  if (key == BACKSPACE ) {
    background(252, 250, 247);
  }
  // pauses the movement
  if ( key == ENTER ) {
    noLoop();
  }
  // unpauses the movement
  if (key == 'r' || key == 'R') {
    loop();
  }
}
