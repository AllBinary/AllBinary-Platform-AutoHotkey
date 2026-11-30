; Generated Code Do Not Modify
; package org.allbinary.game.input

class ScrollMapUpGameInputProcessor extends ScrollMapGameInputProcessor {

    initFields_ScrollMapUpGameInputProcessor() {
    }
    jinit_ScrollMapUpGameInputProcessor_1(l_scrollMapPlayerGameInput) {
        this.jinit_ScrollMapGameInputProcessor_1(l_scrollMapPlayerGameInput)
        this.initFields_ScrollMapUpGameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_scrollMapPlayerGameInput.up_0()
    }
}


