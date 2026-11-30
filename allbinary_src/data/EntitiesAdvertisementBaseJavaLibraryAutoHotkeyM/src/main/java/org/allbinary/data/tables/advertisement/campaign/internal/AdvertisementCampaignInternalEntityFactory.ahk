; Generated Code Do Not Modify
; package org.allbinary.data.tables.advertisement.campaign.internal

class AdvertisementCampaignInternalEntityFactory extends JObject {
    static f_CLASSNAME := "org.allbinary.data.tables.AdvertisementCampaignEntity"

    initFields_AdvertisementCampaignInternalEntityFactory() {
    }
    jinit_AdvertisementCampaignInternalEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AdvertisementCampaignInternalEntityFactory()
        return this
    }
    static getInstance_0() {
        l_logUtil := LogUtil.getInstance_0()
        try {
            return AdvertisementCampaignInternalEntity().jinit_AdvertisementCampaignInternalEntity_0()
        } catch Any as jcaughtN71133e {
            jcaughtN71133 := JR.caught(jcaughtN71133e)
            if (JR.instanceOf(jcaughtN71133, "Exception")) {
                l_e := jcaughtN71133
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "AdvertisementCampaignEntityFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71133
            }
        }
    }
}


