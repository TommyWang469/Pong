// Ball — knows how to move itself, bounce off walls and paddles,
// and report when it has left the screen.

class Ball {
  float x, y;
  float size = 14;
  float vx, vy;            // velocity
  float serveSpeed = 5;    // horizontal speed on a fresh serve
  float maxSpeed = 12;

  Ball() {
    x = width / 2;
    y = height / 2;
  }

  // put the ball in the center and launch it left (-1) or right (1)
  void serve(int dir) {
    x = width / 2;
    y = height / 2;
    vx = serveSpeed * dir;
    vy = random(-3, 3);
  }

  void update() {
    x += vx;
    y += vy;

    // bounce off top and bottom walls
    if (y < size/2 || y > height - size/2) {
      y = constrain(y, size/2, height - size/2);
      vy = -vy;
    }
  }

  // check one paddle; if we're touching it, bounce off
  void bounceOff(Paddle p) {
    boolean touching =(abs(x - p.x) < (p.w + size)/2) && (abs(y - p.y) < (p.h + size)/2);
    if (!touching) return;

    //
    float offset = (y - p.y) / (p.h / 2);
    vx = constrain(-vx * 1.05, -maxSpeed, maxSpeed);  // flip + speed up
    vy = offset * 6;                                  // edge hits = sharp angle

    // push out of the paddle so we can't get stuck inside it
    if (x < p.x) x = p.x - (p.w + size)/2;
    else         x = p.x + (p.w + size)/2;
  }

  boolean isOffLeft()  { return x < 0; }
  boolean isOffRight() { return x > width; }

  void display() {
    rect(x, y, size, size);
  }
}
