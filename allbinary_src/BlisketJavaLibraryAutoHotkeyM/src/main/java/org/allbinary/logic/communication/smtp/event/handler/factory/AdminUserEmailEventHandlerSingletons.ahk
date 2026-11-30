; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.event.handler.factory

class AdminUserEmailEventHandlerSingletons extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_userEmailEventHandlerHashMap := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AdminUserEmailEventHandlerSingletons")
            return
        AdminUserEmailEventHandlerSingletons.f_instance := AdminUserEmailEventHandlerSingletons().jinit_AdminUserEmailEventHandlerSingletons_0()
    }

    initFields_AdminUserEmailEventHandlerSingletons() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_userEmailEventHandlerHashMap := StdUtil.getInstance_0().createHashMap_0()
    }
    static getInstance_0() {
        return AdminUserEmailEventHandlerSingletons.f_instance
    }
    jinit_AdminUserEmailEventHandlerSingletons_0() {
        this.jinit_JObject_0()
        this.initFields_AdminUserEmailEventHandlerSingletons()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    getInstance_2(l_abeClientInformation, l_userEmailEventNameData) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_GET_INSTANCE)
        }
        l_userEmailEventHandler := this.f_userEmailEventHandlerHashMap.get_1(l_userEmailEventNameData)
        if ((l_userEmailEventHandler == JNull)) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
                this.f_logUtil.putF_3("Creating New Named UserEmailEventHandler", this, this.f_commonStrings.f_GET_INSTANCE)
            }
            l_userVector := UserEntityFactory.getInstance_0().getAdministrators_0()
            l_newUserEmailEventHandler := EmailEventHandlerUtil.getInstance_0().getEventHandler_3(l_abeClientInformation, l_userEmailEventNameData, l_userVector)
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


