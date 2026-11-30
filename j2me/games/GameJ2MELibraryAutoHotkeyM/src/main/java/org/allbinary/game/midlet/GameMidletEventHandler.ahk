; Generated Code Do Not Modify
; package org.allbinary.game.midlet

class GameMidletEventHandler extends BasicEventHandler {
    static f_gameKeyEventHandler := JNull

    static __New() {
        if (this.Prototype.__Class != "GameMidletEventHandler")
            return
        GameMidletEventHandler.f_gameKeyEventHandler := GameMidletEventHandler().jinit_GameMidletEventHandler_0()
    }

    initFields_GameMidletEventHandler() {
    }
    jinit_GameMidletEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_GameMidletEventHandler()
        return this
    }
    static getInstance_0() {
        return GameMidletEventHandler.f_gameKeyEventHandler
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_gameMidletEventListener := l_eventListenerInterface
        l_gameMidletEventListener.onGameEnd_1(l_eventObject)
    }
}


