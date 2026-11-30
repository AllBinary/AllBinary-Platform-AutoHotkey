; Generated Code Do Not Modify
; package org.allbinary.data.tables.advertisement.areas

class AdvertisementAreasEntityFactory extends JObject {
    static f_CLASSNAME := "org.allbinary.data.tables.AdvertisementEntity"

    initFields_AdvertisementAreasEntityFactory() {
    }
    jinit_AdvertisementAreasEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AdvertisementAreasEntityFactory()
        return this
    }
    static getInstance_0() {
        l_logUtil := LogUtil.getInstance_0()
        try {
            return AdvertisementAreasEntity().jinit_AdvertisementAreasEntity_0()
        } catch Any as jcaughtN71070e {
            jcaughtN71070 := JR.caught(jcaughtN71070e)
            if (JR.instanceOf(jcaughtN71070, "Exception")) {
                l_e := jcaughtN71070
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "AdvertisementAreasEntityFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71070
            }
        }
    }
}


