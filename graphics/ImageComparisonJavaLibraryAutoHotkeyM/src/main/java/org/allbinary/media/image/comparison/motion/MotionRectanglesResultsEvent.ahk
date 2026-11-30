; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.motion

class MotionRectanglesResultsEvent extends AllBinaryEventObject {
    f_frame := JNull
    f_motionRectangles := JNull

    initFields_MotionRectanglesResultsEvent() {
    }
    jinit_MotionRectanglesResultsEvent_3(l_anyType, l_frame, l_motionRectangles) {
        this.jinit_AllBinaryEventObject_1(l_anyType)
        this.initFields_MotionRectanglesResultsEvent()
        this.f_frame := l_frame
        this.setMotionRectangles_1(l_motionRectangles)
        return this
    }
    getMotionRectangles_0() {
        return this.f_motionRectangles
    }
    setMotionRectangles_1(l_motionRectangles) {
        this.f_motionRectangles := l_motionRectangles
    }
    getFrame_0() {
        return this.f_frame
    }
}


