// Processingの プ ロ グ ラ ム は 基 本 的 に 「 setup」 と 「 draw」 で 構 成 さ れ ま す 。
void setup() {
  size(400, 400);  // ウ ィ ン ド ウ の 大 き さ
  background(255); // 背 景 を 白 に
}
void draw() {
  background(255); // 画 面 を 毎 回 リ セ ッ ト （ 残 像 が 消 え る ）
  
  // --- if文 の 例 ---
  if (mousePressed) { // マ ウ ス が 押 さ れ て い る か ？
    fill(255, 100, 100); // 赤 っ ぽ い 色
  } else {
    fill(100, 150, 255); // 青 っ ぽ い 色
  }
  ellipse(mouseX, mouseY, 80, 80); // マ ウ ス 位 置 に 円 を 描 く
  
  // --- for文 の 例 ---
  // 画 面 の 下 に 10個 の 四 角 形 を 並 べ る
  for (int i = 0; i < 10; i++) {
    int x = 20 + i * 40; // 四 角 形 の x座 標 （ 40px間 隔 ）
    int y = height - 50; // 画 面 下 か ら 50pxの 高 さ
    fill(50, 200, 100); // 緑 色
    rect(x, y, 30, 30); // 四 角 形 を 描 く
  }
  
  // --- 説 明 用 の 文 字 ---
  fill(0);
  textSize(14);
  text("The circle changes color when the mouse is pressed", 10, 20);
}
