; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.configuration.server

class EmailServerConfiguration extends JObject {
    static jinterfaces := " EmailServerConfigurationInterface "
    f_logUtil := JNull
    f_accountName := JNull
    f_password := JNull
    f_smtpServer := JNull

    initFields_EmailServerConfiguration() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_EmailServerConfiguration_0() {
        this.jinit_JObject_0()
        this.initFields_EmailServerConfiguration()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(l_commonStrings.f_START, this, l_commonStrings.f_CONSTRUCTOR)
        }
        this.setSmtpServer_1(StringUtil.getInstance_0().f_EMPTY_STRING)
        return this
    }
    jinit_EmailServerConfiguration_1(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_EmailServerConfiguration()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(l_commonStrings.f_START, this, "EmailServerConfiguration(HashMap)")
        }
        this.setAccountName_1(l_hashMap.get_1(EmailServerConfigurationData.f_ACCOUNT))
        this.setPassword_1(l_hashMap.get_1(EmailServerConfigurationData.f_PASSWORD))
        this.setSmtpServer_1(l_hashMap.get_1(EmailServerConfigurationData.f_SERVER))
        this.log_0()
        return this
    }
    jinit_EmailServerConfiguration_3(l_account, l_password, l_server) {
        this.jinit_JObject_0()
        this.initFields_EmailServerConfiguration()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(l_commonStrings.f_START, this, "EmailServerConfiguration(HashMap)")
        }
        this.setAccountName_1(l_account)
        this.setPassword_1(l_password)
        this.setSmtpServer_1(l_server)
        this.log_0()
        return this
    }
    setSmtpServer_1(l_value) {
        this.f_smtpServer := l_value
    }
    getSmtpServer_0() {
        return this.f_smtpServer
    }
    getAccountName_0() {
        return this.f_accountName
    }
    setAccountName_1(l_accountName) {
        this.f_accountName := l_accountName
    }
    getPassword_0() {
        return this.f_password
    }
    setPassword_1(l_password) {
        this.f_password := l_password
    }
    log_0() {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            this.f_logUtil.putF_3(this.toString_0(), this, "EmailServerConfiguration")
        }
    }
    toString_0() {
        return (((((("Email Server Configuration:`n" . "Smtp Server: `n") . JR.str(this.getSmtpServer_0())) . "`nAccount Name: ") . JR.str(this.getAccountName_0())) . "`nPassword: ") . JR.str(this.getPassword_0()))
    }
}


