; Generated Code Do Not Modify
; package org.allbinary.logic.util.event.handler

class BasicEventHandler extends JObject {
    static jinterfaces := " BasicEventHandlerInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_eventStrings := JNull
    f_eventListenerInterfaceList := JNull

    initFields_BasicEventHandler() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_eventStrings := EventStrings.getInstance_0()
    }
    jinit_BasicEventHandler_0() {
        this.jinit_JObject_0()
        this.initFields_BasicEventHandler()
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
        jforN68521 := true
        while ((jforN68521 ? (jforN68521 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_eventListenerInterface := l_vector.get_1(l_index)
            this.addListenerInterface_1(l_eventListenerInterface)
        }
    }
    removeListeners_1(l_vector) {
        l_eventListenerInterface := JNull
        l_size := l_vector.size_0()
        l_index := 0
        jforN68822 := true
        while ((jforN68822 ? (jforN68822 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_eventListenerInterface := l_vector.get_1(l_index)
            this.removeListener_1(l_eventListenerInterface)
        }
    }
    addListenerSingleThreaded_1(l_eventListenerInterface) {
        if ((!this.f_eventListenerInterfaceList.contains_1(l_eventListenerInterface))) {
            this.f_eventListenerInterfaceList.add_1(l_eventListenerInterface)
        }
    }
    addListenerInterface_1(l_eventListenerInterface) {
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
    fireEvent_1(l_eventObject) {
        l_eventListenerInterface := JNull
        l_index := 0
        while ((l_index < this.f_eventListenerInterfaceList.size_0())) {
            try {
                l_eventListenerInterface := this.f_eventListenerInterfaceList.get_1(l_index)
                this.process_2(l_eventObject, l_eventListenerInterface)
            } catch Any as jcaughtN69628e {
                jcaughtN69628 := JR.caught(jcaughtN69628e)
                if (JR.instanceOf(jcaughtN69628, "Exception")) {
                    l_e := jcaughtN69628
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_eventStrings.f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN69628
                }
            }
            l_index++
        }
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_eventListenerInterface.onEvent_1(l_eventObject)
    }
    getEventListenerInterfaceListP_0() {
        return this.f_eventListenerInterfaceList
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_eventStrings.f_TOTAL_LISTENERS)
        l_stringBuffer.appendint_1(this.f_eventListenerInterfaceList.size_0())
        l_eventListenerInterface := JNull
        l_index := 0
        while ((l_index < this.f_eventListenerInterfaceList.size_0())) {
            try {
                l_eventListenerInterface := this.f_eventListenerInterfaceList.get_1(l_index)
                l_stringBuffer.append_1(this.f_eventStrings.f_LISTENER_LABEL)
                l_stringBuffer.append_1(l_eventListenerInterface.toString_0())
            } catch Any as jcaughtN70356e {
                jcaughtN70356 := JR.caught(jcaughtN70356e)
                if (JR.instanceOf(jcaughtN70356, "Exception")) {
                    l_e := jcaughtN70356
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_TOSTRING, l_e)
                } else {
                    throw jcaughtN70356
                }
            }
            l_index++
        }
        return l_stringBuffer.toString_0()
    }
}


