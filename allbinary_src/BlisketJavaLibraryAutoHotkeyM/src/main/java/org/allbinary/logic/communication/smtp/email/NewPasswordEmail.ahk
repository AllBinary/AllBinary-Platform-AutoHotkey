; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.email

class NewPasswordEmail extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_abeClientInformation := JNull
    f_userInterface := JNull
    f_newPassword := JNull

    initFields_NewPasswordEmail() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_NewPasswordEmail_3(l_abeClientInformation, l_userInterface, l_newPassword) {
        this.jinit_JObject_0()
        this.initFields_NewPasswordEmail()
        this.f_abeClientInformation := l_abeClientInformation
        this.f_userInterface := l_userInterface
        this.f_newPassword := l_newPassword
        return this
    }
    process_0() {
        this.notifyStoreAdmin_0()
        this.notifyUser_0()
    }
    notifyStoreAdmin_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
                this.f_logUtil.putF_3("notifyStoreAdmin", this, "notifyStoreAdmin")
            }
            l_emailSubject := ("New Password For User: " . this.f_userInterface.getUserName_0())
            l_emailBody := ("New Password: " . this.f_newPassword)
            l_basicEmailInfo := AdminEmailInfo().jinit_AdminEmailInfo_2(l_emailSubject, l_emailBody)
            l_emailInfo := EmailInfo().jinit_EmailInfo_1(l_basicEmailInfo)
            l_adminUserEmailEventHandler := AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(this.f_abeClientInformation, UserEmailEventNameData.f_NEWPASSWORD)
            l_adminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.f_NEWPASSWORD, l_emailInfo)
        } catch Any as jcaughtN70758e {
            jcaughtN70758 := JR.caught(jcaughtN70758e)
            if (JR.instanceOf(jcaughtN70758, "Exception")) {
                l_e := jcaughtN70758
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "emailAdmin", l_e)
            }
            } else {
                throw jcaughtN70758
            }
        }
    }
    notifyUser_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
                this.f_logUtil.putF_3("Email User", this, "notifyUser()")
            }
            l_subject := "New Password"
            l_body := ("New Password: " . this.f_newPassword)
            l_basicEmailInfo := AdminEmailInfo().jinit_AdminEmailInfo_2(l_subject, l_body)
            l_emailInfo := EmailInfo().jinit_EmailInfo_1(l_basicEmailInfo)
            l_userEmailEventHandler := UserEmailEventHandlerSingletons.getInstance_0().getInstance_3(this.f_abeClientInformation, UserEmailEventNameData.f_NEWPASSWORD, this.f_userInterface)
            l_userEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.f_NEWPASSWORD, l_emailInfo)
        } catch Any as jcaughtN71420e {
            jcaughtN71420 := JR.caught(jcaughtN71420e)
            if (JR.instanceOf(jcaughtN71420, "Exception")) {
                l_e := jcaughtN71420
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "notifyUser", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71420
            }
        }
    }
}


