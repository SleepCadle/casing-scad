use <倒角用的球.scad>

// r是用户真正想实现倒角的三角形直角边的距离，d是所需要的倒角球（非圆）的XY截面八边形的边到中心的距离，d比r大


// 上下两种不同半径
module linear_extrude_chamfer_2r(h, r_low, r_high)
{
    n=8;
    d_low  = r_low  / ( 1 - tan(360/n/2) );
    d_high = r_high / ( 1 - tan(360/n/2) );
    minkowski() {
        translate([0, 0, d_low])
        linear_extrude(h-d_high-d_low)
        offset(-d_high, chamfer=false)
        children();

        chamferball_2r(d_low, d_high);
    }
}
module linear_extrude_chamfer(h, r)
{
    linear_extrude_chamfer_2r(h, r, r) { children(); }
}

color("red", 0.1)
linear_extrude_chamfer_2r(50, 5, 10)
{
    circle(40);
}
