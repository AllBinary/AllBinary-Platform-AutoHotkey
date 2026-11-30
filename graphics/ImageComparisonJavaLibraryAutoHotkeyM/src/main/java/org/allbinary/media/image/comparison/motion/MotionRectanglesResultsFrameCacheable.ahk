; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.motion

class MotionRectanglesResultsFrameCacheable extends JObject {
    static jinterfaces := " CacheableInterface "
    f_motionRectangles := JNull
    f_frame := JNull

    initFields_MotionRectanglesResultsFrameCacheable() {
    }
    jinit_MotionRectanglesResultsFrameCacheable_2(l_motionRectangles, l_frame) {
        this.jinit_JObject_0()
        this.initFields_MotionRectanglesResultsFrameCacheable()
        this.f_frame := l_frame
        this.setMotionRectangles_1(l_motionRectangles)
        return this
    }
    getKey_0() {
        return this.f_frame
    }
    getMotionRectangles_0() {
        return this.f_motionRectangles
    }
    setMotionRectangles_1(l_motionRectangles) {
        this.f_motionRectangles := l_motionRectangles
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(JR.getClass(this).getName_0())
        l_stringBuffer.append_1(" Frame: ")
        l_stringBuffer.append_1(this.getKey_0().toString_0())
        return l_stringBuffer.toString_0()
    }
}


