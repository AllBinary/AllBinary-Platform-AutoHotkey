; Generated Code Do Not Modify
; package org.allbinary.logic.util.event.handler

class BasicEventHandler extends JObject {
    static jinterfaces := " BasicEventHandlerInterface "
    f_logUtil := JNull
    f_eventListenerInterfaceList := JNull
    static f_PERFORMANCE_MESSAGE := "Use Custom onEvent Methods for needed optimization"

    initFields_BasicEventHandler() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasicEventHandler_0() {
        this.jinit_JObject_0()
        this.initFields_BasicEventHandler()
        this.f_eventListenerInterfaceList := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_LISTENER := " Listener: "
        l_stringBuffer.append_1("Total Listeners: ")
        l_stringBuffer.appendint_1(this.f_eventListenerInterfaceList.size_0())
        l_eventListenerInterface := JNull
        l_index := 0
        while ((l_index < this.f_eventListenerInterfaceList.size_0())) {
            try {
                l_eventListenerInterface := this.f_eventListenerInterfaceList.f_objectArray[l_index + 1]
                l_stringBuffer.append_1(l_LISTENER)
                l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(l_eventListenerInterface))
            } catch Any as jcaughtN68510e {
                jcaughtN68510 := JR.caught(jcaughtN68510e)
                if (JR.instanceOf(jcaughtN68510, "Exception")) {
                    l_e := jcaughtN68510
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_TOSTRING, l_e)
                } else {
                    throw jcaughtN68510
                }
            }
            l_index++
        }
        return l_stringBuffer.toString_0()
    }
    removeAllListeners_0() {
        this.f_eventListenerInterfaceList := BasicArrayListD().jinit_BasicArrayListD_0()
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
        l_index := 0
        l_eventListenerInterface := JNull
        while ((l_index < this.f_eventListenerInterfaceList.size_0())) {
            try {
                l_eventListenerInterface := this.f_eventListenerInterfaceList.f_objectArray[l_index + 1]
                this.process_2(l_eventObject, l_eventListenerInterface)
            } catch Any as jcaughtN69495e {
                jcaughtN69495 := JR.caught(jcaughtN69495e)
                if (JR.instanceOf(jcaughtN69495, "Exception")) {
                    l_e := jcaughtN69495
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN69495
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
}


