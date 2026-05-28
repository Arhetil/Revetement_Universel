


float nFrameAnimation, n;

float t;
float factor;
float margin;
int nIter;

String word;

int counter;
int lengthWord;
String currentCharacter;

Boolean makeMovie;





void setup() {
  size(1000, 1000);
  background(255);
  stroke(0, 0, 255);
  strokeWeight(1.2);
  
  
  nFrameAnimation = 50; 
  factor = 2.3;
  margin = 20;
  nIter = 15;
  
  makeMovie = true;
  
  word = "rulddldluru";
  lengthWord = word.length();
  counter = 1;
  
  n = 0;
}

void draw() {
  if (n == 0) {
    currentCharacter = word.substring(counter - 1, counter);
    counter ++;
    if (counter > lengthWord) {
      if (makeMovie) {exit();
      }
      counter = 1;
    }
    
  }
  background(10);
  //text(n, 20, 20);
  
  t = n / nFrameAnimation;
  
  universal2(width / 2, height / 2, min(height, width) / 2 - margin , nIter, factor, currentCharacter, t);
  
  if (makeMovie) {saveFrame("Animation/####.tif");}
  n++;
  
  if (n == nFrameAnimation) {
    n=0;
  }

}




void universal2(float xPos, float yPos, float size, int nIter, float factor, String directionAnimation, float t) {
  /*
  orientation dans 0 = Mileu, 1 = droite , 2 = haut, 3 = gauche, 4 = bas.
  factor supérieur à 2, proportion sur le segment pour mettre le deuxième point
  t entre 0 et 1, temps dans l'animation
  Direction Animation, u : up, d : down, l : left, r: right
  */
  if (nIter == 0 || size <= 0.1) {
  } else {
    
    //croix
    
    
     float shift; //
     float newsize; //
     
     float dir;
    

    if (directionAnimation.equals("l") || directionAnimation.equals("r")){
          //partie horizontale
          
      if (directionAnimation.equals("l") ){dir = -1;} else {dir = 1;} // si la direction est horizontale, on affiche à partir d'une droite horizontale
      
      line(xPos - size, yPos, xPos + size, yPos); // ligne horizontal
      
      for (int i= -nIter; i<=nIter; i++) { // on affiche 2  * nIter + 1 location sur cette droite, où reproduire le motif fractal
        shift = size * function(i + dir * t, factor); // le shift à faire par rapport à xPos pour atteindre la position du point en i.
                                                      // on le modifie par un parmaètre t pour l'animation
        newsize = size - abs(shift); // taille du motif au point i
        
        
        if (i < 0) { // partie droite
          universal(xPos + shift, yPos,  newsize, nIter - i, factor, 1); // on trace le motif direction droite pour les motifs à droite
        } else if (i > 0) {// partie gauche
          universal(xPos + shift, yPos,  newsize, nIter - i, factor, 3); // on trace le motif direction gauche pour le motif à gauche
        } else { // dans le cas i = 0, on trace aligné en haut ou en bas, selon la direction de l'animation
          if (dir == 1) {
            universal(xPos + shift, yPos, newsize, nIter - 1,factor,  3);
          } else {
            universal(xPos + shift, yPos, newsize, nIter - 1,factor,  1);
          }
        }
      }
      
    } else if (directionAnimation.equals("u") || directionAnimation.equals("d")) {
      //partie verticale
      
      if (directionAnimation.equals("u") ){dir = -1;} else {dir = 1;}
      
      line(xPos, yPos -  size, xPos, yPos + size);
      for (int i= -nIter; i<=nIter; i++) {
        shift = size * function(i + dir * t, factor);
        newsize = size - abs(shift);
        
        
        
        if (i < 0) { // partie basse
          universal(xPos, yPos + shift,  newsize, nIter - i, factor, 2);
        } else if (i > 0){// partie haute
          universal(xPos , yPos + shift,  newsize, nIter - i, factor, 4);
        } else {
          if (dir == 1) {
            universal(xPos , yPos + shift,  newsize, nIter - 1, factor, 4);
          } else {
            universal(xPos , yPos + shift,  newsize, nIter - 1, factor, 2);
            
          }
        }
      }
    } else  {}


   
  }
}



void universal(float xPos, float yPos, float size, int nIter, float factor, int orientation) {
  /*
  orientation dans 0 = Mileu, 1 = droite , 2 = haut, 3 = gauche, 4 = bas.
  factor entre 0 et 1, proportion sur le segment pour mettre le deuxième point
  */
  if (nIter == 0 || size <= 1) {
  } else {
    /*croix*/
    
    //croix
    
    line(xPos - size, yPos, xPos + size, yPos);
    line(xPos, yPos - size, xPos, yPos + size);
    
     float shift = size * function(1, factor);
     float newsize = size - shift;
    
    //partie droite
    if (orientation != 3) {
    universal(xPos - shift, yPos,  newsize, nIter - 1, factor, 1);
    }
    
    //partie haut
    if (orientation != 4) {
    universal(xPos , yPos - shift,  newsize, nIter - 1, factor, 2);
    }
    
    //partie gauche
    if (orientation != 1) {
    universal(xPos + shift, yPos, newsize, nIter - 1, factor, 3);
    }
    
    //partie bas
    if (orientation != 2) {
    universal(xPos, yPos + shift,  newsize, nIter - 1, factor, 4);
    }
  }
}

float functionold(float x, float factor) {
  return (1 - pow(factor, x)) / (1 + pow(factor, x));
}

float function(float x, float factor) {
  if (x >= 0){
    return 1 - pow(1/factor, x);
  }  else {
    return -1 + pow(1/factor, abs(x));
  }
}
