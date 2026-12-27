module shapeN(d, n=8) { // 这个d是中心点到N边形的边的垂直距离
    radius = d / cos(360/n/2) ;
    angles = [(360/n/2) : (360/n) : 360 ];
    points = [for (a = angles) [radius * cos(a), radius * sin(a)]];

    polygon(points); // 生成N边形
}



module chamferball(d) {
    n=8;
    small_d = d * tan(360/n/2);

    hull() {
        translate([0, 0, d-0.002])
        linear_extrude(0.002)
        shapeN(small_d);

        translate([0, 0, small_d-0.002])
        linear_extrude(0.002)
        shapeN(d);

        translate([0, 0, -small_d])
        linear_extrude(0.002)
        shapeN(d);

        translate([0, 0, -d])
        linear_extrude(0.002)
        shapeN(small_d);
    }
}


module chamferball_2r(d_low, d_high) { // 上和旁边是一种大小，底是另一种
    n=8;
    small_d_low  = d_low  * tan(360/n/2);
    small_d_high = d_high * tan(360/n/2);

    hull() {
        translate([0, 0, d_high-0.002])
        linear_extrude(0.002)
        shapeN(small_d_high);

        translate([0, 0, small_d_high-0.002])
        linear_extrude(0.002)
        shapeN(d_high);

        translate([0, 0, -small_d_low])
        linear_extrude(0.002)
        shapeN(d_high);

        translate([0, 0, -d_low])
        linear_extrude(0.002)
        shapeN( d_high-(d_low-small_d_low) );
    }
}

color("blue", 0.2)
chamferball_2r(5, 20);