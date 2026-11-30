; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class MobileClientInformation extends AbeClientInformation {
    static f_DESC := "Mobile"
    static f_ANDROID_DESC := JNull

    static __New() {
        if (this.Prototype.__Class != "MobileClientInformation")
            return
        MobileClientInformation.f_ANDROID_DESC := ("Android" . MobileClientInformation.f_DESC)
    }

    initFields_MobileClientInformation() {
    }
    jinit_MobileClientInformation_4(l_name, l_version, l_specialName, l_shortName) {
        this.jinit_AbeClientInformation_4(l_name, l_version, StringMaker().jinit_StringMaker_0().append_1(l_specialName).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(PartnerIdentifierFileUtil.getInstance_0().get_0()).toString_0(), l_shortName)
        this.initFields_MobileClientInformation()
        l_string := this.getSpecialName_0()
        l_number := l_string.substring_1(JR.i32(l_string.length_0() - 1))
        if ((JInteger.getInteger_1(l_number) == JNull)) {
            this.setHardSale_1(false)
        }
        l_commonStrings := CommonStrings.getInstance_0()
        if (this.isHardSale_0()) {
            this.f_logUtil.putF_3("Use Hard Coded Selling", this, l_commonStrings.f_CONSTRUCTOR)
        } else {
            this.f_logUtil.putF_3("Don't Use Hard Coded Selling", this, l_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    toHashtable_0() {
        l_hashtable := super.toHashtable_0()
        l_registrationConfiguration := RegistrationConfiguration.getInstance_0()
        l_hashtable.put_2(l_registrationConfiguration.f_NAME, l_registrationConfiguration.getRegistrationCode_0())
        return l_hashtable
    }
}


