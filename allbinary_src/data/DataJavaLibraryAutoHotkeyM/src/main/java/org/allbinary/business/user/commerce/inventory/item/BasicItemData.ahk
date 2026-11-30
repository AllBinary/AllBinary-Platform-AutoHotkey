; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.item

class BasicItemData extends JObject {
    f_ITEM := JNull
    f_TOTAL := JNull
    f_ID := JNull
    f_NUMBER := JNull
    f_INBASKETS := JNull
    f_WEIGHT := JNull
    f_NEWORUSED := JNull
    f_SUMMARY := JNull
    f_DISTRIBUTOR := JNull
    f_IDUSEDBYDISTRIBUTOR := JNull
    f_PRODUCEDBY := JNull
    f_PRODUCTIONDATE := JNull
    f_STARTPRODUCTIONDATE := JNull
    f_DESCRIPTION := JNull
    f_KEYWORDS := JNull
    f_CATEGORY := JNull
    f_TYPE := JNull
    f_IMAGE := JNull
    f_SMALLIMAGE := JNull
    f_MEDIUMIMAGE := JNull
    f_LARGEIMAGE := JNull
    f_PRICE := JNull
    f_COMMENT := JNull
    f_CUSTOMS := JNull
    f_DOWNLOADS := JNull
    f_GROUPS := JNull
    f_OPTIONS := JNull
    f_PERMISSIONS := JNull
    f_SPECIALS := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicItemData")
            return
        BasicItemData.f_instance := BasicItemData().jinit_BasicItemData_0()
    }

    initFields_BasicItemData() {
        this.f_ITEM := "BASICITEM"
        this.f_TOTAL := "BASICITEM_TOTAL"
        this.f_ID := "BASICITEM_ID"
        this.f_NUMBER := "BASICITEM_NUMBER"
        this.f_INBASKETS := "BASICITEM_IN_BASKETS"
        this.f_WEIGHT := "BASICITEM_WEIGHT"
        this.f_NEWORUSED := "BASICITEM_NEW_OR_USED"
        this.f_SUMMARY := "BASICITEM_SUMMARY"
        this.f_DISTRIBUTOR := "BASICITEM_DISTRIBUTOR"
        this.f_IDUSEDBYDISTRIBUTOR := "BASICITEM_IDUSEDBYDISTRIBUTOR"
        this.f_PRODUCEDBY := "BASICITEM_PRODUCEDBY"
        this.f_PRODUCTIONDATE := "BASICITEM_PRODUCTIONDATE"
        this.f_STARTPRODUCTIONDATE := "BASICITEM_STARTPRODUCTIONDATE"
        this.f_DESCRIPTION := "BASICITEM_DESCRIPTION"
        this.f_KEYWORDS := "BASICITEM_KEYWORDS"
        this.f_CATEGORY := "BASICITEM_CATEGORY"
        this.f_TYPE := "BASICITEM_TYPE"
        this.f_IMAGE := "BASICITEM_IMG"
        this.f_SMALLIMAGE := "BASICITEM_SMALL_IMG"
        this.f_MEDIUMIMAGE := "BASICITEM_MEDIUM_IMG"
        this.f_LARGEIMAGE := "BASICITEM_LARGE_IMG"
        this.f_PRICE := "BASICITEM_PRICE"
        this.f_COMMENT := "BASICITEM_COMMENT"
        this.f_CUSTOMS := "BASICITEM_CUSTOMS"
        this.f_DOWNLOADS := "BASICITEM_DOWNLOADS"
        this.f_GROUPS := "BASICITEM_GROUPS"
        this.f_OPTIONS := "BASICITEM_OPTIONS"
        this.f_PERMISSIONS := "BASICITEM_PERMISSIONS"
        this.f_SPECIALS := "BASICITEM_SPECIALS"
    }

    jinit_BasicItemData_0() {
        this.jinit_JObject_0()
        this.initFields_BasicItemData()
        return this
    }
    static getInstance_0() {
        return BasicItemData.f_instance
    }
}


