; Generated Code Do Not Modify
; package org.allbinary.business.advertisement.search.website

class BasicAdvertisementWebsite extends JObject {
    static jinterfaces := " AdvertisementWebsiteInterface "
    f_websiteId := JNull

    initFields_BasicAdvertisementWebsite() {
    }
    jinit_BasicAdvertisementWebsite_1(l_websiteId) {
        this.jinit_JObject_0()
        this.initFields_BasicAdvertisementWebsite()
        this.f_websiteId := l_websiteId
        return this
    }
    toString_0() {
        return this.f_websiteId
    }
}


