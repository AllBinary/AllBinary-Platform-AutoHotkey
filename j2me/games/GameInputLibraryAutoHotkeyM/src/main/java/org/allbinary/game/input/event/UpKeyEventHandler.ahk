; Generated Code Do Not Modify
; package org.allbinary.game.input.event

class UpKeyEventHandler extends UpKeyEventHandlerBase {
    f_playerInputIdFactory := JNull
    static f_instance := JNull
    static f_instanceArray := JNull

    static __New() {
        if (this.Prototype.__Class != "UpKeyEventHandler")
            return
        UpKeyEventHandler.f_instance := UpKeyEventHandler().jinit_UpKeyEventHandler_0()
        UpKeyEventHandler.f_instanceArray := [UpKeyEventHandlerBase().jinit_UpKeyEventHandlerBase_0(), UpKeyEventHandlerBase().jinit_UpKeyEventHandlerBase_0(), UpKeyEventHandlerBase().jinit_UpKeyEventHandlerBase_0(), UpKeyEventHandlerBase().jinit_UpKeyEventHandlerBase_0(), UpKeyEventHandlerBase().jinit_UpKeyEventHandlerBase_0(), UpKeyEventHandlerBase().jinit_UpKeyEventHandlerBase_0()]
    }

    initFields_UpKeyEventHandler() {
        this.f_playerInputIdFactory := LocalPlayerInputIdFactory.getInstance_0()
    }
    static getInstance_0() {
        return UpKeyEventHandler.f_instance
    }
    getInstanceForDevice_1(l_deviceId) {
        l_playerInputId := this.f_playerInputIdFactory.getPlayerForDevice_1(l_deviceId)
        return UpKeyEventHandler.f_instanceArray[l_playerInputId + 1]
    }
    getInstanceForPlayer_1(l_playerInputId) {
        return UpKeyEventHandler.f_instanceArray[l_playerInputId + 1]
    }
    jinit_UpKeyEventHandler_0() {
        this.jinit_UpKeyEventHandlerBase_0()
        this.initFields_UpKeyEventHandler()
        return this
    }
    removeAllListeners_0() {
        super.removeAllListeners_0()
        l_index := JR.i32(UpKeyEventHandler.f_instanceArray.Length - 1)
        jforN67447 := true
        while ((jforN67447 ? (jforN67447 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            UpKeyEventHandler.f_instanceArray[l_index + 1].removeAllListeners_0()
        }
    }
    removeListenerSingleThreaded_1(l_eventListenerInterface) {
        super.removeListenerSingleThreaded_1(l_eventListenerInterface)
        l_index := JR.i32(UpKeyEventHandler.f_instanceArray.Length - 1)
        jforN67649 := true
        while ((jforN67649 ? (jforN67649 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            UpKeyEventHandler.f_instanceArray[l_index + 1].removeListenerSingleThreaded_1(l_eventListenerInterface)
        }
    }
    removeListener_1(l_eventListenerInterface) {
        super.removeListener_1(l_eventListenerInterface)
        l_index := JR.i32(UpKeyEventHandler.f_instanceArray.Length - 1)
        jforN67882 := true
        while ((jforN67882 ? (jforN67882 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            UpKeyEventHandler.f_instanceArray[l_index + 1].removeListener_1(l_eventListenerInterface)
        }
    }
}


