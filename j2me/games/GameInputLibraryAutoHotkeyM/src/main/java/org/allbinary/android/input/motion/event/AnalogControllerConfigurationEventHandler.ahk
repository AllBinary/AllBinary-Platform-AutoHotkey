; Generated Code Do Not Modify
; package org.allbinary.android.input.motion.event

class AnalogControllerConfigurationEventHandler extends BasicEventHandler {
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AnalogControllerConfigurationEventHandler")
            return
        AnalogControllerConfigurationEventHandler.f_instance := AnalogControllerConfigurationEventHandler().jinit_AnalogControllerConfigurationEventHandler_0()
    }

    initFields_AnalogControllerConfigurationEventHandler() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        return AnalogControllerConfigurationEventHandler.f_instance
    }
    jinit_AnalogControllerConfigurationEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_AnalogControllerConfigurationEventHandler()
        return this
    }
    addListener_1(l_analogControllerConfigurationEventListenerInterface) {
        if ((!this.f_list.contains_1(l_analogControllerConfigurationEventListenerInterface))) {
            this.f_list.add_1(l_analogControllerConfigurationEventListenerInterface)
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
                l_playerGameInput := this.f_list.f_objectArray[l_index + 1]
                l_playerGameInput.onAnalogControllerConfigurationEvent_1(l_eventObject)
            } catch Any as jcaughtN67685e {
                jcaughtN67685 := JR.caught(jcaughtN67685e)
                if (JR.instanceOf(jcaughtN67685, "Exception")) {
                    l_e := jcaughtN67685
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN67685
                }
            }
        }
        super.fireEvent_1(l_eventObject)
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_analogControllerConfigurationEventListenerInterface := (l_eventListenerInterface)
        l_analogControllerConfigurationEventListenerInterface.onAnalogControllerConfigurationEvent_1(l_eventObject)
    }
}


