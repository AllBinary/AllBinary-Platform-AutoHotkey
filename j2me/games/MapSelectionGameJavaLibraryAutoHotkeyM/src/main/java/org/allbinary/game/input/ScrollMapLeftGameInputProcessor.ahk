; Generated Code Do Not Modify
; package org.allbinary.game.input

class ScrollMapLeftGameInputProcessor extends ScrollMapGameInputProcessor {

    initFields_ScrollMapLeftGameInputProcessor() {
    }
    jinit_ScrollMapLeftGameInputProcessor_1(l_scrollMapPlayerGameInput) {
        this.jinit_ScrollMapGameInputProcessor_1(l_scrollMapPlayerGameInput)
        this.initFields_ScrollMapLeftGameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_scrollMapPlayerGameInput.left_0()
    }
}


