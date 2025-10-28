float x1,y1,d1,x2,y2,d2,vx1,vy1,vx2,vy2,x3,y3,d3;
boolean live1 = true;
boolean live2 = true;
void setup(){
  size(600,400);
  x1 = random(width);
  y1 = random(height);
  d1 = d3 = d2 = 10;
  x2 = random(width);
  y2 = random(height);
  x3 = random(width);
  y3 = random(height);
  vx1 = random(3,5);
  vy1 = random(3,5);
  vx2 = random(3,5);
  vy2 = random(3,5);
}
void draw(){
  background(0,255,255);
  move();
  checkCatch();
  baseball(x1,y1,d1,live1);
  smile(x2,y2,d2,live2);
  snoopy(x3,y3,d3);
}
void mouseDragged(){
  x3 = mouseX;
  y3 = mouseY;
}
void move(){
  x1 += vx1;
  y1 += vy1;
  if(x1<0 || x1>width) vx1 = -vx1;
  if(y1<0 || y1>height) vy1 = -vy1;
  x2 += vx2;
  y2 += vy2;
  if(x2<0 || x2>width) vx2 = -vx2;
  if(y2<0 || y2>height) vy2 = -vy2;
}
void checkCatch(){
  if(live1){
    if(dist(x1,y1,x3,y3)<(d1+d3)*2){
      live1 = false;
      vx1 = vy1 = 0;
    } // dist
  } // live
    if(live2){
    if(dist(x2,y2,x3,y3)<(d2+d3)*2){
      live2 = false;
      vx2 = vy2 = 0;
    } // dist
  } // live
}
