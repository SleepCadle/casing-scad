 
// SleepCadle 衣端 外壳设计 生成 上壳、下壳 的 OpenSCAD代码
// 末尾处启用哪一行决定是生成上壳还是下壳
// 需要一个 2d.dxf 文件，是软链接，指向 衣端v4.0外壳设计.dxf
// Licensed under GPL v3

// $fa=3;
$fs=0.1;

include <常数数字.scad>
use <立方体倒角.scad>
use <倒角用的球.scad>
use <物体倒角.scad>
use <直线拉伸带倒角.scad>


// hide_topbtm = true; // 去掉顶底看清楚里面

module inspace_square() {
    translate([x_shell_in_left, y_shell_in_front])
    square([
            x_shell_in_right - x_shell_in_left,
            y_shell_in_rear  - y_shell_in_front
            ]);
}

module outspace_square() {
    translate([x_shell_out_left, y_shell_out_front])
    square([
            x_shell_out_right - x_shell_out_left,
            y_shell_out_rear  - y_shell_out_front
            ]);
}

module inspace() {

    color("blue", 0.1)
    difference() {
        translate([0, 0, z_shell_in_btm])
        linear_extrude(inspace_h)
        inspace_square();

        triangle_pillow(r_in_top, "in", "j");
        triangle_pillow(r_in_top, "in", "k");
        triangle_pillow(r_in_top, "in", "m");
        triangle_pillow(r_in_top, "in", "p");
    }
}
module outspace() {
    difference() {
        color("#0055ff", 0.1)
        translate([0, 0, z_shell_out_btm])
        linear_extrude(outspace_h)
        outspace_square();

        triangle_pillow(r_out_btm, "out", "a");
        triangle_pillow(r_out_btm, "out", "b");
        triangle_pillow(r_out_btm, "out", "c");
        triangle_pillow(r_out_btm, "out", "d");
        triangle_pillow(r_out_btm, "out", "e");
        triangle_pillow(r_out_btm, "out", "f");
        triangle_pillow(r_out_btm, "out", "g");
        triangle_pillow(r_out_btm, "out", "h");

        triangle_pillow(r_out_top, "out", "j");
        triangle_pillow(r_out_top, "out", "k");
        triangle_pillow(r_out_top, "out", "m");
        triangle_pillow(r_out_top, "out", "p");

        tripyr_corner("out", 1);
        tripyr_corner("out", 2);
        tripyr_corner("out", 3);
        tripyr_corner("out", 4);
        tripyr_corner("out", 5);
        tripyr_corner("out", 6);
        tripyr_corner("out", 7);
        tripyr_corner("out", 8);

        cm2hole();

        dig_topshelltop();

        // 螺丝头空间挖空(顶）
        translate([0, 0, z_screwhead_space_btm + tk_screwhead_h + 0.01])
        screwspace_dig();




        if (hide_topbtm==true) {
            echo ("去掉顶底开发调试");
            translate([0, 0, -100])
            linear_extrude(999)
            inspace_square();
        }
    }
}

module cpillow() {
    color("black", alpha=0.2)
    difference() {
        translate([x_chole, y_chole])
        union() {
            // 中间柱本身
            translate([0, 0, z_shell_in_btm])
            linear_extrude(inspace_h)
            circle(d_chole_pillow/2);

            // 螺丝头空间加厚(注意这不是挖空，是加厚）
            color("red", 0.5)
            translate([0, 0, z_screwhead_space_btm])
            linear_extrude(tk_screwhead_h + screwhead_h + gap_screwhead_h)
            circle( ( screwhead_d + gap_screwhead_d + tk_screwhead_d )/2);

        }


        cm2hole();

        // 螺丝头空间挖空(顶）
        translate([0, 0, z_screwhead_space_btm + tk_screwhead_h + 0.01])
        screwspace_dig();
    }

//     // 牺牲层
//     translate([x_chole, y_chole]) {
//         translate([0, 0, z_shell_out_btm + gap_screwhead_h + screwhead_h])
//         linear_extrude(0.2)
//         circle( d_m2_hole / 2 );
//
//         translate([0, 0, z_shell_out_top - gap_screwhead_h - screwhead_h - 0.2])
//         linear_extrude(0.2)
//         circle( d_m2_hole / 2 );
//     }
}
module cm2hole() {
    translate([x_chole, y_chole, -50 ])
    linear_extrude(99) circle( ( d_m2_hole - reserve_d_m2_hole ) / 2 );
}
module screwspace_dig() {
        translate([x_chole, y_chole])
        linear_extrude(screwhead_h + gap_screwhead_h )
        circle( ( screwhead_d + gap_screwhead_d ) / 2 );
}

module btm_thicker() {
    h_btm_thicker = h_space_down - gap_pcb_btm_n_btm_more;

    difference() {
        translate([0, 0, z_shell_in_btm])
        difference() {
            linear_extrude(h_btm_thicker)
            inspace_square();

            linear_extrude(h_btm_thicker+0.01)
            import("2d.dxf", layer="底-字版本号");

            linear_extrude(h_btm_thicker+0.01)
            import("2d.dxf", layer="底-加厚挖转成块");

        }
    }
}


module dig_topshelltop() {
    translate([0, 0, z_shell_in_top-3])
    linear_extrude(20)
    import("2d.dxf", layer="顶-壳挖孔");
}



module shell_basic() {
    difference() {
        union() {
            difference() {
                outspace();
                inspace();
            }
            btm_thicker();
            top_thicker();
            cpillow();
        }

        cm2hole();

        // 螺丝头空间挖空(顶）
        translate([0, 0, z_screwhead_space_btm + tk_screwhead_h + 0.01])
        screwspace_dig();

    }
}

module btmshellbodybasic() {
    // 正确的顺序是outspace在上inspace在下，并都在difference里，不要注释difference
    difference() {
        shell_basic();

        translate([0, 0, pcbh + h_btmshell_maxupspace])
        linear_extrude(100)
        square([300, 300], center=true);
    }
}

module btmshell_front_dig() {
    translate([0, y_shell_in_front+0.01, 0])
    rotate([90, 0, 0])
    linear_extrude(tk_front+0.1)
    translate([0, 10, 0])
    import("2d.dxf", layer="前-下壳挖");
}
module btmshell_rear_dig() {
    translate([0, y_shell_out_rear + 0.01, 0])
    rotate([90, 0, 0])
    linear_extrude(tk_rear+0.1)
    translate([0, 30, 0])
    import("2d.dxf", layer="后-下壳挖");
}
module btmshell_right_dig() {
    translate([ x_shell_out_right + 0.01, 0, 0])
    rotate([0, -90, 0])
    linear_extrude(tk_right+0.1)
    translate([10, 0, 0])
    import("2d.dxf", layer="右-下壳挖");
}
module btmshell_left_dig() {
    translate([ x_shell_in_left + 0.01, 0, 0])
    rotate([0, -90, 0])
    linear_extrude(tk_left+0.1)
    translate([30, 0, 0])
    import("2d.dxf", layer="左-下壳挖");
}

module topshellbodybasic() {
    color("#8484c5", 0.3)
    difference() {
        shell_basic();

        translate([0, 0, pcbh + h_btmshell_maxupspace])
        rotate([180, 0, 0])
        linear_extrude(100)
        square([300, 300], center=true);

//         // 如果壳前后不分成两块，就不需要这个了
//         translate([0, 0, z_shell_in_top - r_in_top])
//         linear_extrude(100)
//         square([300, 300], center=true);

    }
}
module topshell_front_add() {
    translate([0, y_shell_in_front, 0])
    rotate([90, 0, 0])
    linear_extrude(tk_front)
    translate([0, 10, 0])
    import("2d.dxf", layer="前-上壳加");
}
module topshell_left_add() {
    translate([ x_shell_in_left, 0, 0])
    rotate([0, -90, 0])
    linear_extrude(tk_left)
    translate([30, 0, 0])
    import("2d.dxf", layer="左-上壳加");
}
module topshell_right_add() {
    translate([ x_shell_out_right, 0, 0])
    rotate([0, -90, 0])
    linear_extrude(tk_right)
    translate([10, 0, 0])
    import("2d.dxf", layer="右-上壳加");
}
module topshell_rear_add() {
    translate([0, y_shell_out_rear, 0])
    rotate([90, 0, 0])
    linear_extrude(tk_rear)
    translate([0, 30, 0])
    import("2d.dxf", layer="后-上壳加");
}
//-----------------
module left_led_dig() {
    translate([ x_shell_in_left+4, 0, 0])
    rotate([0, -90, 0])
    linear_extrude(tk_left+5)
    translate([30, 0, 0])
    import("2d.dxf", layer="左LED孔");
}


module tempr_front_dig() {
    translate([0, y_shell_in_front+gap_jam+tk_jam+0.01, 0])
    rotate([90, 0, 0])
    linear_extrude(tk_front+5)
    translate([0, 10, 0])
    import("2d.dxf", layer="前-温度挖");
}

module switch_dig() {
    module _dig (thin_tk) {
        hull() {
            translate([0, 0, tk_left + 0.03])
            linear_extrude(0.01) import("2d.dxf", layer="左开关-大框外");

            translate([0, 0, thin_tk])
            linear_extrude(0.01) import("2d.dxf", layer="左开关-大框内");
        }
        hull() {
            translate([0, 0, thin_tk])
            linear_extrude(0.01) import("2d.dxf", layer="左开关-小框外");

            translate([0, 0, 0.4])
            linear_extrude(0.01) import("2d.dxf", layer="左开关-挖穿");
        }

        linear_extrude(0.4) import("2d.dxf", layer="左开关-挖穿");
    }
    translate([ x_shell_in_left + 0.01, 0, 0])
    rotate([0, -90, 0])
    translate([30, 0, 0])
    {
        _dig(0.6);
    }
}
module switch_thicker() {
    tk=0.8;
    translate([ x_shell_in_left +tk, 0, 0])
    rotate([0, -90, 0])
    linear_extrude(tk)
    translate([30, 0, 0])
    import("2d.dxf", layer="左开关-内加厚");
}

module topspeakerthin_dig() {
    translate([0, 0, z_shell_in_top-0.01])
    {
        linear_extrude(tk_top-tk_speaker) import("2d.dxf", layer="顶-喇叭薄");

    }
}

//======================








module btmshell() {
    color("blue", 0.1)
    difference(){
        btmshellbodybasic();


        btmshell_front_dig();
        btmshell_rear_dig();
        btmshell_right_dig();
        btmshell_left_dig();

        tempr_front_dig();

        switch_dig();

    }
    switch_text();
}
module topshell() {
    color("gray", 0.2)
    difference() {
        union() {
            difference() {
                union() {
                    topshellbodybasic();
                    intersection() {
                        shell_basic();
                        topshell_front_add();
                    }
                    intersection() {
                        shell_basic();
                        topshell_left_add();
                    }
                    intersection() {
                        inspace();
                        switch_thicker();
                    }
                    intersection() {
                        shell_basic();
                        topshell_right_add();
                    }
                    intersection() {
                        shell_basic();
                        topshell_rear_add();
                    }
                }

                left_led_dig();
                tempr_front_dig();
                switch_dig();
                topspeakerthin_dig();
            }
        }
        text_top();
    }
}


module ears_btm() {
    h1=2;
    r1=0.4;
    linear_extrude_chamfer_2r(h1,r_out_btm,  r1 ) {
        import("2d.dxf", layer="耳朵-下壳-左下角");
    }
    h_slope1 = 2.5;
    translate([0, 0, h1-r1*2]) {
        minkowski() {
            hull() {
                linear_extrude(0.01) import("2d.dxf", layer="耳朵-下壳-左下角-斜");
                translate([0, -2.7,  0])
                    linear_extrude(0.01) import("2d.dxf", layer="耳朵-下壳-左下角-斜");
                translate([0, 0, h_slope1])
                    linear_extrude(0.01) import("2d.dxf", layer="耳朵-下壳-左下角-斜");
            }
        chamferball(r1);
        }
    }

//     linear_extrude_chamfer(3, 0.3) {
//         import("2d.dxf", layer="耳朵-下壳-右下角");
//     }



    h3=3.5;
    r3=0.3;
    linear_extrude_chamfer(h3, r3) {
        import("2d.dxf", layer="耳朵-下壳-右上角");
    }
    h_slope3 = 2.5;
    translate([0, 0, h3-r3*2]) {
        minkowski() {
            hull() {
                linear_extrude(0.01) import("2d.dxf", layer="耳朵-下壳-右上角-斜1");
                translate([0, 2.7,  0])
                    linear_extrude(0.01) import("2d.dxf", layer="耳朵-下壳-右上角-斜1");
                translate([0, 0, h_slope3])
                    linear_extrude(0.01) import("2d.dxf", layer="耳朵-下壳-右上角-斜1");
            }
        chamferball(r3);
        }

        minkowski() {
            hull() {
                linear_extrude(0.01) import("2d.dxf", layer="耳朵-下壳-右上角-斜2");
                translate([0, 2.7,  0])
                    linear_extrude(0.01) import("2d.dxf", layer="耳朵-下壳-右上角-斜2");
                translate([0, 0, h_slope3])
                    linear_extrude(0.01) import("2d.dxf", layer="耳朵-下壳-右上角-斜2");
            }
        chamferball(r3);
        }
    }



}
module ears_top() {
    color("#0055ff", 0.6) translate([0, 0, pcbh + 1.2 ]) // pcbh后要加的值是要2D那边画的高度
    {
    h = 3.5;
    r = 0.3;

    linear_extrude_chamfer(h, r) {
        import("2d.dxf", layer="耳朵-上壳-左上角");
    }

    h_slope = 1.4;
    translate([0, 0, h-r*2]) {
        minkowski() {
            hull() {
                linear_extrude(0.01) import("2d.dxf", layer="耳朵-上壳-左上角-斜1");
                translate([0, 2.7,  0])
                    linear_extrude(0.01) import("2d.dxf", layer="耳朵-上壳-左上角-斜1");
                translate([0, 0, h_slope])
                    linear_extrude(0.01) import("2d.dxf", layer="耳朵-上壳-左上角-斜1");
            }
        chamferball(r);
        }

        minkowski() {
            hull() {
                linear_extrude(0.01) import("2d.dxf", layer="耳朵-上壳-左上角-斜2");
                translate([0, 2.7,  0])
                    linear_extrude(0.01) import("2d.dxf", layer="耳朵-上壳-左上角-斜2");
                translate([0, 0, h_slope])
                    linear_extrude(0.01) import("2d.dxf", layer="耳朵-上壳-左上角-斜2");
            }
        chamferball(r);
        }
    }
    }
}

//----------------------------------

module jamspace_and_gap() { // 加强 和 堵缝 的 可能空间
    color("#55aaff", 0.5)
    difference() {
        difference() {
            inspace();

            translate([0, 0, pcbh + 0.5]) // 这个pcbh后面加的值限制堵缝可能最低处高度
            rotate([180, 0, 0]) translate([-200, -200, 0 ]) cube(400);
        }
        translate([0, 0, -10]) linear_extrude(30)
        offset( - ( gap_jam+tk_jam ) ) inspace_square();
    }
}
module jamspace() {
    module jamgapspace() {
        difference() {
            jamspace_and_gap();

            translate([0, 0, -10]) linear_extrude(30)
            offset( - gap_jam ) inspace_square();
        }
    }
    difference(){
        jamspace_and_gap();
        jamgapspace();
    }
}

gap_btnhead_pcb = 0.4 ; // 按钮头块 与 PCB上表面 之间的间隙 ， 也是与 上壳体不加边最高处 的 距离
r_btnhead = 0.35;
module btn_heads() {
    translate([0, 0, pcbh + gap_btnhead_pcb])
    linear_extrude_chamfer(h_btmshell_maxupspace - gap_btnhead_pcb*2 , r_btnhead)
    import("2d.dxf", layer="按钮-垂直全");

    translate([0, 0, pcbh])
    linear_extrude_chamfer(h_btmshell_maxupspace , r_btnhead)
    import("2d.dxf", layer="按钮-垂直下加");


    intersection() {
        translate([0, 0, pcbh + gap_btnhead_pcb])
        linear_extrude(h_btmshell_maxupspace - gap_btnhead_pcb*2 )
        import("2d.dxf", layer="按钮-垂直全");

        jamspace_and_gap();
    }

    translate([0, 0, pcbh + 2.2]) // 这里所加的数字2.2是根据2D那边画的高度决定的（按钮上方开始有档缝的高度）
    linear_extrude( (pcbh + h_btmshell_maxupspace - gap_btnhead_pcb) - (pcbh+2.2) )
    import("2d.dxf", layer="按钮-垂直全-上部分填角");

    translate([0, 0, pcbh + gap_btnhead_pcb])
    linear_extrude(h_btmshell_maxupspace - gap_btnhead_pcb*2 )
    {
        import("2d.dxf", layer="按钮-垂直全薄");
    }


    translate([0, 0, pcbh + h_btncenter - h_btnhead_morehigh/2 ])
    linear_extrude_chamfer(h_btnhead_morehigh , r_btnhead)
    import("2d.dxf", layer="按钮-垂直再加高");

    translate([0, 0, pcbh + h_btncenter ])
    linear_extrude_chamfer(h_btnhead_morehigh/2 , r_btnhead)
    import("2d.dxf", layer="按钮-突出手感");





    // 跨补  有倒角
    translate([0, 0, pcbh + h_btmshell_maxupspace - gap_btnhead_pcb - 0.81 ])
    linear_extrude(0.81)
    minkowski() {
        offset( - r_btnhead )
        import("2d.dxf", layer="按钮-上空跨补");

        circle( r_btnhead);
    }

    // 跨补  无倒角 用于内部
    intersection() {
        translate([0, 0, pcbh + h_btmshell_maxupspace - gap_btnhead_pcb - 0.81 ])
        linear_extrude(0.81)
        import("2d.dxf", layer="按钮-上空跨补");

        jamspace_and_gap();
    }

}
module topshell_thicks() {
    intersection() {
        translate([0, y_shell_in_front + gap_jam + tk_jam, 0])
        rotate([90, 0, 0])
        linear_extrude(gap_jam + tk_jam)
        translate([0, 10, 0])
        import("2d.dxf", layer="前-上壳内部加厚加强");

        jamspace_and_gap();
    }
    difference() {
    intersection() {
        translate([0, y_shell_in_front + gap_jam + tk_jam, 0])
        rotate([90, 0, 0])
        linear_extrude(tk_jam)
        translate([0, 10, 0])
        import("2d.dxf", layer="前-挡缝");

        jamspace();

    }
        translate([0, 0, -30])
        linear_extrude(99)
        import("2d.dxf", layer="顶-削薄温度旁边堵缝");
    }
    intersection() {
        translate([0, y_shell_in_rear, 0])
        rotate([90, 0, 0])
        linear_extrude(gap_jam + tk_jam)
        translate([0, 30, 0])
        import("2d.dxf", layer="后-上壳内部加厚加强");

        jamspace_and_gap();
    }
    intersection() {
        translate([0, y_shell_in_rear - gap_jam, 0])
        rotate([90, 0, 0])
        linear_extrude(tk_jam)
        translate([0, 30, 0])
        import("2d.dxf", layer="后-挡缝");

        jamspace();
    }

    intersection() {
        translate([x_shell_in_right, 0,  0])
        rotate([0, -90, 0])
        linear_extrude(gap_jam + tk_jam)
        translate([10, 0, 0])
        import("2d.dxf", layer="右-上壳内部加厚加强");

        jamspace_and_gap();
    }
    intersection() {
        translate([x_shell_in_right - gap_jam, 0, 0])
        rotate([0, -90, 0])
        linear_extrude(tk_jam)
        translate([10, 0, 0])
        import("2d.dxf", layer="右-挡缝");

        jamspace();
    }

    intersection() {
        translate([x_shell_in_left + gap_jam + tk_jam, 0,  0])
        rotate([0, -90, 0])
        linear_extrude(gap_jam + tk_jam)
        translate([30, 0, 0])
        import("2d.dxf", layer="左-上壳内部加厚加强");

        jamspace_and_gap();
    }
    intersection() {
        translate([x_shell_in_left + gap_jam + tk_jam, 0,  0])
        rotate([0, -90, 0])
        linear_extrude(tk_jam)
        translate([30, 0, 0])
        import("2d.dxf", layer="左-挡缝");

        jamspace();
    }
}
module topshell_btns_and_thicks() {
    topshell_thicks();
    btn_heads();


// 这些给按钮缝加的支撑先不要，让jlc自己支撑
//     intersection() {
//         translate([0, 0, pcbh + (h_space_up-h_btncenter)/2 ]) //这里的z坐标是个大概
//         linear_extrude(30)
//         import("2d.dxf", layer="按钮支撑-堵缝");
//
//         jamspace();
//     }
//
//     intersection() {
//         translate([0, 0, pcbh + h_btmshell_maxupspace - 0.4 - 0.5 ])
//         linear_extrude(0.4 + 0.5) // 按钮弹性条与旁边（其实是上下）的间隙画了0.4这,里就多取0.5
//         import("2d.dxf", layer="按钮支撑-外壳部位");
//
//         difference() {
//             outspace();
//             inspace();
//         }
//     }

}

h_switchtext_raise = 0.5; // 在旁边用凸起的方式加字
module switch_text() {
    translate([ x_shell_out_left , 0, 0])
    rotate([0, -90, 0])
    linear_extrude(h_switchtext_raise)
    translate([30, 0, 0])
    import("2d.dxf", layer="左-字");
}

h_toptext = 0.8;
module top_thicker() {
    difference() {
        intersection() {
            translate([0, 0, z_shell_in_top - tk_top_more ] )
            linear_extrude(tk_top_more+0.01)
            square([100, 100]);

            outspace();
        }

        linear_extrude(100)
        import("2d.dxf", layer="顶-加厚挖");

        linear_extrude(100)
        import("2d.dxf", layer="顶-字版本号");

        // 螺丝头空间挖空(顶）
        translate([0, 0, z_screwhead_space_btm + tk_screwhead_h + 0.01])
        screwspace_dig();

        translate([0, 0, z_shell_in_top - tk_top_more - 0.01])
        {
            hull() {
                translate([0, 0, tk_top_more])
                linear_extrude(0.01) import("2d.dxf", layer="顶-LED加厚斜挖上");

                linear_extrude(0.01) import("2d.dxf", layer="顶-LED加厚斜挖下");
            }
        }
    }
}
module text_top() {
    translate([0, 0, z_shell_out_top - h_toptext])
    linear_extrude(h_toptext +0.1)
    import("2d.dxf", layer="顶-开关竖字");

}


//=========== 这里决定是产生上壳还是下壳 =======================
//=============== 下壳 ===================

btmshell();
color("orange", 0.6) translate([0, 0, z_shell_out_btm]) ears_btm(); // 下壳耳朵（实验时不生成可以加快速度）

//==================================

//=========== 上壳 =======================

// 这两行移动的和旋转的在实验时有时可以用，要不要都不影响生产
// translate([0, 100, 5]) rotate([180, 0, 0]) // 旋转
// // translate([0, 0, 0.05]) // 高一点点与下壳分离
// {
//     topshell();
//     ears_top(); // 上壳耳朵 （实验时不生成可以加快速度）
//     topshell_btns_and_thicks(); // 按钮相关 （实验时不生成可以加快速度）
// }
//==================================




