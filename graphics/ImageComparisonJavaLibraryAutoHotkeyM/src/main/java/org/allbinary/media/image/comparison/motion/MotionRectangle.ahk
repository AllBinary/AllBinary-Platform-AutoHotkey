; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.motion

class MotionRectangle extends JObject {
    static jinterfaces := " Cloneable "
    f_rectangle := JNull
    f_pixelDeltaVector := JNull

    initFields_MotionRectangle() {
    }
    jinit_MotionRectangle_1(l_rectangle) {
        this.jinit_JObject_0()
        this.initFields_MotionRectangle()
        this.setRectangle_1(l_rectangle)
        this.setPixelDeltaVector_1(BasicArrayListD().jinit_BasicArrayListD_0())
        return this
    }
    getRectangle_0() {
        return this.f_rectangle
    }
    setRectangle_1(l_rectangle) {
        this.f_rectangle := l_rectangle
    }
    getPixelDeltaVector_0() {
        return this.f_pixelDeltaVector
    }
    setPixelDeltaVector_1(l_pixelDeltaVector) {
        this.f_pixelDeltaVector := l_pixelDeltaVector
    }
    clone_0() {
        l_motionRectangle := MotionRectangle().jinit_MotionRectangle_1(this.getRectangle_0().clone_0())
        l_motionRectangle.setPixelDeltaVector_1(this.getPixelDeltaVector_0().clone_0())
        return l_motionRectangle
    }
}


