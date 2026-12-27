include <常数数字.scad>

/*
       v8 ------m------ v7
      /|               /|
    p/ |              / |
    /  |h           k/  |g
   /   |            /   |
v5 ------j------- v6    |
 |     |          |     |
 |     |          |     |
 |   v4 ------c---|-- v3
e|   /           f|   /
 |  /d            |  /b
 | /              | /
 |/               |/
v1 -------a------ v2
*/



module triangle_pillow(r, in_or_out,  edge) {
    module _triangle_pillow(r, h, rotate_degs, pos) { // r=直角边长
        color("black", 0.3)
        translate(pos)
        rotate(rotate_degs)
        linear_extrude(h)
        polygon([ [-0.01, -0.01] , [-0.01, r+0.01] , [r+0.01, -0.01] ]);
    }
    if (in_or_out == "out") {
        if (edge == "a" ) {
            h = x_shell_out_right - x_shell_out_left;
            rotate_degs = [90, 0, 90];
            pos = [x_shell_out_left, y_shell_out_front, z_shell_out_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "c" ) {
            h = x_shell_out_right - x_shell_out_left;
            rotate_degs = [90, 0, -90];
            pos = [x_shell_out_right, y_shell_out_rear, z_shell_out_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "j" ) {
            h = x_shell_out_right - x_shell_out_left;
            rotate_degs = [-90, 0, 90];
            pos = [x_shell_out_right, y_shell_out_front, z_shell_out_top];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "m" ) {
            h = x_shell_out_right - x_shell_out_left;
            rotate_degs = [-90, 0, -90];
            pos = [x_shell_out_left, y_shell_out_rear, z_shell_out_top];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "e" ) {
            h = z_shell_out_top - z_shell_out_btm;
            rotate_degs = [0, 0, 0];
            pos = [x_shell_out_left, y_shell_out_front, z_shell_out_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "f" ) {
            h = z_shell_out_top - z_shell_out_btm;
            rotate_degs = [0, 0, 90];
            pos = [x_shell_out_right, y_shell_out_front, z_shell_out_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "g" ) {
            h = z_shell_out_top - z_shell_out_btm;
            rotate_degs = [0, 0, 180];
            pos = [x_shell_out_right, y_shell_out_rear, z_shell_out_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "h" ) {
            h = z_shell_out_top - z_shell_out_btm;
            rotate_degs = [0, 0, -90];
            pos = [x_shell_out_left, y_shell_out_rear, z_shell_out_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "b" ) {
            h = y_shell_out_rear - y_shell_out_front;
            rotate_degs = [90, -90, 0];
            pos = [x_shell_out_right, y_shell_out_rear, z_shell_out_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "d" ) {
            h = y_shell_out_rear - y_shell_out_front;
            rotate_degs = [90, 0, 0];
            pos = [x_shell_out_left, y_shell_out_rear, z_shell_out_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "p" ) {
            h = y_shell_out_rear - y_shell_out_front;
            rotate_degs = [90, 90, 0];
            pos = [x_shell_out_left, y_shell_out_rear, z_shell_out_top];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "k" ) {
            h = y_shell_out_rear - y_shell_out_front;
            rotate_degs = [90, 180, 0];
            pos = [x_shell_out_right, y_shell_out_rear, z_shell_out_top];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
    }

    if (in_or_out == "in") {
        if (edge == "a" ) {
            h = x_shell_in_right - x_shell_in_left;
            rotate_degs = [90, 0, 90];
            pos = [x_shell_in_left, y_shell_in_front, z_shell_in_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "c" ) {
            h = x_shell_in_right - x_shell_in_left;
            rotate_degs = [90, 0, -90];
            pos = [x_shell_in_right, y_shell_in_rear, z_shell_in_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "j" ) {
            h = x_shell_in_right - x_shell_in_left;
            rotate_degs = [-90, 0, 90];
            pos = [x_shell_in_right, y_shell_in_front, z_shell_in_top];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "m" ) {
            h = x_shell_in_right - x_shell_in_left;
            rotate_degs = [-90, 0, -90];
            pos = [x_shell_in_left, y_shell_in_rear, z_shell_in_top];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "e" ) {
            h = z_shell_in_top - z_shell_in_btm;
            rotate_degs = [0, 0, 0];
            pos = [x_shell_in_left, y_shell_in_front, z_shell_in_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "f" ) {
            h = z_shell_in_top - z_shell_in_btm;
            rotate_degs = [0, 0, 90];
            pos = [x_shell_in_right, y_shell_in_front, z_shell_in_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "g" ) {
            h = z_shell_in_top - z_shell_in_btm;
            rotate_degs = [0, 0, 180];
            pos = [x_shell_in_right, y_shell_in_rear, z_shell_in_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "h" ) {
            h = z_shell_in_top - z_shell_in_btm;
            rotate_degs = [0, 0, -90];
            pos = [x_shell_in_left, y_shell_in_rear, z_shell_in_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "b" ) {
            h = y_shell_in_rear - y_shell_in_front;
            rotate_degs = [90, -90, 0];
            pos = [x_shell_in_right, y_shell_in_rear, z_shell_in_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "d" ) {
            h = y_shell_in_rear - y_shell_in_front;
            rotate_degs = [90, 0, 0];
            pos = [x_shell_in_left, y_shell_in_rear, z_shell_in_btm];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "p" ) {
            h = y_shell_in_rear - y_shell_in_front;
            rotate_degs = [90, 90, 0];
            pos = [x_shell_in_left, y_shell_in_rear, z_shell_in_top];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
        if (edge == "k" ) {
            h = y_shell_in_rear - y_shell_in_front;
            rotate_degs = [90, 180, 0];
            pos = [x_shell_in_right, y_shell_in_rear, z_shell_in_top];
            _triangle_pillow(r, h, rotate_degs, pos);
        }
    }

}
module tripyr_corner(in_or_out, peak) { // 三棱椎，用于削8个顶点
    module _tripry(a_tb, a_lr, h) { // a_tb=上下的三角边长 a_lr=左右的三角边长
        hull() {
            // 以底部为基准的上斜面
            polyhedron(
                        [
                            [0,    a_lr, h],
                            [a_lr, 0,    h],
                            [a_tb, a_tb, 0]
                        ] ,
                        [ [0, 1, 2] ]
            );
            // 以底部为基准的底面
            polyhedron(
                        [
                            [0, 0, 0],
                            [0, a_tb, 0],
                            [a_tb, 0, 0],
                            [a_tb, a_tb, 0]
                        ] ,
                        [ [0, 1, 2, 3] ]
            );
        }
    }
    module _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h) {
        translate(pos)
        rotate(rotate_degs)
        _tripry(a_tb, a_lr, h);
    }
    if (in_or_out == "out" ) {
        if (peak == 1) {
            a_tb = r_out_btm;
            a_lr = r_out_btm;
            h = r_out_btm;
            pos = [x_shell_out_left, y_shell_out_front, z_shell_out_btm];
            rotate_degs = [0, 0, 0];
            _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
        }
        if (peak == 2) {
            a_tb = r_out_btm;
            a_lr = r_out_btm;
            h = r_out_btm;
            pos = [x_shell_out_right, y_shell_out_front, z_shell_out_btm];
            rotate_degs = [0, 0, 90];
            _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
        }
        if (peak == 3) {
            a_tb = r_out_btm;
            a_lr = r_out_btm;
            h = r_out_btm;
            pos = [x_shell_out_right, y_shell_out_rear, z_shell_out_btm];
            rotate_degs = [0, 0, 180];
            _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
        }
        if (peak == 4) {
            a_tb = r_out_btm;
            a_lr = r_out_btm;
            h = r_out_btm;
            pos = [x_shell_out_left, y_shell_out_rear, z_shell_out_btm];
            rotate_degs = [0, 0, -90];
            _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
        }
        if (peak == 5) {
            a_tb = r_out_top;
            a_lr = r_out_btm;
            h = r_out_top;
            pos = [x_shell_out_left, y_shell_out_front, z_shell_out_top];
            rotate_degs = [180, 0, 90];
            _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
        }
        if (peak == 6) {
            a_tb = r_out_top;
            a_lr = r_out_btm;
            h = r_out_top;
            pos = [x_shell_out_right, y_shell_out_front, z_shell_out_top];
            rotate_degs = [180, 0, 180];
            _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
        }
        if (peak == 7) {
            a_tb = r_out_top;
            a_lr = r_out_btm;
            h = r_out_top;
            pos = [x_shell_out_right, y_shell_out_rear, z_shell_out_top];
            rotate_degs = [180, 0, -90];
            _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
        }
        if (peak == 8) {
            a_tb = r_out_top;
            a_lr = r_out_btm;
            h = r_out_top;
            pos = [x_shell_out_left, y_shell_out_rear, z_shell_out_top];
            rotate_degs = [180, 0, 0];
            _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
        }

    }
    // in好像不用
    if (in_or_out == "in" ) {
//         if (peak == 1) {
//             a_tb = r_in_btm;
//             a_lr = r_in_btm;
//             h = r_in_btm;
//             pos = [x_shell_in_left, y_shell_in_front, z_shell_in_btm];
//             rotate_degs = [0, 0, 0];
//             _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
//         }
//         if (peak == 2) {
//             a_tb = r_in_btm;
//             a_lr = r_in_btm;
//             h = r_in_btm;
//             pos = [x_shell_in_right, y_shell_in_front, z_shell_in_btm];
//             rotate_degs = [0, 0, 90];
//             _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
//         }
//         if (peak == 3) {
//             a_tb = r_in_btm;
//             a_lr = r_in_btm;
//             h = r_in_btm;
//             pos = [x_shell_in_right, y_shell_in_rear, z_shell_in_btm];
//             rotate_degs = [0, 0, 180];
//             _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
//         }
//         if (peak == 4) {
//             a_tb = r_in_btm;
//             a_lr = r_in_btm;
//             h = r_in_btm;
//             pos = [x_shell_in_left, y_shell_in_rear, z_shell_in_btm];
//             rotate_degs = [0, 0, -90];
//             _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
//         }
//         if (peak == 5) {
//             a_tb = r_in_top;
//             a_lr = r_in_btm;
//             h = r_in_top;
//             pos = [x_shell_in_left, y_shell_in_front, z_shell_in_top];
//             rotate_degs = [180, 0, 90];
//             _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
//         }
//         if (peak == 6) {
//             a_tb = r_in_top;
//             a_lr = r_in_btm;
//             h = r_in_top;
//             pos = [x_shell_in_right, y_shell_in_front, z_shell_in_top];
//             rotate_degs = [180, 0, 180];
//             _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
//         }
//         if (peak == 7) {
//             a_tb = r_in_top;
//             a_lr = r_in_btm;
//             h = r_in_top;
//             pos = [x_shell_in_right, y_shell_in_rear, z_shell_in_top];
//             rotate_degs = [180, 0, -90];
//             _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
//         }
//         if (peak == 8) {
//             a_tb = r_in_top;
//             a_lr = r_in_btm;
//             h = r_in_top;
//             pos = [x_shell_in_left, y_shell_in_rear, z_shell_in_top];
//             rotate_degs = [180, 0, 0];
//             _tripry_at_peak(pos, rotate_degs, a_tb, a_lr, h);
//         }

    }
}
