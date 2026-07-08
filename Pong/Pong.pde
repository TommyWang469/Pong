// game states
final int MENU = 0, PLAY = 1, WIN = 2;
int state = MENU;

// the objects
Paddle leftPaddle, rightPaddle;
Ball ball;

// score
int leftScore = 0, rightScore = 0;
int winScore = 5;
String winner = "";

// held keys
boolean wHeld, sHeld, upHeld, downHeld;

void setup() {
  size(800, 500);
  textAlign(CENTER, CENTER);
  rectMode(CENTER);
  

  leftPaddle  = new Paddle(40);
  rightPaddle = new Paddle(width - 40);
  ball        = new Ball();
}

void draw() {
  background(0);
  if (state == MENU) {
    drawMenu();
  } else if (state == PLAY) {
    updateGame();
    drawGame();
  } else {  // WIN
    drawGame();
    drawWinBanner();
  }
}

//GAME LOGIC

void updateGame() {
  // input -> paddles
  if (wHeld) leftPaddle.move(-1);
  if (sHeld) leftPaddle.move(1);

  if (upHeld)   rightPaddle.move(-1);
  if (downHeld) rightPaddle.move(1);

  // ball does its own physics
  ball.update();
  ball.bounceOff(leftPaddle);
  ball.bounceOff(rightPaddle);

  // scoring
  if (ball.isOffLeft())  { rightScore++; afterPoint(-1); }
  if (ball.isOffRight()) { leftScore++;  afterPoint(1);  }
}

void afterPoint(int serveDir) {
  if (leftScore >= winScore)  {winner = "LEFT PLAYER";  state = WIN; return;}
  if (rightScore >= winScore) {winner = "RIGHT PLAYER"; state = WIN; return;}
  ball.serve(serveDir);   // serve toward the side that conceded
}

void startGame() {
  leftScore = 0;
  rightScore = 0;
  leftPaddle.reset();
  rightPaddle.reset();
  ball.serve(random(1) < 0.5 ? 1 : -1);   
  state = PLAY;
}

//DRAWING

void drawGame() {
  fill(255);
  rect(width/2, height/2, 4, height);   

  textSize(48);
  text(leftScore, width/4,40);
  text(rightScore,3*width/4,40);

  leftPaddle.display();
  rightPaddle.display();
  ball.display();
}

void drawMenu() {
  fill(255);
  textSize(80);
  text("PONG", width/2, height/3);

  textSize(20);
  text("Left paddle:  W / S", width/2, height/2 + 10);
  text("Right paddle: UP / DOWN", width/2, height/2 + 40);
  text("First to " + winScore + " wins", width/2, height/2 + 70);

  textSize(26);
  text("Press ENTER to start", width/2, height - 80);
}

void drawWinBanner() {
  fill(0, 0, 0, 200);
  rectMode(CORNER);
  rect(0, 0, width, height);
  rectMode(CENTER);

  fill(255);
  textSize(54);
  text(winner + " WINS!", width/2, height/2 - 30);

  textSize(24);
  text(leftScore + " - " + rightScore, width/2, height/2 + 25);
  text("Press ENTER for the menu", width/2, height/2 + 70);
}

//INPUT

void keyPressed() {
  if (key == ENTER || key == RETURN) {
    if (state == MENU)     startGame();
    else if (state == WIN) state = MENU;
  }
  setKeyState(true);
}

void keyReleased() {
  setKeyState(false);
}

void setKeyState(boolean pressed) {
  if (key == CODED) {
    if (keyCode == UP)   upHeld = pressed;
    if (keyCode == DOWN) downHeld = pressed;
  } else {
    if (key == 'w' || key == 'W') wHeld = pressed;
    if (key == 's' || key == 'S') sHeld = pressed;
  }
}
