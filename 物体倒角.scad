// $fs=0.4;

use <倒角用的球.scad>
use <向内缩小3D物体.scad>

module chamfer(r) {
    n=8; d = r / ( 1 - tan(360/n/2) );

    minkowski() {
        shrink(d)
        children();

        chamferball(d);
    }
}

// 如果倒角距离是3 ， 那么方块大小10不行，11行
chamfer(3) cube(11);
