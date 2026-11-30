; Generated Code Do Not Modify
; package org.allbinary.game.input

class ScrollMapDownGameInputProcessor extends ScrollMapGameInputProcessor {

    initFields_ScrollMapDownGameInputProcessor() {
    }
    jinit_ScrollMapDownGameInputProcessor_1(l_scrollMapPlayerGameInput) {
        this.jinit_ScrollMapGameInputProcessor_1(l_scrollMapPlayerGameInput)
        this.initFields_ScrollMapDownGameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_scrollMapPlayerGameInput.down_0()
    }
}


