# 1 モジュール (AtomS3) 分の状態

int32 id             # device_manager が払い出した ID (0 始まり)
string mac           # Wi-Fi MAC アドレス (大文字, "DC:54:75:CB:BF:2C")
string addr          # 最後にパケットを受けた送信元 IP
float64 last_seen    # 最後に HEARTBEAT を受けた時刻 (UNIX time [s])
bool online          # last_seen から timeout 秒以内なら true
IrReceiver[] receivers  # 赤外線受信器ごとの隣接情報 (u, r, f の順)
ServoStatus[] servos    # サーボごとの書き込み結果 (サーボ 0..5 の順)。SERVO を一度も受けていなければ空
float64 servos_t        # 最後に SERVO を受けた時刻 (UNIX time [s])。未受信なら 0
# サーボ 0..5 の電流 (ファームが getCur で読んだ ICS の値。0..63 正転 / 64..127 逆転)。
# 最後の指令に返事が無かったサーボ・読めなかったサーボは -1。CUR を一度も受けていなければ全部 -1
# (受けたかどうかは servo_currents_t で見る)
int32[] servo_currents
# servo_currents を向きつきの連続値にしたもの (正転 0..63 → +0..+63、逆転 64..127 → -0..-63)。
# 読まなかったサーボは NaN (PlotJuggler では線が切れる)。servo_currents と同じ長さ
float64[] servo_currents_signed
float64 servo_currents_t  # 最後に CUR を受けた時刻 (UNIX time [s])。未受信なら 0
