; Generated Code Do Not Modify
; package org.allbinary.bundle.logic.system.loader

class CryptService extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_abCryptUtil := JNull

    initFields_CryptService() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_abCryptUtil := AbCryptUtil.getInstance_0()
    }
    jinit_CryptService_0() {
        this.jinit_JObject_0()
        this.initFields_CryptService()
        Globals.getInstance_0().init_2(JR.getClass(this).getClassLoader_0(), "./")
        this.f_logUtil.putF_3(("Set Globals: " . URLGLOBALS.getWebappPath_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        return this
    }
    getDecryptedInputStream_3(l_abeClientInformation, l_name, l_inputStream) {
        try {
            l_key := AbKeys.getInstance_0().getKey_2(l_abeClientInformation, l_name)
            l_decrypted := this.f_abCryptUtil.decrypt_2(l_inputStream, l_key)
            return ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_decrypted)
        } catch Any as jcaughtN70500e {
            jcaughtN70500 := JR.caught(jcaughtN70500e)
            if (JR.instanceOf(jcaughtN70500, "LicensingException")) {
                l_e := jcaughtN70500
            this.showLicenseDialog_2(l_abeClientInformation, l_e)
            } else if (JR.instanceOf(jcaughtN70500, "Exception")) {
                l_e := jcaughtN70500
            this.showLicenseDialog_2(l_abeClientInformation, l_e)
            } else {
                throw jcaughtN70500
            }
        }
        return JNull
    }
    showLicenseDialog_2(l_abeClientInformation, l_e) {
        try {
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_INIT, l_e)
            l_basicTextJDialog := BasicTextJDialog().jinit_BasicTextJDialog_1(l_e.getMessage_0())
            try {
                l_abeLicenseInterface := AbeLicenseInterfaceFactory.getInstance_0().getLicenseInstance_1(l_abeClientInformation)
                if ((!JR.eq(l_abeLicenseInterface, AbeNoLicense.getInstance_0()))) {
                    if (l_abeLicenseInterface.isValid_0()) {
                        l_basicTextJDialog.setText_1("Subscription Invalid")
                    }
                }
            } catch Any as jcaughtN71080e {
                jcaughtN71080 := JR.caught(jcaughtN71080e)
                if (JR.instanceOf(jcaughtN71080, "LicensingException")) {
                    l_e2 := jcaughtN71080
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_INIT, l_e2)
                } else {
                    throw jcaughtN71080
                }
            }
            l_basicTextJDialog.addCloseListener_1(ExitCloseListener().jinit_ExitCloseListener_0())
            l_basicTextJDialog.setVisible_1(true)
        } catch Any as jcaughtN70932e {
            jcaughtN70932 := JR.caught(jcaughtN70932e)
            if (JR.instanceOf(jcaughtN70932, "Exception")) {
                l_e3 := jcaughtN70932
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_INIT, l_e3)
            } else {
                throw jcaughtN70932
            }
        }
    }
}


