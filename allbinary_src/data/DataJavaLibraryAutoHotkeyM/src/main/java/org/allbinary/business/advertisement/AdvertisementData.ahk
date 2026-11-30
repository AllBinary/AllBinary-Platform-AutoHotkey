; Generated Code Do Not Modify
; package org.allbinary.business.advertisement

class AdvertisementData extends JObject {
    f_NAME := JNull
    f_DESCRIPTION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AdvertisementData")
            return
        AdvertisementData.f_instance := AdvertisementData().jinit_AdvertisementData_0()
    }

    initFields_AdvertisementData() {
        this.f_NAME := "ADVERTISEMENT_NAME"
        this.f_DESCRIPTION := "ADVERTISEMENT_DESCRIPTION"
    }
    static getInstance_0() {
        return AdvertisementData.f_instance
    }
    jinit_AdvertisementData_0() {
        this.jinit_JObject_0()
        this.initFields_AdvertisementData()
        return this
    }
}


