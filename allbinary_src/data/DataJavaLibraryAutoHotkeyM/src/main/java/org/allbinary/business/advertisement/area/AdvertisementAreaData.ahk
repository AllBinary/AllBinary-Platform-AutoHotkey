; Generated Code Do Not Modify
; package org.allbinary.business.advertisement.area

class AdvertisementAreaData extends JObject {
    f_NAME := JNull
    f_DESCRIPTION := JNull
    f_CONSTRAINTS := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AdvertisementAreaData")
            return
        AdvertisementAreaData.f_instance := AdvertisementAreaData().jinit_AdvertisementAreaData_0()
    }

    initFields_AdvertisementAreaData() {
        this.f_NAME := "ADVERTISEMENT_NAME"
        this.f_DESCRIPTION := "ADVERTISEMENT_DESCRIPTION"
        this.f_CONSTRAINTS := "ADVERTISEMENT_CONSTRAINTS"
    }
    static getInstance_0() {
        return AdvertisementAreaData.f_instance
    }
    jinit_AdvertisementAreaData_0() {
        this.jinit_JObject_0()
        this.initFields_AdvertisementAreaData()
        return this
    }
}


