; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing.registration

class LicenseRegistrationUtil extends JObject {

    initFields_LicenseRegistrationUtil() {
    }
    jinit_LicenseRegistrationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LicenseRegistrationUtil()
        return this
    }
    static process_2(l_abeClientInformation, l_registrationId) {
        try {
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.put_3((CommonLabels.getInstance_0().f_START_LABEL . "License Registration"), "LicenseRegistrationUtil", l_commonStrings.f_PROCESS)
            l_registrationConfiguration := RegistrationConfiguration.getInstance_0()
            l_registrationConfiguration.setRegistrationCode_1(l_registrationId)
            l_registrationConfiguration.write_0()
            l_hashtable := l_abeClientInformation.toHashtable_0()
            l_hashtable.put_2(RegistrationConfiguration.getInstance_0().f_NAME, l_registrationId)
            l_hashtable.put_2("message", SpecialMessageUtil.getInstance_0().get_0())
            XmlRpcRemoteLicenseRegistrationClient().jinit_XmlRpcRemoteLicenseRegistrationClient_1(l_abeClientInformation).get_1(l_hashtable)
        } catch Any as jcaughtN68335e {
            jcaughtN68335 := JR.caught(jcaughtN68335e)
            if (JR.instanceOf(jcaughtN68335, "Exception")) {
                l_e := jcaughtN68335
            PreLogUtil.putOE_4("License Registration Exception", "LicenseRegistrationUtil", "License Registration", l_e)
            } else {
                throw jcaughtN68335
            }
        }
    }
}


