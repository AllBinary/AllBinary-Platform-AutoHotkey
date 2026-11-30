; Generated Code Do Not Modify
; package org.allbinary.game.input.event

class GameKeyEventHandler extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_pressGameKeyEventHandler := JNull
    f_upGameKeyEventHandler := JNull
    f_downGameKeyEventHandler := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameKeyEventHandler")
            return
        GameKeyEventHandler.f_instance := GameKeyEventHandler().jinit_GameKeyEventHandler_0()
    }

    initFields_GameKeyEventHandler() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_pressGameKeyEventHandler := PressGameKeyEventHandler.getInstance_0()
        this.f_upGameKeyEventHandler := UpGameKeyEventHandler.getInstance_0()
        this.f_downGameKeyEventHandler := DownGameKeyEventHandler.getInstance_0()
    }

    jinit_GameKeyEventHandler_0() {
        this.jinit_JObject_0()
        this.initFields_GameKeyEventHandler()
        return this
    }
    static getInstance_0() {
        return GameKeyEventHandler.f_instance
    }
    removeAllListeners_0() {
        this.f_pressGameKeyEventHandler.removeAllListeners_0()
        this.f_upGameKeyEventHandler.removeAllListeners_0()
        this.f_downGameKeyEventHandler.removeAllListeners_0()
    }
    addListenerForPlayer_2(l_eventListenerInterface, l_playerInputId) {
        this.f_logUtil.putF_3(l_eventListenerInterface.toString_0(), this, this.f_commonStrings.f_ADD_LISTENER)
        this.f_pressGameKeyEventHandler.addListenerSingleThreaded_1(l_eventListenerInterface)
        this.f_upGameKeyEventHandler.getInstanceForPlayer_1(l_playerInputId).addListenerSingleThreaded_1(l_eventListenerInterface)
        this.f_downGameKeyEventHandler.getInstanceForPlayer_1(l_playerInputId).addListenerSingleThreaded_1(l_eventListenerInterface)
    }
    addListener_1(l_eventListenerInterface) {
        this.f_logUtil.putF_3(l_eventListenerInterface.toString_0(), this, this.f_commonStrings.f_ADD_LISTENER)
        this.f_pressGameKeyEventHandler.addListenerSingleThreaded_1(l_eventListenerInterface)
        this.f_upGameKeyEventHandler.addListenerSingleThreaded_1(l_eventListenerInterface)
        this.f_downGameKeyEventHandler.addListenerSingleThreaded_1(l_eventListenerInterface)
    }
    removeListener_1(l_eventListenerInterface) {
        this.f_logUtil.putF_3(l_eventListenerInterface.toString_0(), this, this.f_commonStrings.f_REMOVE_LISTENER)
        this.f_pressGameKeyEventHandler.removeListenerSingleThreaded_1(l_eventListenerInterface)
        this.f_upGameKeyEventHandler.removeListenerSingleThreaded_1(l_eventListenerInterface)
        this.f_downGameKeyEventHandler.removeListenerSingleThreaded_1(l_eventListenerInterface)
    }
}


