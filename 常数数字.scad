

//-----------------------------
tk_left  = 1.21 ;
tk_right = 1.21 ;
tk_front = 1.21 ;
tk_rear  = 1.21 ;

tk_btm   = 1.21;
tk_top   = 1.21;
tk_top_more = 1; // 更厚的地方加厚多少
tk_speaker = 0.81;

tk_min1 = min(tk_left, tk_right, tk_front, tk_rear);
//---------------

pcb_x1 = 9.779;  // PCB左
pcb_x2 = 52.151; // PCB右
pcb_y1 = 9.662;  // PCB前（EDA里的下）
pcb_y2 = 37.475; // PCB后（EDA里的上）
//---------------
gap_x1 = 0.2; // 左
gap_x2 = 0.2; // 右
gap_y1 = 0.2; // 前（EDA下）
gap_y2 = 0.2; // 后（EDA上）


//---------------
h_space_down = 1.5;  // 底 PCB底 到 壳底内面 的距离

// z=0处为PCB底
pcbh = 1.0;

x_shell_in_left  = pcb_x1 - gap_x1;
x_shell_in_right = pcb_x2 + gap_x2;
y_shell_in_front = pcb_y1 - gap_y1;
y_shell_in_rear  = pcb_y2 + gap_y2;

z_shell_in_btm   = 0      - h_space_down;
//---------------

x_shell_out_left  = x_shell_in_left  - tk_left;
x_shell_out_right = x_shell_in_right + tk_right;
y_shell_out_front = y_shell_in_front - tk_front;
y_shell_out_rear  = y_shell_in_rear  + tk_rear;

z_shell_out_btm   = z_shell_in_btm   - tk_btm;
//------------------------------
// PCB上面 到 顶壳 之间的距离（内部的PCB方向空间高）
h_space_up = 6.2  ;
inspace_h = h_space_down + pcbh + h_space_up;

z_shell_in_top = pcbh + h_space_up;
z_shell_out_top = z_shell_in_top + tk_top;

outspace_h = tk_btm + inspace_h + tk_top;
echo("外总高", outspace_h);

//------------------------------
gap_pcb_btm_n_btm_more = 0.3 ; //底加厚与PCB底面之间的gap（要考虑pcb底贴的胶的厚度)
//------------------------------
// 要在棱角处挖掉的三角形柱的直角边长
r_out_btm = 0.25; // 外空间体的底和旁边 (8条棱）
r_in_top = 1.8;    // 内空间体的顶 （4条棱）
r_out_top = tk_min1 + r_in_top - 1.2;   // 外空间体的顶 （4条棱）
echo("外空间顶倒角的三角直边长", r_out_top);
echo("内空间顶倒角的低处 离 PCB 的距离（高）",h_space_up - r_in_top );
//------------------------------
// 中间（电池旁边）的支撑孔参数
d_chole_pcb = 2.5 * 2; // 2.5mm是半径
gap_chole = 0.15;
d_chole_pillow = d_chole_pcb - 2*gap_chole;
echo("中间支撑孔的柱子直径", d_chole_pillow);
d_m2_hole = 2;
reserve_d_m2_hole = 0.08; // 挖M2螺丝孔时，往内收多少（两边的和）
tk_pillowring = ( d_chole_pillow - d_m2_hole ) / 2; // 支撑柱挖了M2孔后的单壁厚
echo("支撑柱挖了M2孔后的单壁厚", tk_pillowring);

x_chole = 25.908;
y_chole = 19.812;
// 平头螺丝（Flat Head） //     头部直径：约 4mm //     头部高度：约 1.3mm
// 圆头螺丝（Pan Head） //     头部直径：约 3.8mm //     头部高度：约 1.4mm
// 沉头螺丝（Countersunk Head） //     头部直径：约 4mm //     头部高度：约 1.2mm
screwhead_h = 1.4;
screwhead_d = 3.8;
gap_screwhead_d = 0.25; // 螺丝头旁边所留的空间（两边的和）
gap_screwhead_h = 0.2; // 螺丝头完全扭进去后离壳最上边缘的距离
tk_screwhead_d = 1.2; // 挖了螺丝头空间后外边圈需要填的厚度
tk_screwhead_h = 1.2; // 挖了螺丝头空间后下边圈需要填的厚度

//------------------------------
h_btmshell_maxupspace = 4 ; // 底壳边高出PCB上面的最大高度（也是建模时渲染切割高度）
//------------------------------
z_screwhead_space_btm = z_shell_out_top - gap_screwhead_h - screwhead_h - tk_screwhead_h;
echo("螺丝头空间下边圈填厚最低处 与 PCB上面 距离",
     (z_screwhead_space_btm) - (pcbh)
);
//------------------------------
gap_jam = 0.5; // 堵缝 与 下壳内壁 之间的小间隙
tk_jam = 0.81 ; // 堵缝 厚
echo("堵缝外侧 在 下壳最高高度 处 与上面斜内壁的垂直距离：",
    h_space_up - r_in_top - h_btmshell_maxupspace + gap_jam
);
//------------------------------
h_btncenter = 0.9; // 侧按钮的中心 离 PCB上表面 的高度
h_btnhead_morehigh = 6.2; // 按键帽垂直更高的总高度
//------------------------------
