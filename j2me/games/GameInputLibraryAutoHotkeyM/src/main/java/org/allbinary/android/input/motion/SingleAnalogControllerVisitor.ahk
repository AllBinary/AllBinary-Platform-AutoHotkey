; Generated Code Do Not Modify
; package org.allbinary.android.input.motion

class SingleAnalogControllerVisitor extends AnalogControllerVisitor {
    f_playerInputId := 0

    initFields_SingleAnalogControllerVisitor() {
    }
    jinit_SingleAnalogControllerVisitor_1(l_playerInputId) {
        this.jinit_AnalogControllerVisitor_0()
        this.initFields_SingleAnalogControllerVisitor()
        this.f_playerInputId := l_playerInputId
        return this
    }
    process_2(l_allbinaryLayerManager, l_analogLocationInputProcessor) {
        l_analogLocationInput := AnalogLocationInputFactory.getInstance_0().getInstanceForPlayer_1(this.f_playerInputId)
        l_analogLocationInputProcessor.process_2(l_allbinaryLayerManager, l_analogLocationInput)
    }
}


