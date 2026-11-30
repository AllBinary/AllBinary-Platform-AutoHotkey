; Generated Code Do Not Modify
; package org.allbinary.business.advertisement.campaign

class AdvertisementCampaigns extends JObject {
    static jinterfaces := " AdvertisementCampaignsInterface "
    f_advertisementsVector := JNull

    initFields_AdvertisementCampaigns() {
    }
    jinit_AdvertisementCampaigns_1(l_vector) {
        this.jinit_JObject_0()
        this.initFields_AdvertisementCampaigns()
        this.f_advertisementsVector := this.f_advertisementsVector
        return this
    }
    add_1(l_advertisementInterface) {
        this.f_advertisementsVector.add_1(l_advertisementInterface)
    }
    get_1(l_index) {
        return this.f_advertisementsVector.get_1(l_index)
    }
    size_0() {
        return this.f_advertisementsVector.size_0()
    }
    isEnabled_0() {
        return true
    }
    search_1(l_advertisementSearchInterface) {
        return JNull
    }
}


