; Generated Code Do Not Modify
; package org.allbinary.game.displayable

class GameLevelDisplayChangeEventListenersFactory extends JObject {
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameLevelDisplayChangeEventListenersFactory")
            return
        GameLevelDisplayChangeEventListenersFactory.f_instance := GameLevelDisplayChangeEventListenersFactory().jinit_GameLevelDisplayChangeEventListenersFactory_0()
    }

    initFields_GameLevelDisplayChangeEventListenersFactory() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_GameLevelDisplayChangeEventListenersFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameLevelDisplayChangeEventListenersFactory()
        return this
    }
    static getInstance_0() {
        return GameLevelDisplayChangeEventListenersFactory.f_instance
    }
    add_1(l_displayChangeEventListener) {
        this.f_list.add_1(l_displayChangeEventListener)
        DisplayChangeEventHandler.getInstance_0().addListenerInterface_1(l_displayChangeEventListener)
    }
    clear_0() {
        l_displayChangeEventHandler := DisplayChangeEventHandler.getInstance_0()
        l_displayChangeEventListener := JNull
        l_index := this.f_list.size_0()
        while ((((--l_index) >= 0))) {
            l_displayChangeEventListener := this.f_list.f_objectArray[l_index + 1]
            l_displayChangeEventHandler.removeListener_1(l_displayChangeEventListener)
        }
        this.f_list.clear_0()
    }
}


