; Generated Code Do Not Modify
; package org.allbinary.game.layer.hud.event

class GameNotificationEventHandler extends BasicEventHandler {
    f_enabled := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameNotificationEventHandler")
            return
        GameNotificationEventHandler.f_instance := GameNotificationEventHandler().jinit_GameNotificationEventHandler_0()
    }

    initFields_GameNotificationEventHandler() {
        this.f_enabled := true
    }
    jinit_GameNotificationEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_GameNotificationEventHandler()
        return this
    }
    removeAllListeners_0() {
        l_eventListenerInterface := NullEventListener.f_NULL_EVENT_LISTENER
        l_list := this.f_eventListenerInterfaceList
        if ((l_list.size_0() > 0)) {
            l_eventListenerInterface := l_list.f_objectArray[1]
        }
        super.removeAllListeners_0()
        if ((!JR.eq(l_eventListenerInterface, NullEventListener.f_NULL_EVENT_LISTENER))) {
            this.addListenerInterface_1(l_eventListenerInterface)
        }
    }
    static getInstance_0() {
        return GameNotificationEventHandler.f_instance
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        if ((!this.f_enabled)) {
            return
        }
        l_gameNotificationListenerInterface := l_eventListenerInterface
        l_gameNotificationListenerInterface.onGameNotificationEvent_1(l_eventObject)
    }
}


