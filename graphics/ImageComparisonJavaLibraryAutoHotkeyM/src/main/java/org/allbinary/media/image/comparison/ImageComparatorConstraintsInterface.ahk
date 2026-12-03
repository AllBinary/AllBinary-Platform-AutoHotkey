; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison

class ImageComparatorConstraintsInterface extends JObject {

    jinit_ImageComparatorConstraintsInterface_0() {
        return this
    }
    getMaxNonMatchingPixelDeltas_0() {
        throw JR.abstractMethod("getMaxNonMatchingPixelDeltas")
    }
    isCollisionWithAvoidRectangles_1_Rectangle(l_rectangle) {
        throw JR.abstractMethod("isCollisionWithAvoidRectangles")
    }
    isCollisionWithAvoidRectangles_1_GPoint(l_point) {
        throw JR.abstractMethod("isCollisionWithAvoidRectangles")
    }
    isColorAllowed_3(l_frame, l_point, l_color) {
        throw JR.abstractMethod("isColorAllowed")
    }
    isImageValid_1(l_bufferedImage) {
        throw JR.abstractMethod("isImageValid")
    }
    isFrameAllowed_1(l_frame) {
        throw JR.abstractMethod("isFrameAllowed")
    }
    isCollisionWithAvoidRectangles_1(a1) {
        if (JR.isA(a1, "Rectangle"))
            return this.isCollisionWithAvoidRectangles_1_Rectangle(a1)
        if (JR.isA(a1, "GPoint"))
            return this.isCollisionWithAvoidRectangles_1_GPoint(a1)
        return this.isCollisionWithAvoidRectangles_1_Rectangle(a1)
    }
}


