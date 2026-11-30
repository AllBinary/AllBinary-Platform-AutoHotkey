; Generated Code Do Not Modify
; package org.allbinary.data.tables.generator

class IdGeneratorEntityFactory extends JObject {

    initFields_IdGeneratorEntityFactory() {
    }
    jinit_IdGeneratorEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_IdGeneratorEntityFactory()
        return this
    }
    static getInstance_0() {
        try {
            return IdGeneratorEntity().jinit_IdGeneratorEntity_0()
        } catch Any as jcaughtN70360e {
            jcaughtN70360 := JR.caught(jcaughtN70360e)
            if (JR.instanceOf(jcaughtN70360, "Exception")) {
                l_e := jcaughtN70360
            l_logUtil := LogUtil.getInstance_0()
            l_commonStrings := CommonStrings.getInstance_0()
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "ServerLicenseRequestEntityFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            return JNull
            } else {
                throw jcaughtN70360
            }
        }
    }
}


