# サーボ 1 台分の書き込み結果 (モジュールのファームが SERVO パケットで送ってくる)
# 「返事を受け取れたか」であって、サーボが目標の角度に着いたかではない

uint8 NOT_TRIED = 0  # まだ書き込んでいない
uint8 OK = 1         # サーボから返事があった
uint8 FAILED = 2     # 返事が無かった (サーボの電源が入っていない / 配線 / ID 違い)

int32 servo          # ICS ID 0..5
uint8 stretch        # 起動時のストレッチの書き込み (NOT_TRIED / OK / FAILED)
uint8 command        # 最後の角度指令 / 脱力の書き込み (NOT_TRIED / OK / FAILED)
