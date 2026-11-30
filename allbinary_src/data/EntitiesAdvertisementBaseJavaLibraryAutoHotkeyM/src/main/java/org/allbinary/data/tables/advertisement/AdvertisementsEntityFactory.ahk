; Generated Code Do Not Modify
; package org.allbinary.data.tables.advertisement

class AdvertisementsEntityFactory extends JObject {
    static f_CLASSNAME := "org.allbinary.data.tables.AdvertisementEntity"

    initFields_AdvertisementsEntityFactory() {
    }
    jinit_AdvertisementsEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AdvertisementsEntityFactory()
        return this
    }
    static getInstance_0() {
        l_logUtil := LogUtil.getInstance_0()
        try {
            return AdvertisementsEntity().jinit_AdvertisementsEntity_0()
        } catch Any as jcaughtN71058e {
            jcaughtN71058 := JR.caught(jcaughtN71058e)
            if (JR.instanceOf(jcaughtN71058, "Exception")) {
                l_e := jcaughtN71058
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "AdvertisementEntityFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71058
            }
        }
    }
}


