; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.event.handler.factory

class UserEmailEventHandlerSingletons extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_userEmailEventHandlerHashMap := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "UserEmailEventHandlerSingletons")
            return
        UserEmailEventHandlerSingletons.f_instance := UserEmailEventHandlerSingletons().jinit_UserEmailEventHandlerSingletons_0()
    }

    initFields_UserEmailEventHandlerSingletons() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_userEmailEventHandlerHashMap := StdUtil.getInstance_0().createHashMap_0()
    }
    static getInstance_0() {
        return UserEmailEventHandlerSingletons.f_instance
    }
    jinit_UserEmailEventHandlerSingletons_0() {
        this.jinit_JObject_0()
        this.initFields_UserEmailEventHandlerSingletons()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    getInstance_3(l_abeClientInformation, l_userEmailEventNameData, l_userInterface) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_GET_INSTANCE)
        }
        l_userEmailEventHandler := this.f_userEmailEventHandlerHashMap.get_1(l_userEmailEventNameData)
        if ((l_userEmailEventHandler == JNull)) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
                this.f_logUtil.putF_3("Creating New Named UserEmailEventHandler", this, this.f_commonStrings.f_GET_INSTANCE)
            }
            l_newUserEmailEventHandler := UserEmailEventHandler().jinit_UserEmailEventHandler_0()
            l_vector := EmailEventHandlerUtil.getUserEmailEventListenerVector_3(l_abeClientInformation, l_userEmailEventNameData, l_userInterface)
            l_newUserEmailEventHandler.addListener_1(l_vector)
            l_newUserEmailEventHandler.addListener_1(LogUserEmailEventListenerModule().jinit_LogUserEmailEventListenerModule_0())
            this.f_userEmailEventHandlerHashMap.put_2(l_userEmailEventNameData, l_newUserEmailEventHandler)
            return l_newUserEmailEventHandler
        } else {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
                this.f_logUtil.putF_3("Returning existing UserEmailEventHandler", this, this.f_commonStrings.f_GET_INSTANCE)
            }
            return l_userEmailEventHandler
        }
    }
}


