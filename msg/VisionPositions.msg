# /vision/positions トピック。カメラの画像 1 コマで測った全モジュールの位置

float64 t                   # 撮った時刻 (UNIX time [s])。届いた時刻ではない
VisionPosition[] positions  # 測れたモジュールだけ
