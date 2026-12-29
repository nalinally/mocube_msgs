# カメラの画像で測った 1 モジュール分の位置
# 軸の向きは ModuleState と同じ。原点はどこでもよい (使う側は固定のモジュールとの差だけを見る)

int32 id                      # Module.id
geometry_msgs/Point position  # モジュール中心の位置 [m]。画像では測れない向きの値は nan
float64 angle_deg             # 画像の面内の傾き [deg] (画像で反時計回りが正)
float64 score                 # 面の見本との一致度 (1 が完全に一致)
