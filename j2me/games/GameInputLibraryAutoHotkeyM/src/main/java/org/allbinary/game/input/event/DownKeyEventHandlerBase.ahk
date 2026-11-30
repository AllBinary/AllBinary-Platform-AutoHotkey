; Generated Code Do Not Modify
; package org.allbinary.game.input.event

class DownKeyEventHandlerBase extends BasicEventHandler {
    f_list := JNull
    static f_TOTAL_LISTENERS := " Total PlayerGameInput Listeners: "
    static f_LISTENER_LABEL := " PlayerGameInput Listener: "

    initFields_DownKeyEventHandlerBase() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_DownKeyEventHandlerBase_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_DownKeyEventHandlerBase()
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
    fireEventI_1(l_eventObject) {
        l_index := this.f_list.size_0()
        while ((((--l_index) >= 0))) {
            try {
                l_playerGameInput := this.f_list.f_objectArray[l_index + 1]
                l_playerGameInput.onDownKey_1(l_eventObject)
            } catch Any as jcaughtN68411e {
                jcaughtN68411 := JR.caught(jcaughtN68411e)
                if (JR.instanceOf(jcaughtN68411, "Exception")) {
                    l_e := jcaughtN68411
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN68411
                }
            }
        }
        l_index := 0
        l_eventListenerInterface := JNull
        while ((l_index < this.f_eventListenerInterfaceList.size_0())) {
            try {
                l_eventListenerInterface := this.f_eventListenerInterfaceList.get_1(l_index)
                this.processI_2(l_eventObject, l_eventListenerInterface)
            } catch Any as jcaughtN68770e {
                jcaughtN68770 := JR.caught(jcaughtN68770e)
                if (JR.instanceOf(jcaughtN68770, "Exception")) {
                    l_e := jcaughtN68770
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN68770
                }
            }
            l_index++
        }
    }
    fireEventForGameKeyEvent_1(l_eventObject) {
        l_size := this.f_list.size_0()
        l_index := l_size
        while ((((--l_index) >= 0))) {
            try {
                l_playerGameInput := this.f_list.f_objectArray[l_index + 1]
                l_playerGameInput.onDownKeyEvent_1(l_eventObject)
            } catch Any as jcaughtN69162e {
                jcaughtN69162 := JR.caught(jcaughtN69162e)
                if (JR.instanceOf(jcaughtN69162, "Exception")) {
                    l_e := jcaughtN69162
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN69162
                }
            }
        }
        l_index := 0
        l_eventListenerInterface := JNull
        while ((l_index < this.f_eventListenerInterfaceList.size_0())) {
            try {
                l_eventListenerInterface := this.f_eventListenerInterfaceList.get_1(l_index)
                this.processEvent_2(l_eventObject, l_eventListenerInterface)
            } catch Any as jcaughtN69506e {
                jcaughtN69506 := JR.caught(jcaughtN69506e)
                if (JR.instanceOf(jcaughtN69506, "Exception")) {
                    l_e := jcaughtN69506
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN69506
                }
            }
            l_index++
        }
    }
    processI_2(l_eventObject, l_eventListenerInterface) {
        l_downKeyEventListenerInterface := l_eventListenerInterface
        l_downKeyEventListenerInterface.onDownKey_1(l_eventObject)
    }
    processEvent_2(l_eventObject, l_eventListenerInterface) {
        l_downKeyEventListenerInterface := l_eventListenerInterface
        l_downKeyEventListenerInterface.onDownKeyEvent_1(l_eventObject)
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(super.toString_0())
        l_stringBuffer.append_1(DownKeyEventHandlerBase.f_TOTAL_LISTENERS)
        l_stringBuffer.appendint_1(this.f_list.size_0())
        l_eventListenerInterface := JNull
        l_index := 0
        jforN70455 := true
        while ((jforN70455 ? (jforN70455 := false, true) : (l_index++, true)) && ((l_index < this.f_list.size_0()))) {
            try {
                l_eventListenerInterface := this.f_list.get_1(l_index)
                l_stringBuffer.append_1(DownKeyEventHandlerBase.f_LISTENER_LABEL)
                l_stringBuffer.append_1(l_eventListenerInterface.toString_0())
            } catch Any as jcaughtN70463e {
                jcaughtN70463 := JR.caught(jcaughtN70463e)
                if (JR.instanceOf(jcaughtN70463, "Exception")) {
                    l_e := jcaughtN70463
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_TOSTRING, l_e)
                } else {
                    throw jcaughtN70463
                }
            }
        }
        return l_stringBuffer.toString_0()
    }
}


