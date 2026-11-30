; Generated Code Do Not Modify
; package org.allbinary.business.advertisement.campaign

class AdvertisementCampaignData extends JObject {
    f_NAME := JNull
    f_DESCRIPTION := JNull
    f_CONFIG := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AdvertisementCampaignData")
            return
        AdvertisementCampaignData.f_instance := AdvertisementCampaignData().jinit_AdvertisementCampaignData_0()
    }

    initFields_AdvertisementCampaignData() {
        this.f_NAME := "ADVERTISEMENTCAMPAIGN_NAME"
        this.f_DESCRIPTION := "ADVERTISEMENTCAMPAIGN_DESCRIPTION"
        this.f_CONFIG := "ADVERTISEMENTCAMPAIGN_CONFIG"
    }
    static getInstance_0() {
        return AdvertisementCampaignData.f_instance
    }
    jinit_AdvertisementCampaignData_0() {
        this.jinit_JObject_0()
        this.initFields_AdvertisementCampaignData()
        return this
    }
}


