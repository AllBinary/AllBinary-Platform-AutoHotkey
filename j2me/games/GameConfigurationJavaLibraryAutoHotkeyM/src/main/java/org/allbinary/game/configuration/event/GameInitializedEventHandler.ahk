; Generated Code Do Not Modify
; package org.allbinary.game.configuration.event

class GameInitializedEventHandler extends BasicEventHandler {
    static f_gameKeyEventHandler := JNull

    static __New() {
        if (this.Prototype.__Class != "GameInitializedEventHandler")
            return
        GameInitializedEventHandler.f_gameKeyEventHandler := GameInitializedEventHandler().jinit_GameInitializedEventHandler_0()
    }

    initFields_GameInitializedEventHandler() {
    }
    jinit_GameInitializedEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_GameInitializedEventHandler()
        return this
    }
    static getInstance_0() {
        return GameInitializedEventHandler.f_gameKeyEventHandler
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_gameInitializedListenerInterface := (l_eventListenerInterface)
        l_gameInitializedListenerInterface.onGameInitialized_1(l_eventObject)
    }
}


