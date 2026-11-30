; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.event.modules.log

class LogUserEmailEventListenerModule extends JObject {
    static jinterfaces := " UserEmailEventListenerInterface "
    f_logUtil := JNull

    initFields_LogUserEmailEventListenerModule() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_LogUserEmailEventListenerModule_0() {
        this.jinit_JObject_0()
        this.initFields_LogUserEmailEventListenerModule()
        return this
    }
    onEmailSendRequest_1(l_userEmailInfoEvent) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            l_message := ("Logging EmailEvent - Temporary Listener for debugging.`n`n" . l_userEmailInfoEvent.toString_0())
            this.f_logUtil.putF_3(l_message, this, "onEmailSendRequest")
        }
    }
}


