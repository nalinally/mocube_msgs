# /vision/used トピック。/module_states の位置のうち、カメラの画像で確かめたもの (mocube_estimator が出す)
# ModuleState に足さないのは、これまでの rosbag を読めなくしないため

float64 t               # publish した時刻 (UNIX time [s])
MeasuredAxes[] modules  # 一度でも確かめたモジュールだけ。ID 順
