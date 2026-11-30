; Generated Code Do Not Modify
; package org.allbinary.game.midlet

class DemoGameMidletEventHandler extends BasicEventHandler {
    static f_gameKeyEventHandler := JNull

    static __New() {
        if (this.Prototype.__Class != "DemoGameMidletEventHandler")
            return
        DemoGameMidletEventHandler.f_gameKeyEventHandler := DemoGameMidletEventHandler().jinit_DemoGameMidletEventHandler_0()
    }

    initFields_DemoGameMidletEventHandler() {
    }
    jinit_DemoGameMidletEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_DemoGameMidletEventHandler()
        return this
    }
    static getInstance_0() {
        return DemoGameMidletEventHandler.f_gameKeyEventHandler
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_demoGameMidletEventListener := l_eventListenerInterface
        l_demoGameMidletEventListener.onDemoGameMidletEvent_1(l_eventObject)
    }
}


