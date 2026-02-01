float roll = 0, pitch = 0, yaw = 0;

void setup() {
  size(1200, 800, P3D);
  smooth(8);
}

void draw() {
  background(45, 55, 65);
  
  drawHUD();

  pushMatrix();
  translate(width/2, height/2 + 50, 0);
  
  // マウスで視点をシミュレート
  roll  = map(mouseX, 0, width, -PI/6, PI/6);
  pitch = map(mouseY, 0, height, PI/6, -PI/6);
  yaw   += 0.005;

  rotateX(pitch);
  rotateZ(roll);
  rotateY(yaw);
  
  drawAirshipModel();
  popMatrix();
}

void drawAirshipModel() {
  // 1. メインボディ
  fill(235, 245, 245);
  stroke(100, 150, 150);
  strokeWeight(1);
  pushMatrix();
  scale(2.5, 1.0, 1.0); // 横に長く
  sphere(100);
  popMatrix();

  // 2. 尾翼（垂直・水平フィン）
  fill(200, 210, 215);
  // 垂直尾翼（上）
  pushMatrix();
  translate(-180, -60, 0);
  rotateZ(radians(-20));
  box(60, 80, 5);
  popMatrix();
  // 垂直尾翼（下）
  pushMatrix();
  translate(-180, 60, 0);
  rotateZ(radians(20));
  box(60, 80, 5);
  popMatrix();
  // 水平尾翼（左右）
  pushMatrix();
  translate(-180, 0, 0);
  box(60, 5, 120);
  popMatrix();

  // 3. 下部カメラユニット
  pushMatrix();
  translate(50, 100, 0);
  fill(50);
  box(40, 40, 40); // カメラ本体
  fill(100);
  translate(10, 0, 0);
  rotateY(PI/2);
  ellipse(0, 0, 20, 20); // レンズ
  popMatrix();

  // 4. プロペラアーム（8箇所：上下・左右に配置）
  drawArms();
}

void drawArms() {
  stroke(80);
  strokeWeight(3);
  
  // 上部アーム(2本)
  for (int i = -1; i <= 1; i += 2) {
    pushMatrix();
    translate(i * 80, -90, 0);
    line(0, 0, 0, 0, -20, 0);
    drawPropPoint(0, -20, 0);
    popMatrix();
  }
  
  // 下部アーム(2本)
  for (int i = -1; i <= 1; i += 2) {
    pushMatrix();
    translate(i * 80, 90, 0);
    line(0, 0, 0, 0, 20, 0);
    drawPropPoint(0, 20, 0);
    popMatrix();
  }

  // 側面アーム（4本：前後に2本ずつ）
  for (int i = -1; i <= 1; i += 2) {
    for (int j = -1; j <= 1; j += 2) {
      pushMatrix();
      translate(i * 120, 0, j * 90);
      line(0, 0, 0, 0, 0, j * 30);
      drawPropPoint(0, 0, j * 30);
      popMatrix();
    }
  }
}

void drawPropPoint(float x, float y, float z) {
  pushMatrix();
  translate(x, y, z);
  fill(0, 255, 100); // 取付点の強調表示
  noStroke();
  sphere(5);
  popMatrix();
}

void drawHUD() {
  hint(DISABLE_DEPTH_TEST);
  fill(150, 255, 100);
  textSize(20);
  text("AIRSHIP DESIGN SIMULATOR", 40, 50);
  
  textSize(15);
  fill(255);
  text(String.format("ROLL  : %6.2f°", degrees(roll)), 40, 90);
  text(String.format("PITCH : %6.2f°", degrees(pitch)), 40, 120);
  text(String.format("YAW   : %6.2f°", degrees(yaw % TWO_PI)), 40, 150);
  
  // 画面下のグリッド
  stroke(255, 20);
  for(int i=0; i<width; i+=50) line(i, height-50, i, height);
  hint(ENABLE_DEPTH_TEST);
}
