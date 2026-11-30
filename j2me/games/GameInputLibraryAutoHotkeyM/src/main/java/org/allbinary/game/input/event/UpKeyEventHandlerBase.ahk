; Generated Code Do Not Modify
; package org.allbinary.game.input.event

class UpKeyEventHandlerBase extends BasicEventHandler {
    f_list := JNull
    static f_TOTAL_LISTENERS := " Total PlayerGameInput Listeners: "
    static f_LISTENER_LABEL := " PlayerGameInput Listener: "

    initFields_UpKeyEventHandlerBase() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_UpKeyEventHandlerBase_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_UpKeyEventHandlerBase()
        return this
    }
    addListener_1(l_playerGameInput) {
        if ((!this.f_list.contains_1(l_playerGameInput))) {
            this.f_list.add_1(l_playerGameInput)
        }
    }
    removeAllListeners_0() {
        this.f_list.clear_0()
        super.removeAllListeners_0()
    }
    removeListenerSingleThreaded_1(l_eventListenerInterface) {
        this.f_list.remove_1(l_eventListenerInterface)
        super.removeListenerSingleThreaded_1(l_eventListenerInterface)
    }
    removeListener_1(l_eventListenerInterface) {
        this.f_list.remove_1(l_eventListenerInterface)
        super.removeListener_1(l_eventListenerInterface)
    }
    fireEventForInteger_1(l_eventObject) {
        l_index := this.f_list.size_0()
        while ((((--l_index) >= 0))) {
            try {
                l_playerGameInput := this.f_list.f_objectArray[l_index + 1]
                l_playerGameInput.onUpKeyEvent_1(l_eventObject)
            } catch Any as jcaughtN68235e {
                jcaughtN68235 := JR.caught(jcaughtN68235e)
                if (JR.instanceOf(jcaughtN68235, "Exception")) {
                    l_e := jcaughtN68235
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN68235
                }
            }
        }
        l_index := 0
        l_eventListenerInterface := JNull
        while ((l_index < this.f_eventListenerInterfaceList.size_0())) {
            try {
                l_eventListenerInterface := this.f_eventListenerInterfaceList.get_1(l_index)
                this.processForInteger_2(l_eventObject, l_eventListenerInterface)
            } catch Any as jcaughtN68590e {
                jcaughtN68590 := JR.caught(jcaughtN68590e)
                if (JR.instanceOf(jcaughtN68590, "Exception")) {
                    l_e := jcaughtN68590
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN68590
                }
            }
            l_index++
        }
    }
    processForInteger_2(l_eventObject, l_eventListenerInterface) {
        l_upKeyEventListenerInterface := l_eventListenerInterface
        l_upKeyEventListenerInterface.onUpKeyEvent_1(l_eventObject)
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(super.toString_0())
        l_stringBuffer.append_1(UpKeyEventHandlerBase.f_TOTAL_LISTENERS)
        l_stringBuffer.appendint_1(this.f_list.size_0())
        l_index := 0
        jforN69339 := true
        while ((jforN69339 ? (jforN69339 := false, true) : (l_index++, true)) && ((l_index < this.f_list.size_0()))) {
            try {
                l_eventListenerInterface := this.f_list.get_1(l_index)
                l_stringBuffer.append_1(UpKeyEventHandlerBase.f_LISTENER_LABEL)
                l_stringBuffer.append_1(l_eventListenerInterface.toString_0())
            } catch Any as jcaughtN69347e {
                jcaughtN69347 := JR.caught(jcaughtN69347e)
                if (JR.instanceOf(jcaughtN69347, "Exception")) {
                    l_e := jcaughtN69347
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_TOSTRING, l_e)
                } else {
                    throw jcaughtN69347
                }
            }
        }
        return l_stringBuffer.toString_0()
    }
}


