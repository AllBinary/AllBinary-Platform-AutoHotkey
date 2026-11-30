; Generated Code Do Not Modify
; package org.allbinary.business.context.configuration

class ContextConfiguration extends JObject {
    static jinterfaces := " ContextConfigurationInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_emailServerConfigurationInterface := JNull

    initFields_ContextConfiguration() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_ContextConfiguration_0() {
        this.jinit_JObject_0()
        this.initFields_ContextConfiguration()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "ContextConfiguration")
        this.setEmailServerConfigurationInterface_1(EmailServerConfiguration().jinit_EmailServerConfiguration_0())
        return this
    }
    jinit_ContextConfiguration_1(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_ContextConfiguration()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "ContextConfiguration(HashMap)")
        this.setEmailServerConfigurationInterface_1(EmailServerConfiguration().jinit_EmailServerConfiguration_1(l_hashMap))
        return this
    }
    getEmailServerConfigurationInterface_0() {
        return this.f_emailServerConfigurationInterface
    }
    setEmailServerConfigurationInterface_1(l_emailServerConfigurationInterface) {
        this.f_emailServerConfigurationInterface := l_emailServerConfigurationInterface
    }
}


