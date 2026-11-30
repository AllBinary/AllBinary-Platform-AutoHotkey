; Generated Code Do Not Modify
; package org.allbinary.game.input

class ScrollMapRightGameInputProcessor extends ScrollMapGameInputProcessor {

    initFields_ScrollMapRightGameInputProcessor() {
    }
    jinit_ScrollMapRightGameInputProcessor_1(l_scrollMapPlayerGameInput) {
        this.jinit_ScrollMapGameInputProcessor_1(l_scrollMapPlayerGameInput)
        this.initFields_ScrollMapRightGameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_scrollMapPlayerGameInput.right_0()
    }
}


