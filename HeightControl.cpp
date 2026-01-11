#include <iostream>
#include <vector>
#include <iomanip>

// PID制御のシミュレーション
int main() {
    float targetHeight = 300; // 目標高度 300cm
    float currentHeight = 0.0;   // 初期高度 0cm
    
    float Kp = 0.5;  // 比例定数
    float Ki = 0.01; // 積分定数
    float Kd = 0.2;  // 微分定数

    float error = 0, lastError = 0, integral = 0;

    std::cout << "--- Drone Height Control Simulation ---" << std::endl;
    std::cout << "Time | Current Height | Power Output" << std::endl;

    for (int t = 0; t < 20; ++t) {
        error = targetHeight - currentHeight;
        integral += error;
        float derivative = error - lastError;
        
        // PID計算
        float output = Kp * error + Ki * integral + Kd * derivative;
        
        // 高度の更新
        currentHeight += output * 0.1; 
        
        std::cout << std::setw(4) << t << " | " 
                  << std::fixed << std::setprecision(2) << currentHeight << " cm | " 
                  << output << std::endl;
        
        lastError = error;
    }

    return 0;
}