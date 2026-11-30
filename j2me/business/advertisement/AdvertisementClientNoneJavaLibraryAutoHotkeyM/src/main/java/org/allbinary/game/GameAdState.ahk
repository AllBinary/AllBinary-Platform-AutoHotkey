; Generated Code Do Not Modify
; package org.allbinary.game

class GameAdState extends GameAdStateBase {
    static jinterfaces := " VirtualKeyboardEventListenerInterface "

    initFields_GameAdState() {
    }
    jinit_GameAdState_1(l_adConfiguration) {
        this.jinit_GameAdStateBase_1(l_adConfiguration)
        this.initFields_GameAdState()
        VirtualKeyboardEventHandler.getInstance_0().addListenerInterface_1(this)
        return this
    }
    onVirtualKeyboardEvent_1(l_virtualKeyboardEvent) {
    }
    onEvent_1(l_eventObject) {
        super.onEvent_1(l_eventObject)
    }
}


