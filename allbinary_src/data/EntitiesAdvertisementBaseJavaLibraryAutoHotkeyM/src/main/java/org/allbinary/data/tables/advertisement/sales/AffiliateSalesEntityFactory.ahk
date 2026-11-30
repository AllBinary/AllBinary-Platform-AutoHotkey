; Generated Code Do Not Modify
; package org.allbinary.data.tables.advertisement.sales

class AffiliateSalesEntityFactory extends JObject {
    static f_CLASSNAME := "org.allbinary.data.tables.AffiliatesSalesEntity"

    initFields_AffiliateSalesEntityFactory() {
    }
    jinit_AffiliateSalesEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AffiliateSalesEntityFactory()
        return this
    }
    static getInstance_0() {
        l_logUtil := LogUtil.getInstance_0()
        try {
            return AffiliateSalesEntity().jinit_AffiliateSalesEntity_0()
        } catch Any as jcaughtN71046e {
            jcaughtN71046 := JR.caught(jcaughtN71046e)
            if (JR.instanceOf(jcaughtN71046, "Exception")) {
                l_e := jcaughtN71046
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "AffiliateEntityFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71046
            }
        }
    }
}


