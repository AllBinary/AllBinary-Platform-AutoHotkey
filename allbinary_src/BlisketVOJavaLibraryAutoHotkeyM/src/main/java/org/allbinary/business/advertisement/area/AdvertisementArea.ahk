; Generated Code Do Not Modify
; package org.allbinary.business.advertisement.area

class AdvertisementArea extends JObject {
    static jinterfaces := " AdvertisementAreaInterface "
    f_name := JNull
    f_storeName := JNull
    f_description := JNull
    f_advertisementAreaConstraintsInterface := JNull
    f_campaign := JNull

    initFields_AdvertisementArea() {
    }
    jinit_AdvertisementArea_1(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_AdvertisementArea()
        this.f_name := l_hashMap.get_1(AdvertisementAreaData.getInstance_0().f_NAME)
        this.f_storeName := l_hashMap.get_1(StoreFrontData.getInstance_0().f_NAME)
        this.f_description := l_hashMap.get_1(AdvertisementAreaData.getInstance_0().f_DESCRIPTION)
        l_constraintsDomString := l_hashMap.get_1(AdvertisementAreaData.getInstance_0().f_CONSTRAINTS)
        l_document := DomDocumentHelper.create_1(l_constraintsDomString)
        this.f_advertisementAreaConstraintsInterface := AdvertisementAreaConstraints().jinit_AdvertisementAreaConstraints_1(l_document)
        this.f_campaign := l_hashMap.get_1(AdvertisementCampaignData.getInstance_0().f_NAME)
        return this
    }
    getName_0() {
        return this.f_name
    }
    getStoreName_0() {
        return this.f_storeName
    }
    getDescription_0() {
        return this.f_description
    }
    getConstraints_0() {
        return this.f_advertisementAreaConstraintsInterface
    }
    getCampaign_0() {
        return this.f_campaign
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    setStoreName_1(l_storeName) {
        this.f_storeName := l_storeName
    }
    setDescription_1(l_description) {
        this.f_description := l_description
    }
    setConstraints_1(l_advertisementConstraintsInterface) {
        this.f_advertisementAreaConstraintsInterface := this.f_advertisementAreaConstraintsInterface
    }
    setCampaign_1(l_campaign) {
        this.f_campaign := l_campaign
    }
}


