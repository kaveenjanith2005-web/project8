class Ball {//creating a ball class

  //fields-data
  float x, y;//ball position
  float radius;
  float vx, vy;
  color col;


  //constractor
  Ball(float StartX, float StartY, float r) {
    x=StartX;
    y=StartY;
    radius=r;
    vx=random(-5,5);
    vy=random(-5,5);
    col=color(random(0,255),random(0,255),random(0,255));
  }
  void display() {
    fill(col);
    ellipse(x, y, radius, radius);
  }
  void update() {
    x= x+vx;
    y= y+vy;

    if ((x + radius/2 >width) ||(x - radius/2 <0))vx =-vx;
    if ((y +radius/2 > height)||(y- radius/2 <0))vy =-vy;
  }
}
