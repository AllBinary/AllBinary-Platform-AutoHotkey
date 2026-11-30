; Generated Code Do Not Modify
; package org.allbinary.game.input

class RTSPlayerFireGameInputProcessor extends RTSPlayerGameInputProcessor {

    initFields_RTSPlayerFireGameInputProcessor() {
    }
    jinit_RTSPlayerFireGameInputProcessor_1(l_rtsPlayerGameInput) {
        this.jinit_RTSPlayerGameInputProcessor_1(l_rtsPlayerGameInput)
        this.initFields_RTSPlayerFireGameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_rtsPlayerGameInput.addForRemoval_1(l_gameKeyEvent)
    }
}


