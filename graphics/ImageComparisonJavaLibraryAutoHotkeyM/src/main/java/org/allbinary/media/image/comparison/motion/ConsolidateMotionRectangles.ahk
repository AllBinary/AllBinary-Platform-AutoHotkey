; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.motion

class ConsolidateMotionRectangles extends MotionRectangles {
    f_logUtil := JNull
    static f_NAME := "consolidatedMotionRectangles_"

    initFields_ConsolidateMotionRectangles() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ConsolidateMotionRectangles_1(l_motionRectangles) {
        this.jinit_MotionRectangles_2(ConsolidateMotionRectangles.f_NAME, l_motionRectangles.getImageComparisonResult_0())
        this.initFields_ConsolidateMotionRectangles()
        l_vector := l_motionRectangles.getVector_0()
        l_size := l_vector.size_0()
        l_index := 0
        jforN69123 := true
        while ((jforN69123 ? (jforN69123 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_motionRectangle := l_vector.get_1(l_index)
            l_vector.add_1(l_motionRectangle.clone_0())
        }
        this.consolidateMotionRectangles_0()
        return this
    }
    consolidateMotionRectangles_0() {
        l_vector := this.getVector_0()
        this.f_logUtil.putF_3(("Start - Size Before: " . JR.str(l_vector.size_0())), this, "consolidateMotionRectangleConstraints")
        l_removeVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := l_vector.size_0()
        l_index := 0
        jforN69566 := true
        while ((jforN69566 ? (jforN69566 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_motionRectangle := l_vector.get_1(l_index)
            l_i := JR.i32(l_index + 1)
            jforN69640 := true
            while ((jforN69640 ? (jforN69640 := false, true) : (l_i++, true)) && ((l_i < l_vector.size_0()))) {
                l_motionRectangle2 := l_vector.get_1(l_i)
                l_rectangle := l_motionRectangle.getRectangle_0()
                l_rectangle2 := l_motionRectangle2.getRectangle_0()
                l_x2 := JR.i32(l_rectangle.f_x + l_rectangle.f_width)
                l_y2 := JR.i32(l_rectangle.f_y + l_rectangle.f_height)
                l_rightX := JR.i32(l_rectangle2.f_x + l_rectangle2.f_width)
                l_bottomY := JR.i32(l_rectangle2.f_y + l_rectangle2.f_height)
                if (((((l_rectangle.f_x <= l_rectangle2.f_x) && (l_rectangle.f_y <= l_rectangle2.f_y)) && (l_x2 >= l_rightX)) && (l_y2 >= l_bottomY))) {
                    l_removeVector.add_1(l_motionRectangle2)
                }
            }
        }
        this.remove_1(l_removeVector)
    }
    remove_1(l_removeVector) {
        l_vector := this.getVector_0()
        l_size := l_removeVector.size_0()
        l_index := 0
        jforN70521 := true
        while ((jforN70521 ? (jforN70521 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_vector.remove_1(l_removeVector.get_1(l_index))
        }
    }
}


