# Rev C 单层 TC4 底板

加工件为一块 164 × 100 × 3 mm 的 TC4 钛合金板。按 [底板工程图](TC4底板工程图-RevC.pdf)核对公差和孔位，以 [base-RevC.dxf](DXF/base-RevC.dxf) 的毫米坐标出加工轮廓。[底板 STL](CAD/base-RevC.stl)可用于三维查看。

[现场装车手册](../../../01-自制车架与完整小车/00-先看这份装车手册.pdf)第 2–6 页给出数量、穿带和试配顺序，末页可以按原尺寸打印核对 08B 与 G 槽。

| 部件 | 当前文件 |
| --- | --- |
| 底板与 19A–19D 车头件 | [OpenSCAD 源](CAD/chassis.scad) · [车头打印件](打印STL/车头七件/) |
| 08B 偏置测速架 | [OpenSCAD 源](CAD/08B-偏置测速架.scad) · [STL](打印STL/测速-先试一侧/08B-偏置测速架.stl) |
| 24 Nano 四角托架 | [OpenSCAD 源](CAD/24号托架.scad) · [两件检具和四角一盘](打印STL/24Nano/) |
| 后滑脚 | [三种标准高度及参数源](打印STL/09临时滑脚-量高度只选一件/) |

在 OpenSCAD 打开对应源文件，毫米原比例。底板先选 part=base。output 选 cut 可导出 DXF，选 solid 可导出 STL。两根 10 号铜柱装好且底板水平后实测 H，仅打印合适的一款滑脚。

[组员装配包](https://github.com/S4kuzy0/silk-road-smart-car/releases/download/revc-20261209/RevC-assembly-kit.zip)附 60 步视频及整套程序。打印缩放和零件间隙按现有实物核对。锁紧后，左右轮各正反慢转三整圈，确认轮胎、码盘和叉口之间没有接触。
