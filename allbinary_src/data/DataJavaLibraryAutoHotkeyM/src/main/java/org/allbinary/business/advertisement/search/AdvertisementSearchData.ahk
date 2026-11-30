; Generated Code Do Not Modify
; package org.allbinary.business.advertisement.search

class AdvertisementSearchData extends JObject {
    f_TITLE := JNull
    f_PRICE := JNull
    f_RELEVANCY := JNull
    f_POPULARITY := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AdvertisementSearchData")
            return
        AdvertisementSearchData.f_instance := AdvertisementSearchData().jinit_AdvertisementSearchData_0()
    }

    initFields_AdvertisementSearchData() {
        this.f_TITLE := "AFFILIATE_TITLE"
        this.f_PRICE := "AFFILIATE_PRICE"
        this.f_RELEVANCY := "AFFILIATE_RELEVANCY"
        this.f_POPULARITY := "AFFILIATE_POPULARITY"
    }
    static getInstance_0() {
        return AdvertisementSearchData.f_instance
    }
    jinit_AdvertisementSearchData_0() {
        this.jinit_JObject_0()
        this.initFields_AdvertisementSearchData()
        return this
    }
}


