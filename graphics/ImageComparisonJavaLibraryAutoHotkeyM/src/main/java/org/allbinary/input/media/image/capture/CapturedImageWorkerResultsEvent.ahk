; Generated Code Do Not Modify
; package org.allbinary.input.media.image.capture

class CapturedImageWorkerResultsEvent extends AllBinaryEventObject {
    f_frame := JNull
    f_bufferedImage := JNull

    initFields_CapturedImageWorkerResultsEvent() {
    }
    jinit_CapturedImageWorkerResultsEvent_3(l_anyType, l_frame, l_bufferedImage) {
        this.jinit_AllBinaryEventObject_1(l_anyType)
        this.initFields_CapturedImageWorkerResultsEvent()
        this.f_frame := l_frame
        this.setBufferedImage_1(l_bufferedImage)
        return this
    }
    getBufferedImage_0() {
        return this.f_bufferedImage
    }
    setBufferedImage_1(l_bufferedImage) {
        this.f_bufferedImage := l_bufferedImage
    }
    getFrame_0() {
        return this.f_frame
    }
}


