; Generated Code Do Not Modify
; package org.allbinary.game.input.event

class UpGameKeyEventHandler extends UpGameKeyEventHandlerBase {
    f_playerInputIdFactory := JNull
    static f_instance := JNull
    static f_instanceArray := JNull

    static __New() {
        if (this.Prototype.__Class != "UpGameKeyEventHandler")
            return
        UpGameKeyEventHandler.f_instance := UpGameKeyEventHandler().jinit_UpGameKeyEventHandler_0()
        UpGameKeyEventHandler.f_instanceArray := [UpGameKeyEventHandlerBase().jinit_UpGameKeyEventHandlerBase_0(), UpGameKeyEventHandlerBase().jinit_UpGameKeyEventHandlerBase_0(), UpGameKeyEventHandlerBase().jinit_UpGameKeyEventHandlerBase_0(), UpGameKeyEventHandlerBase().jinit_UpGameKeyEventHandlerBase_0(), UpGameKeyEventHandlerBase().jinit_UpGameKeyEventHandlerBase_0(), UpGameKeyEventHandlerBase().jinit_UpGameKeyEventHandlerBase_0()]
    }

    initFields_UpGameKeyEventHandler() {
        this.f_playerInputIdFactory := LocalPlayerInputIdFactory.getInstance_0()
    }
    static getInstance_0() {
        return UpGameKeyEventHandler.f_instance
    }
    getInstanceForDevice_1(l_deviceId) {
        l_playerInputId := this.f_playerInputIdFactory.getPlayerForDevice_1(l_deviceId)
        return UpGameKeyEventHandler.f_instanceArray[l_playerInputId + 1]
    }
    getInstanceForPlayer_1(l_playerInputId) {
        return UpGameKeyEventHandler.f_instanceArray[l_playerInputId + 1]
    }
    jinit_UpGameKeyEventHandler_0() {
        this.jinit_UpGameKeyEventHandlerBase_0()
        this.initFields_UpGameKeyEventHandler()
        return this
    }
    removeAllListeners_0() {
        super.removeAllListeners_0()
        l_index := JR.i32(UpGameKeyEventHandler.f_instanceArray.Length - 1)
        jforN67447 := true
        while ((jforN67447 ? (jforN67447 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            UpGameKeyEventHandler.f_instanceArray[l_index + 1].removeAllListeners_0()
        }
    }
    removeListenerSingleThreaded_1(l_eventListenerInterface) {
        super.removeListenerSingleThreaded_1(l_eventListenerInterface)
        l_index := JR.i32(UpGameKeyEventHandler.f_instanceArray.Length - 1)
        jforN67649 := true
        while ((jforN67649 ? (jforN67649 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            UpGameKeyEventHandler.f_instanceArray[l_index + 1].removeListenerSingleThreaded_1(l_eventListenerInterface)
        }
    }
    removeListener_1(l_eventListenerInterface) {
        super.removeListener_1(l_eventListenerInterface)
        l_index := JR.i32(UpGameKeyEventHandler.f_instanceArray.Length - 1)
        jforN67882 := true
        while ((jforN67882 ? (jforN67882 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            UpGameKeyEventHandler.f_instanceArray[l_index + 1].removeListener_1(l_eventListenerInterface)
        }
    }
}


