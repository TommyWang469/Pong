// Paddle — knows its position, how to move, and how to draw itself.

class Paddle {
  float x, y;              // center position
  float w = 10, h = 70;
  float speed = 6;

  Paddle(float startX) {
    x = startX;
    y = height / 2;
  }

  // dir is -1 (up) or 1 (down)
  void move(int dir) {
    y += dir * speed;
    keepOnScreen();
  }

  void keepOnScreen() {
    y = constrain(y, h/2, height - h/2);
  }

  void reset() {
    y = height / 2;
  }

  void display() {
    rect(x, y, w, h);
  }
}
