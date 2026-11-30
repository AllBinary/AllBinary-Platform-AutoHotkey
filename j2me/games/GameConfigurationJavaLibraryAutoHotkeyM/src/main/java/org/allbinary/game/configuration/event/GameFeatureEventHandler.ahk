; Generated Code Do Not Modify
; package org.allbinary.game.configuration.event

class GameFeatureEventHandler extends BasicEventHandler {
    static f_gameKeyEventHandler := JNull

    static __New() {
        if (this.Prototype.__Class != "GameFeatureEventHandler")
            return
        GameFeatureEventHandler.f_gameKeyEventHandler := GameFeatureEventHandler().jinit_GameFeatureEventHandler_0()
    }

    initFields_GameFeatureEventHandler() {
    }
    jinit_GameFeatureEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_GameFeatureEventHandler()
        return this
    }
    static getInstance_0() {
        return GameFeatureEventHandler.f_gameKeyEventHandler
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_gameFeatureListenerInterface := (l_eventListenerInterface)
        l_gameFeatureListenerInterface.onGameFeatureChange_1(l_eventObject)
    }
}


