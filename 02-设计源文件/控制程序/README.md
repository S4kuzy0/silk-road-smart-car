# 控制程序

经典 Nano ATmega328P，Arduino AVR Boards 1.8.8，Pololu VL53L0X 1.3.1。

1. 打开 [DriveBench.ino](DriveBench/DriveBench.ino)，两轮架空，按[供电与换接说明](../电路与接线/Nano接线与上电.md)进行单轮及双轮点动。
2. 打开 [SilkRoad.ino](SilkRoad/SilkRoad.ino)，保持同目录的 .cpp 和 .h 齐全。赛道配置在 [Settings.h](SilkRoad/Settings.h)。
3. 依照[固件使用与复验](固件使用与复验.md)和[装车手册](../../01-自制车架与完整小车/00-先看这份装车手册.pdf)第 10–11 页烧录、标定和试跑。

[回归测试](tests/) · [引脚定义](SilkRoad/Hardware.h)
