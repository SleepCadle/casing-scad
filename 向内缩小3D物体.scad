module allspace() { cube(500, center=true); }

module shrink(r) // 注意F5是看不见减小的，F6才可以, 要加render
{
    render()
    difference(){
        children();
        intersection() {
            children();
            minkowski() {
                difference() {
                    allspace();
                    children();
                }
                sphere(r);
            }
        }
    }
}
