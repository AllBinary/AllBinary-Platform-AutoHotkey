; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.info

class StoreEmailInfo extends BasicEmailInfo {
    f_logUtil := JNull
    f_storeFrontInterface := JNull

    initFields_StoreEmailInfo() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StoreEmailInfo_3(l_storeFrontInterface, l_subject, l_textBody) {
        this.jinit_BasicEmailInfo_2(l_subject, l_textBody)
        this.initFields_StoreEmailInfo()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(l_commonStrings.f_START, this, l_commonStrings.f_CONSTRUCTOR)
        }
        this.f_storeFrontInterface := l_storeFrontInterface
        this.init_0()
        return this
    }
    init_0() {
        l_contextConfigurationInterface := this.f_storeFrontInterface.getContextConfigurationInterface_0()
        l_emailServerConfigurationInterface := l_contextConfigurationInterface.getEmailServerConfigurationInterface_0()
        this.setEmailServerConfigurationInterface_1(l_emailServerConfigurationInterface)
    }
}


