; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.event.handler

class EmailEventHandlerUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "EmailEventHandlerUtil")
            return
        EmailEventHandlerUtil.f_instance := EmailEventHandlerUtil().jinit_EmailEventHandlerUtil_0()
    }

    initFields_EmailEventHandlerUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return EmailEventHandlerUtil.f_instance
    }
    jinit_EmailEventHandlerUtil_0() {
        this.jinit_JObject_0()
        this.initFields_EmailEventHandlerUtil()
        return this
    }
    getEventHandler_3(l_abeClientInformation, l_userEmailEventNameData, l_userVector) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Returning UserEmailEventHandler for ")
            l_stringBuffer.appendint_1(l_userVector.size_0())
            l_stringBuffer.append_1(" users.")
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "getEventHandler")
        }
        l_userEmailEventHandler := UserEmailEventHandler().jinit_UserEmailEventHandler_0()
        l_userEmailEventHandler.addListener_1(LogUserEmailEventListenerModule().jinit_LogUserEmailEventListenerModule_0())
        l_size := l_userVector.size_0()
        l_index := 0
        jforN71250 := true
        while ((jforN71250 ? (jforN71250 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_userInterface := l_userVector.get_1(l_index)
            l_vector := EmailEventHandlerUtil.getUserEmailEventListenerVector_3(l_abeClientInformation, l_userEmailEventNameData, l_userInterface)
            l_userEmailEventHandler.addListener_1(l_vector)
        }
        return l_userEmailEventHandler
    }
    static getUserEmailEventListenerVector_3(l_abeClientInformation, l_userEmailEventNameData, l_userInterface) {
        l_userConfigurationInterface := l_userInterface.getUserConfigurationInterface_0()
        l_userEmailConfigurationInterface := l_userConfigurationInterface.getUserEmailConfigurationInterface_0()
        l_userEmailEventsConfigurationInterface := l_userEmailConfigurationInterface.getUserEmailEventsConfigurationInterface_0()
        l_userEmailEventListenerInterface := l_userEmailEventsConfigurationInterface.getEventListener_3(l_abeClientInformation, l_userEmailEventNameData, l_userInterface)
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_vector.add_1(l_userEmailEventListenerInterface)
        return l_vector
    }
}


