; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.motion

class AllMotionRectangles extends MotionRectangles {
    static f_NAME := "allMotionRectangles_"

    initFields_AllMotionRectangles() {
    }
    jinit_AllMotionRectangles_1(l_imageComparisonResult) {
        this.jinit_MotionRectangles_2(AllMotionRectangles.f_NAME, l_imageComparisonResult)
        this.initFields_AllMotionRectangles()
        this.createMotionRectangles_1(l_imageComparisonResult)
        return this
    }
    createMotionRectangles_1(l_imageComparisonInfo) {
        l_vector := l_imageComparisonInfo.getNonMatchingPixelVector_0()
        l_size := l_vector.size_0()
        l_index := 0
        jforN67933 := true
        while ((jforN67933 ? (jforN67933 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_pixelDelta := l_vector.get_1(l_index)
            this.addPixelDeltaToAMotionRectangle_1(l_pixelDelta)
        }
    }
    addPixelDeltaToExistingMotionRectangle_1(l_pixelDelta) {
        l_vector := this.getVector_0()
        l_size := l_vector.size_0()
        l_index := 0
        jforN68251 := true
        while ((jforN68251 ? (jforN68251 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_motionRectangle := l_vector.get_1(l_index)
            if (this.shouldPixelDeltaPartOfMotionRectangle_2(l_motionRectangle, l_pixelDelta)) {
                l_newWidth := JR.i32(l_pixelDelta.getPoint_0().getX_0() - l_motionRectangle.getRectangle_0().f_x)
                l_newHeight := JR.i32(l_pixelDelta.getPoint_0().getY_0() - l_motionRectangle.getRectangle_0().f_y)
                if ((l_newWidth < l_motionRectangle.getRectangle_0().f_width)) {
                    l_newWidth := l_motionRectangle.getRectangle_0().f_width
                }
                if ((l_newHeight < l_motionRectangle.getRectangle_0().f_height)) {
                    l_newHeight := l_motionRectangle.getRectangle_0().f_height
                }
                l_motionRectangle.getRectangle_0().setSize_2(l_newWidth, l_newHeight)
                return true
            }
        }
        return false
    }
    addPixelDeltaToAMotionRectangle_1(l_pixelDelta) {
        if ((!this.addPixelDeltaToExistingMotionRectangle_1(l_pixelDelta))) {
            l_newRectangle := Rectangle().jinit_Rectangle_4(l_pixelDelta.getPoint_0().getX_0(), l_pixelDelta.getPoint_0().getY_0(), 1, 1)
            l_motionRectangle := MotionRectangle().jinit_MotionRectangle_1(l_newRectangle)
            l_motionRectangle.getPixelDeltaVector_0().add_1(l_pixelDelta)
            this.getVector_0().add_1(l_motionRectangle)
        }
    }
    shouldPixelDeltaPartOfMotionRectangle_2(l_motionRectangle, l_pixelDelta) {
        l_isPixelLeftOfTheRectangle := false
        if ((l_motionRectangle.getRectangle_0().f_y > l_pixelDelta.getPoint_0().getY_0())) {
            throw JR.throwable(Exception().jinit_Exception_1("PixelAboveTheRectangle"))
        }
        if ((l_motionRectangle.getRectangle_0().f_x > l_pixelDelta.getPoint_0().getX_0())) {
            l_isPixelLeftOfTheRectangle := true
        }
        if ((!l_isPixelLeftOfTheRectangle)) {
            return this.isPixelDeltaLikelyPartOfMotionRectangle_2(l_motionRectangle, l_pixelDelta)
        }
        return false
    }
    isPixelDeltaLikelyPartOfMotionRectangle_2(l_motionRectangle, l_pixelDelta) {
        l_maxX := JR.i32(l_motionRectangle.getRectangle_0().f_x + l_motionRectangle.getRectangle_0().f_width)
        l_maxY := JR.i32(l_motionRectangle.getRectangle_0().f_y + l_motionRectangle.getRectangle_0().f_height)
        l_horizontalDistance := JR.i32(l_pixelDelta.getPoint_0().getX_0() - l_maxX)
        l_verticalDistance := JR.i32(l_pixelDelta.getPoint_0().getY_0() - l_maxY)
        if (((l_horizontalDistance < this.f_MAX_PIXEL_DISTANCE_THRESHOLD) && (l_verticalDistance < this.f_MAX_PIXEL_DISTANCE_THRESHOLD))) {
            return true
        }
        return false
    }
}


