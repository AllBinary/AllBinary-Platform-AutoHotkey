; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.event

class UserEmailEventListenerInterface extends JObject {
    static jinterfaces := " EventListener "

    jinit_UserEmailEventListenerInterface_0() {
        return this
    }
    onEmailSendRequest_1(l_userEmailInfoEvent) {
        throw JR.abstractMethod("onEmailSendRequest")
    }
}


