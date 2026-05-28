


float factor;
float spacing;
 


void setup() {
  size(2000, 2000);
  background(255);
  noLoop();
  factor = 1.8; //between 1 and 2
}

void draw() {
  universal(1000, 1000, 950, 20, 0);
  save("universal.png");
}

void universal(float xPos, float yPos, float size, int nIter, int orientation) {
  /*
  orientation dans 0 = Mileu, 1 = droite , 2 = haut, 3 = gauche, 4 = bas.
  */
  if (nIter == 0 || size <= 1) {
  } else {
    /*croix*/
    float ecart = floor(size / factor);
    float newsize = size - ecart;
    
    //croix
    
    line(xPos - ecart, yPos, xPos + ecart, yPos);
    line(xPos, yPos - ecart, xPos, yPos + ecart);
    
    //partie droite
    if (orientation != 3) {
    universal(xPos - ecart, yPos,  newsize, nIter - 1, 1);
    }
    
    //partie haut
    if (orientation != 4) {
    universal(xPos , yPos - ecart,  newsize, nIter - 1, 2);
    }
    
    //partie gauche
    if (orientation != 1) {
    universal(xPos + ecart, yPos,  newsize, nIter - 1, 3);
    }
    
    //partie bas
    if (orientation != 2) {
    universal(xPos, yPos + ecart,  newsize, nIter - 1, 4);
    }
  }
}
