; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.motion

class MotionRectangleConstraintsInterface extends JObject {

    jinit_MotionRectangleConstraintsInterface_0() {
        return this
    }
    getMaxMotionRectangles_0() {
        throw JR.abstractMethod("getMaxMotionRectangles")
    }
    getMinDimension_0() {
        throw JR.abstractMethod("getMinDimension")
    }
    getMinArea_0() {
        throw JR.abstractMethod("getMinArea")
    }
    getMaxDimension_0() {
        throw JR.abstractMethod("getMaxDimension")
    }
    isTooSmall_1(l_rectangle) {
        throw JR.abstractMethod("isTooSmall")
    }
    isAreaTooSmall_1(l_rectangle) {
        throw JR.abstractMethod("isAreaTooSmall")
    }
    isTooBig_1(l_rectangle) {
        throw JR.abstractMethod("isTooBig")
    }
    isValid_3(l_frame, l_bufferedImage, l_rectangle) {
        throw JR.abstractMethod("isValid")
    }
}


