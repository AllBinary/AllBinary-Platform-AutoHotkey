; Generated Code Do Not Modify
; package org.allbinary.game.input.event

class RawKeyEventHandler extends JObject {
    f_logUtil := JNull
    f_eventListenerInterfaceList := JNull
    static f_instance := JNull
    static f_TOTAL_LISTENERS := "Total Listeners: "
    static f_LISTENER_LABEL := " Listener: "

    static __New() {
        if (this.Prototype.__Class != "RawKeyEventHandler")
            return
        RawKeyEventHandler.f_instance := RawKeyEventHandler().jinit_RawKeyEventHandler_0()
    }

    initFields_RawKeyEventHandler() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return RawKeyEventHandler.f_instance
    }
    jinit_RawKeyEventHandler_0() {
        this.jinit_JObject_0()
        this.initFields_RawKeyEventHandler()
        this.f_eventListenerInterfaceList := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    removeAllListeners_0() {
        this.f_eventListenerInterfaceList := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    addListeners_1(l_vector) {
        l_eventListenerInterface := JNull
        l_size := l_vector.size_0()
        l_index := 0
        jforN68230 := true
        while ((jforN68230 ? (jforN68230 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_eventListenerInterface := l_vector.get_1(l_index)
            this.addListener_1(l_eventListenerInterface)
        }
    }
    addListenerSingleThreaded_1(l_eventListenerInterface) {
        if ((!this.f_eventListenerInterfaceList.contains_1(l_eventListenerInterface))) {
            this.f_eventListenerInterfaceList.add_1(l_eventListenerInterface)
        }
    }
    addListener_1(l_eventListenerInterface) {
        if ((!this.f_eventListenerInterfaceList.contains_1(l_eventListenerInterface))) {
            this.f_eventListenerInterfaceList.add_1(l_eventListenerInterface)
        }
    }
    removeListenerSingleThreaded_1(l_eventListenerInterface) {
        this.f_eventListenerInterfaceList.remove_1(l_eventListenerInterface)
    }
    removeListener_1(l_eventListenerInterface) {
        this.f_eventListenerInterfaceList.remove_1(l_eventListenerInterface)
    }
    fireEvent_3(l_keyCode, l_deviceId, l_repeated) {
        l_eventListenerInterface := JNull
        l_index := 0
        while ((l_index < this.f_eventListenerInterfaceList.size_0())) {
            try {
                l_eventListenerInterface := this.f_eventListenerInterfaceList.get_1(l_index)
                this.process_4(l_keyCode, l_deviceId, l_repeated, l_eventListenerInterface)
            } catch Any as jcaughtN68953e {
                jcaughtN68953 := JR.caught(jcaughtN68953e)
                if (JR.instanceOf(jcaughtN68953, "Exception")) {
                    l_e := jcaughtN68953
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN68953
                }
            }
            l_index++
        }
    }
    process_4(l_keyCode, l_deviceId, l_repeated, l_eventListenerInterface) {
        l_eventListenerInterface.onEventRaw_3(l_keyCode, l_deviceId, l_repeated)
    }
    getEventListenerInterfaceListP_0() {
        return this.f_eventListenerInterfaceList
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(RawKeyEventHandler.f_TOTAL_LISTENERS)
        l_stringBuffer.appendint_1(this.f_eventListenerInterfaceList.size_0())
        l_eventListenerInterface := JNull
        l_index := 0
        while ((l_index < this.f_eventListenerInterfaceList.size_0())) {
            try {
                l_eventListenerInterface := this.f_eventListenerInterfaceList.get_1(l_index)
                l_stringBuffer.append_1(RawKeyEventHandler.f_LISTENER_LABEL)
                l_stringBuffer.append_1(l_eventListenerInterface.toString_0())
            } catch Any as jcaughtN69873e {
                jcaughtN69873 := JR.caught(jcaughtN69873e)
                if (JR.instanceOf(jcaughtN69873, "Exception")) {
                    l_e := jcaughtN69873
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_TOSTRING, l_e)
                } else {
                    throw jcaughtN69873
                }
            }
            l_index++
        }
        return l_stringBuffer.toString_0()
    }
}


