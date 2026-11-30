; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.event.modules.event.user

class UserEmailEventListenerModule extends JObject {
    static jinterfaces := " UserEmailEventListenerInterface "
    f_logUtil := JNull
    f_userInterface := JNull

    initFields_UserEmailEventListenerModule() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_UserEmailEventListenerModule_1(l_userInterface) {
        this.jinit_JObject_0()
        this.initFields_UserEmailEventListenerModule()
        this.f_userInterface := l_userInterface
        return this
    }
    onEmailSendFailure_1(l_emailEvent) {
        l_to := this.f_userInterface.getSecondaryEmail_0()
        l_email := BasicEmail().jinit_BasicEmail_2(l_emailEvent.getEmailInfo_0(), l_to)
        EmailQueueFactory.getInstance_0().offer_1(l_email.getEmail_0())
    }
    onEmailSendRequest_1(l_emailEvent) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            this.f_logUtil.putF_3(("Add Email To Que For Sending: " . l_emailEvent.toString_0()), this, "onEmailSendRequest")
        }
        l_to := this.f_userInterface.getMainEmail_0()
        l_email := BasicEmail().jinit_BasicEmail_2(l_emailEvent.getEmailInfo_0(), l_to)
        EmailQueueFactory.getInstance_0().offer_1(l_email.getEmail_0())
    }
}


