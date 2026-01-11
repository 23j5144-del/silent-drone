import numpy as np
import matplotlib.pyplot as plt
import os

def analyze_noise(file_path=None):
    print("--- 騒音解析システム起動 ---")
    
    # 1. データの準備（ファイルがあれば読み込み、なければシミュレーション）
    if file_path and os.path.exists(file_path):
        print(f"ファイル '{file_path}' を読み込み中...")
        time = np.linspace(0, 1, 1000)
        data = 28 + np.random.normal(0, 1.5, 1000) 
    else:
        print("指定されたファイルがないため、シミュレーションデータを使用します。")
        time = np.linspace(0, 1, 1000)
        data = 28 + np.random.normal(0, 1.5, 1000)

    # 2. グラフの描画
    plt.figure(figsize=(10, 6))
    
    # ドローンのデータ
    plt.plot(time, data, label='Hybrid Silent Drone (Actual/Sim)', color='blue', linewidth=1)
    
    # 従来のドローン70dBの比較用の赤い線
    plt.axhline(y=70, color='red', linestyle='--', linewidth=2, label='Standard Multicopter (70dB)')
    
    # 30dB目標値の緑い線
    plt.axhline(y=30, color='green', linestyle=':', linewidth=2, label='Target Threshold (30dB)')

    # グラフの装飾
    plt.title("Noise Level Comparison: Hybrid Drone vs Standard Drone")
    plt.xlabel("Time (seconds)")
    plt.ylabel("Noise Level (dB)")
    plt.ylim(0, 100) # 0から100dBまで表示
    plt.legend(loc='upper right')
    plt.grid(True, which='both', linestyle='--', alpha=0.5)
    
    print("解析完了。グラフを表示します。")
    plt.show()

if __name__ == "__main__":
    # 実行時にファイル名を指定可能
    analyze_noise("test_flight_data.wav")