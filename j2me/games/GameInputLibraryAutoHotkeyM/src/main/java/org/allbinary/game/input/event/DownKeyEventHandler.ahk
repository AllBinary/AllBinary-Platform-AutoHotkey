; Generated Code Do Not Modify
; package org.allbinary.game.input.event

class DownKeyEventHandler extends DownKeyEventHandlerBase {
    f_playerInputIdFactory := JNull
    static f_instance := JNull
    static f_instanceArray := JNull

    static __New() {
        if (this.Prototype.__Class != "DownKeyEventHandler")
            return
        DownKeyEventHandler.f_instance := DownKeyEventHandler().jinit_DownKeyEventHandler_0()
        DownKeyEventHandler.f_instanceArray := [DownKeyEventHandlerBase().jinit_DownKeyEventHandlerBase_0(), DownKeyEventHandlerBase().jinit_DownKeyEventHandlerBase_0(), DownKeyEventHandlerBase().jinit_DownKeyEventHandlerBase_0(), DownKeyEventHandlerBase().jinit_DownKeyEventHandlerBase_0(), DownKeyEventHandlerBase().jinit_DownKeyEventHandlerBase_0(), DownKeyEventHandlerBase().jinit_DownKeyEventHandlerBase_0()]
    }

    initFields_DownKeyEventHandler() {
        this.f_playerInputIdFactory := LocalPlayerInputIdFactory.getInstance_0()
    }
    static getInstance_0() {
        return DownKeyEventHandler.f_instance
    }
    getInstanceForDevice_1(l_deviceId) {
        l_playerInputId := this.f_playerInputIdFactory.getPlayerForDevice_1(l_deviceId)
        return DownKeyEventHandler.f_instanceArray[l_playerInputId + 1]
    }
    getInstanceForPlayer_1(l_playerInputId) {
        return DownKeyEventHandler.f_instanceArray[l_playerInputId + 1]
    }
    jinit_DownKeyEventHandler_0() {
        this.jinit_DownKeyEventHandlerBase_0()
        this.initFields_DownKeyEventHandler()
        return this
    }
    removeAllListeners_0() {
        super.removeAllListeners_0()
        l_index := JR.i32(DownKeyEventHandler.f_instanceArray.Length - 1)
        jforN67459 := true
        while ((jforN67459 ? (jforN67459 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            DownKeyEventHandler.f_instanceArray[l_index + 1].removeAllListeners_0()
        }
    }
    removeListenerSingleThreaded_1(l_eventListenerInterface) {
        super.removeListenerSingleThreaded_1(l_eventListenerInterface)
        l_index := JR.i32(DownKeyEventHandler.f_instanceArray.Length - 1)
        jforN67661 := true
        while ((jforN67661 ? (jforN67661 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            DownKeyEventHandler.f_instanceArray[l_index + 1].removeListenerSingleThreaded_1(l_eventListenerInterface)
        }
    }
    removeListener_1(l_eventListenerInterface) {
        super.removeListener_1(l_eventListenerInterface)
        l_index := JR.i32(DownKeyEventHandler.f_instanceArray.Length - 1)
        jforN67894 := true
        while ((jforN67894 ? (jforN67894 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            DownKeyEventHandler.f_instanceArray[l_index + 1].removeListener_1(l_eventListenerInterface)
        }
    }
}


