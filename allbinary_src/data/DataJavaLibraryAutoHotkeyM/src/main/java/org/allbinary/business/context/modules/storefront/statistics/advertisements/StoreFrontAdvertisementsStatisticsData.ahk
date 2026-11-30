; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront.statistics.advertisements

class StoreFrontAdvertisementsStatisticsData extends JObject {
    f_NAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StoreFrontAdvertisementsStatisticsData")
            return
        StoreFrontAdvertisementsStatisticsData.f_instance := StoreFrontAdvertisementsStatisticsData().jinit_StoreFrontAdvertisementsStatisticsData_0()
    }

    initFields_StoreFrontAdvertisementsStatisticsData() {
        this.f_NAME := "STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME"
    }
    static getInstance_0() {
        return StoreFrontAdvertisementsStatisticsData.f_instance
    }
    jinit_StoreFrontAdvertisementsStatisticsData_0() {
        this.jinit_JObject_0()
        this.initFields_StoreFrontAdvertisementsStatisticsData()
        return this
    }
}


