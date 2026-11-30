; Generated Code Do Not Modify
; package org.allbinary.business.advertisement.campaign

class AdvertisementCampaign extends JObject {
    static jinterfaces := " AdvertisementCampaignInterface "
    f_hashMap := JNull

    initFields_AdvertisementCampaign() {
    }
    jinit_AdvertisementCampaign_1(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_AdvertisementCampaign()
        this.f_hashMap := l_hashMap
        return this
    }
    getComponent_0() {
        return JNull
    }
    getName_0() {
        return this.f_hashMap.get_1(AdvertisementCampaignData.getInstance_0().f_NAME)
    }
    setComponentName_1(l_name) {
        this.f_hashMap.put_2(DynamicObjectData.f_NAME, l_name)
    }
    setName_1(l_name) {
        this.f_hashMap.put_2(AdvertisementCampaignData.getInstance_0().f_NAME, l_name)
    }
    search_1(l_advertisementSearchInterface) {
        return JNull
    }
}


