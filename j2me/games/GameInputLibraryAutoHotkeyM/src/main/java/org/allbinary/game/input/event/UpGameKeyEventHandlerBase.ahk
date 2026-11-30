; Generated Code Do Not Modify
; package org.allbinary.game.input.event

class UpGameKeyEventHandlerBase extends BasicEventHandler {
    f_list := JNull
    static f_TOTAL_LISTENERS := " Total PlayerGameInput Listeners: "
    static f_LISTENER_LABEL := " PlayerGameInput Listener: "

    initFields_UpGameKeyEventHandlerBase() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_UpGameKeyEventHandlerBase_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_UpGameKeyEventHandlerBase()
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
    fireEvent_1(l_eventObject) {
        l_index := this.f_list.size_0()
        while ((((--l_index) >= 0))) {
            try {
                l_playerGameInput := this.f_list.f_objectArray[l_index + 1]
                l_playerGameInput.onUpGameKeyEvent_1(l_eventObject)
            } catch Any as jcaughtN68281e {
                jcaughtN68281 := JR.caught(jcaughtN68281e)
                if (JR.instanceOf(jcaughtN68281, "Exception")) {
                    l_e := jcaughtN68281
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN68281
                }
            }
        }
        super.fireEvent_1(l_eventObject)
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_upGameKeyEventListenerInterface := l_eventListenerInterface
        l_upGameKeyEventListenerInterface.onUpGameKeyEvent_1(l_eventObject)
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_size := this.f_list.size_0()
        l_stringBuffer.append_1(super.toString_0())
        l_stringBuffer.append_1(UpGameKeyEventHandlerBase.f_TOTAL_LISTENERS)
        l_stringBuffer.appendint_1(l_size)
        l_index := 0
        jforN69166 := true
        while ((jforN69166 ? (jforN69166 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            try {
                l_eventListenerInterface := this.f_list.get_1(l_index)
                l_stringBuffer.append_1(UpGameKeyEventHandlerBase.f_LISTENER_LABEL)
                l_stringBuffer.append_1(l_eventListenerInterface.toString_0())
            } catch Any as jcaughtN69174e {
                jcaughtN69174 := JR.caught(jcaughtN69174e)
                if (JR.instanceOf(jcaughtN69174, "Exception")) {
                    l_e := jcaughtN69174
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_TOSTRING, l_e)
                } else {
                    throw jcaughtN69174
                }
            }
        }
        return l_stringBuffer.toString_0()
    }
}


