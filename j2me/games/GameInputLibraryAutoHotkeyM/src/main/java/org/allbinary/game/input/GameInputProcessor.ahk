; Generated Code Do Not Modify
; package org.allbinary.game.input

class GameInputProcessor extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameInputProcessor")
            return
        GameInputProcessor.f_instance := GameInputProcessor().jinit_GameInputProcessor_0()
    }

    initFields_GameInputProcessor() {
    }
    static getInstance_0() {
        return GameInputProcessor.f_instance
    }
    jinit_GameInputProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_GameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
    }
    processReleasedEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
    }
    processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_analogValue) {
    }
    process_2(l_allbinaryLayerManager, l_keyAsInteger) {
    }
    processReleased_2(l_allbinaryLayerManager, l_keyAsInteger) {
    }
}


