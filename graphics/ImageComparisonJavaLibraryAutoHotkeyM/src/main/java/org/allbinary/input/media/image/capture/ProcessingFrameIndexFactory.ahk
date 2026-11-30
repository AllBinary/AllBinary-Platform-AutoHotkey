; Generated Code Do Not Modify
; package org.allbinary.input.media.image.capture

class ProcessingFrameIndexFactory extends JObject {
    static f_currentFrame := 0

    initFields_ProcessingFrameIndexFactory() {
    }
    jinit_ProcessingFrameIndexFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ProcessingFrameIndexFactory()
        return this
    }
    static next_0() {
        return (ProcessingFrameIndexFactory.f_currentFrame++)
    }
}


