; Generated Code Do Not Modify
; package org.allbinary.game.combat.destroy.event

class DestroyedEventHandler extends BasicEventHandler {
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DestroyedEventHandler")
            return
        DestroyedEventHandler.f_instance := DestroyedEventHandler().jinit_DestroyedEventHandler_0()
    }

    initFields_DestroyedEventHandler() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        return DestroyedEventHandler.f_instance
    }
    jinit_DestroyedEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_DestroyedEventHandler()
        return this
    }
    addListener_1(l_collidableDestroyableDamageableLayer) {
        if ((!this.f_list.contains_1(l_collidableDestroyableDamageableLayer))) {
            this.f_list.add_1(l_collidableDestroyableDamageableLayer)
        }
    }
    removeAllListeners_0() {
        this.f_list.clear_0()
        super.removeAllListeners_0()
    }
    removeListener_1(l_eventListenerInterface) {
        this.f_list.remove_1(l_eventListenerInterface)
        super.removeListener_1(l_eventListenerInterface)
    }
    fireEvent_1(l_eventObject) {
        l_index := this.f_list.size_0()
        while ((((--l_index) >= 0))) {
            try {
                l_collidableDestroyableDamageableLayer := this.f_list.f_objectArray[l_index + 1]
                l_collidableDestroyableDamageableLayer.onDestroyed_1(l_eventObject)
            } catch Any as jcaughtN74347e {
                jcaughtN74347 := JR.caught(jcaughtN74347e)
                if (JR.instanceOf(jcaughtN74347, "Exception")) {
                    l_e := jcaughtN74347
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN74347
                }
            }
        }
        super.fireEvent_1(l_eventObject)
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_destroyedEventListenerInterface := l_eventListenerInterface
        l_destroyedEventListenerInterface.onDestroyed_1(l_eventObject)
    }
}


