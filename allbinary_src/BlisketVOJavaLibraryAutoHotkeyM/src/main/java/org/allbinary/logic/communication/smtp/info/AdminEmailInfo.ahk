; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.info

class AdminEmailInfo extends BasicEmailInfo {
    f_logUtil := JNull

    initFields_AdminEmailInfo() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AdminEmailInfo_2(l_subject, l_textBody) {
        this.jinit_BasicEmailInfo_2(l_subject, l_textBody)
        this.initFields_AdminEmailInfo()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(l_commonStrings.f_START, this, l_commonStrings.f_CONSTRUCTOR)
        }
        this.init_0()
        return this
    }
    init_0() {
        l_adminConfigurationInterface := AdminConfiguration().jinit_AdminConfiguration_0()
        l_contextConfigurationInterface := l_adminConfigurationInterface.getContextConfigurationInterface_0()
        l_emailServerConfigurationInterface := l_contextConfigurationInterface.getEmailServerConfigurationInterface_0()
        this.setEmailServerConfigurationInterface_1(l_emailServerConfigurationInterface)
    }
}


